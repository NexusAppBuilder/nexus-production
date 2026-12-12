// Command migrate applies forward-only SQL migrations.
//
// Usage:
//
//	migrate up       [-dir migrations] [-to N] [-dsn DSN]
//	migrate status   [-dir migrations] [-dsn DSN]
//	migrate validate [-dir migrations] [-dsn DSN]
//
// Applied versions are tracked in public.schema_migrations (version, name,
// sha256 checksum, applied_at). Re-running `up` on a current database is a
// no-op. Files are never edited once applied; `validate` fails if an applied
// file's checksum changed or the file is missing (AGENTS.md S-06).
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"
)

const (
	trackingTable = "public.schema_migrations"
	usageText     = `usage: migrate <up|status|validate> [-dir migrations] [-dsn DSN]

  up        apply pending migrations ([-to N] stops after version N)
  status    show applied and pending versions
  validate  verify applied files still match their recorded checksums

The DSN defaults to $NEXUS_DB_MIGRATE_DSN, then $NEXUS_DB_DSN.`
)

var migrationFile = regexp.MustCompile(`^(\d{3,})_([a-z0-9_]+)\.sql$`)

type migration struct {
	version  int
	name     string
	path     string
	body     string
	checksum string
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, usageText)
		os.Exit(2)
	}
	cmd := os.Args[1]
	fs := flag.NewFlagSet(cmd, flag.ExitOnError)
	dir := fs.String("dir", "migrations", "directory containing NNN_name.sql files")
	dsn := fs.String("dsn", "", "database DSN (default: $NEXUS_DB_MIGRATE_DSN, then $NEXUS_DB_DSN)")
	to := fs.Int("to", 0, "up only: stop after this version (0 = all)")
	if err := fs.Parse(os.Args[2:]); err != nil {
		os.Exit(2)
	}

	resolved := strings.TrimSpace(*dsn)
	if resolved == "" {
		resolved = strings.TrimSpace(os.Getenv("NEXUS_DB_MIGRATE_DSN"))
	}
	if resolved == "" {
		resolved = strings.TrimSpace(os.Getenv("NEXUS_DB_DSN"))
	}
	if resolved == "" {
		fmt.Fprintln(os.Stderr, "migrate: no DSN: pass -dsn or set NEXUS_DB_MIGRATE_DSN / NEXUS_DB_DSN")
		os.Exit(2)
	}

	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Minute)
	defer cancel()

	pool, err := pgxpool.New(ctx, resolved)
	if err != nil {
		fmt.Fprintln(os.Stderr, "migrate: connect:", err)
		os.Exit(1)
	}
	defer pool.Close()

	var runErr error
	switch cmd {
	case "up":
		runErr = runUp(ctx, pool, *dir, *to)
	case "status":
		runErr = runStatus(ctx, pool, *dir)
	case "validate":
		runErr = runValidate(ctx, pool, *dir)
	default:
		fmt.Fprintln(os.Stderr, usageText)
		os.Exit(2)
	}
	if runErr != nil {
		fmt.Fprintln(os.Stderr, "migrate:", runErr)
		os.Exit(1)
	}
}

func loadMigrations(dir string) ([]migration, error) {
	paths, err := filepath.Glob(filepath.Join(dir, "*.sql"))
	if err != nil {
		return nil, err
	}
	sort.Strings(paths)

	var out []migration
	seen := make(map[int]string)
	for _, path := range paths {
		base := filepath.Base(path)
		m := migrationFile.FindStringSubmatch(base)
		if m == nil {
			return nil, fmt.Errorf("%s: name must match NNN_name.sql", base)
		}
		version, err := strconv.Atoi(m[1])
		if err != nil || version <= 0 {
			return nil, fmt.Errorf("%s: invalid version %q", base, m[1])
		}
		if prev, dup := seen[version]; dup {
			return nil, fmt.Errorf("%s and %s share version %d", prev, base, version)
		}
		seen[version] = base

		body, err := os.ReadFile(path)
		if err != nil {
			return nil, fmt.Errorf("%s: %w", base, err)
		}
		sum := sha256.Sum256(body)
		out = append(out, migration{
			version:  version,
			name:     m[2],
			path:     path,
			body:     string(body),
			checksum: hex.EncodeToString(sum[:]),
		})
	}
	sort.Slice(out, func(i, j int) bool { return out[i].version < out[j].version })
	return out, nil
}

type appliedMigration struct {
	version   int
	name      string
	checksum  string
	appliedAt time.Time
}

