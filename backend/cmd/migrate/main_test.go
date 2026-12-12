package main

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func writeFile(t *testing.T, dir, name, content string) {
	t.Helper()
	if err := os.WriteFile(filepath.Join(dir, name), []byte(content), 0o644); err != nil {
		t.Fatalf("write %s: %v", name, err)
	}
}

func TestLoadMigrationsOrdered(t *testing.T) {
	dir := t.TempDir()
	writeFile(t, dir, "002_users.sql", "SELECT 2;")
	writeFile(t, dir, "001_bootstrap.sql", "SELECT 1;")
	writeFile(t, dir, "003_posts.sql", "SELECT 3;")

	ms, err := loadMigrations(dir)
	if err != nil {
		t.Fatalf("loadMigrations: %v", err)
	}
	if len(ms) != 3 {
		t.Fatalf("len = %d, want 3", len(ms))
	}
	for i, want := range []int{1, 2, 3} {
		if ms[i].version != want {
			t.Errorf("ms[%d].version = %d, want %d", i, ms[i].version, want)
		}
	}
	if ms[0].name != "bootstrap" || len(ms[0].checksum) != 64 {
		t.Errorf("unexpected first migration: %+v", ms[0])
	}
}

func TestLoadMigrationsRejects(t *testing.T) {
	tests := []struct {
		name    string
		files   map[string]string
		wantSub string
	}{
		{
			name:    "bad name",
			files:   map[string]string{"init.sql": "SELECT 1;"},
			wantSub: "NNN_name.sql",
		},
		{
			name:    "duplicate version",
			files:   map[string]string{"001_a.sql": "SELECT 1;", "001_b.sql": "SELECT 1;"},
			wantSub: "share version 1",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			dir := t.TempDir()
			for name, content := range tt.files {
				writeFile(t, dir, name, content)
			}
			_, err := loadMigrations(dir)
			if err == nil {
				t.Fatal("loadMigrations succeeded, want error")
			}
			if !strings.Contains(err.Error(), tt.wantSub) {
				t.Errorf("error %q does not contain %q", err, tt.wantSub)
			}
		})
	}
}

func TestLoadMigrationsEmptyDir(t *testing.T) {
	ms, err := loadMigrations(t.TempDir())
	if err != nil {
		t.Fatalf("loadMigrations: %v", err)
	}
	if len(ms) != 0 {
		t.Fatalf("len = %d, want 0", len(ms))
	}
}