func ensureTracking(ctx context.Context, pool *pgxpool.Pool) error {
	_, err := pool.Exec(ctx, `CREATE TABLE IF NOT EXISTS `+trackingTable+` (
		version    integer     PRIMARY KEY,
		name       text        NOT NULL,
		checksum   text        NOT NULL,
		applied_at timestamptz NOT NULL DEFAULT now()
	)`)
	return err
}

func appliedMigrations(ctx context.Context, pool *pgxpool.Pool) ([]appliedMigration, error) {
	rows, err := pool.Query(ctx, `SELECT version, name, checksum, applied_at FROM `+trackingTable+` ORDER BY version`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []appliedMigration
	for rows.Next() {
		var a appliedMigration
		if err := rows.Scan(&a.version, &a.name, &a.checksum, &a.appliedAt); err != nil {
			return nil, err
		}
		out = append(out, a)
	}
	return out, rows.Err()
}

func runUp(ctx context.Context, pool *pgxpool.Pool, dir string, to int) error {
	all, err := loadMigrations(dir)
	if err != nil {
		return err
	}
	if err := ensureTracking(ctx, pool); err != nil {
		return err
	}
	applied, err := appliedMigrations(ctx, pool)
	if err != nil {
		return err
	}
	done := make(map[int]bool, len(applied))
	highest := 0
	for _, a := range applied {
		done[a.version] = true
		if a.version > highest {
			highest = a.version
		}
	}

	appliedCount := 0
	for _, m := range all {
		if to > 0 && m.version > to {
			break
		}
		if done[m.version] {
			continue
		}
		if m.version < highest {
			return fmt.Errorf("migration %03d_%s is older than applied version %d; migrations are forward-only",
				m.version, m.name, highest)
		}
		if err := applyOne(ctx, pool, m); err != nil {
			return fmt.Errorf("apply %03d_%s: %w", m.version, m.name, err)
		}
		fmt.Printf("applied  %03d_%s\n", m.version, m.name)
		appliedCount++
	}
	if appliedCount == 0 {
		fmt.Println("up: database already current (no pending migrations)")
	} else {
		fmt.Printf("up: applied %d migration(s)\n", appliedCount)
	}
	return nil
}

func applyOne(ctx context.Context, pool *pgxpool.Pool, m migration) error {
	tx, err := pool.Begin(ctx)
	if err != nil {
		return err
	}
	defer func() { _ = tx.Rollback(ctx) }()

	if _, err := tx.Exec(ctx, m.body); err != nil {
		return err
	}
	_, err = tx.Exec(ctx,
		`INSERT INTO `+trackingTable+` (version, name, checksum) VALUES ($1, $2, $3)`,
		m.version, m.name, m.checksum)
	if err != nil {
		return err
	}
	return tx.Commit(ctx)
}

func runStatus(ctx context.Context, pool *pgxpool.Pool, dir string) error {
	all, err := loadMigrations(dir)
	if err != nil {
		return err
	}
	if err := ensureTracking(ctx, pool); err != nil {
		return err
	}
	applied, err := appliedMigrations(ctx, pool)
	if err != nil {
		return err
	}
	done := make(map[int]bool, len(applied))
	for _, a := range applied {
		done[a.version] = true
		fmt.Printf("applied  %03d_%s  %s\n", a.version, a.name, a.appliedAt.UTC().Format(time.RFC3339))
	}
	for _, m := range all {
		if !done[m.version] {
			fmt.Printf("pending  %03d_%s\n", m.version, m.name)
		}
	}
	return nil
}

func runValidate(ctx context.Context, pool *pgxpool.Pool, dir string) error {
	all, err := loadMigrations(dir)
	if err != nil {
		return err
	}
	if err := ensureTracking(ctx, pool); err != nil {
		return err
	}
	applied, err := appliedMigrations(ctx, pool)
	if err != nil {
		return err
	}
	byVersion := make(map[int]migration, len(all))
	for _, m := range all {
		byVersion[m.version] = m
	}

	var problems []string
	for _, a := range applied {
		m, ok := byVersion[a.version]
		if !ok {
			problems = append(problems, fmt.Sprintf("applied version %d (%s) has no file in %s", a.version, a.name, dir))
			continue
		}
		if m.checksum != a.checksum {
			problems = append(problems, fmt.Sprintf("version %d (%s) checksum changed: recorded %s, file %s",
				a.version, a.name, a.checksum, m.checksum))
		}
	}
	if len(problems) > 0 {
		return errors.New("validation failed:\n  - " + strings.Join(problems, "\n  - "))
	}
	fmt.Printf("validate: %d applied migration(s) match their files\n", len(applied))
	return nil
}
