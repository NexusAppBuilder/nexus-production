// Package config loads NEXUS runtime configuration from the environment.
//
// Rules (AGENTS.md S-07): secrets come from the environment only; a missing,
// short, or placeholder secret aborts boot with a clear message. Non-secret
// knobs have safe defaults so a fresh dev environment boots without a file.
package config

import (
	"fmt"
	"strconv"
	"strings"
)

// Env is the deployed environment. It gates destructive behavior (seeding,
// reset) and selects log verbosity; it never weakens auth.
type Env string

const (
	EnvDevelopment Env = "development"
	EnvStaging     Env = "staging"
	EnvProduction  Env = "production"
	EnvTest        Env = "test"
)

// Config is the fully validated runtime configuration.
type Config struct {
	Env       Env
	LogLevel  string
	HTTPAddr  string
	DBDSN     string
	RedisAddr string
	RedisDB   int
	JWTSecret string
}

const (
	placeholderPrefix = "CHANGE_ME"
	minJWTSecretLen   = 32
)

// Load reads configuration through getenv (normally os.Getenv). Every problem
// is collected before returning, so one boot attempt reports all missing or
// invalid values instead of failing one at a time.
func Load(getenv func(string) string) (*Config, error) {
	cfg := &Config{
		LogLevel:  defaultString(getenv("NEXUS_LOG_LEVEL"), "info"),
		HTTPAddr:  defaultString(getenv("NEXUS_HTTP_ADDR"), ":8080"),
		RedisAddr: defaultString(getenv("NEXUS_REDIS_ADDR"), "127.0.0.1:6379"),
	}
	var problems []string

	envRaw := strings.TrimSpace(getenv("NEXUS_ENV"))
	switch Env(envRaw) {
	case EnvDevelopment, EnvStaging, EnvProduction, EnvTest:
		cfg.Env = Env(envRaw)
	case "":
		problems = append(problems, "NEXUS_ENV is required (development|staging|production|test)")
	default:
		problems = append(problems, fmt.Sprintf("NEXUS_ENV=%q is not one of development|staging|production|test", envRaw))
	}

	switch cfg.LogLevel {
	case "debug", "info", "warn", "error":
	default:
		problems = append(problems, fmt.Sprintf("NEXUS_LOG_LEVEL=%q is not one of debug|info|warn|error", cfg.LogLevel))
	}

	cfg.DBDSN = strings.TrimSpace(getenv("NEXUS_DB_DSN"))
	switch {
	case cfg.DBDSN == "":
		problems = append(problems, "NEXUS_DB_DSN is required")
	case isPlaceholder(cfg.DBDSN):
		problems = append(problems, "NEXUS_DB_DSN is still the CHANGE_ME template value")
	}

	cfg.JWTSecret = getenv("NEXUS_JWT_SECRET")
	switch {
	case cfg.JWTSecret == "":
		problems = append(problems, "NEXUS_JWT_SECRET is required")
	case isPlaceholder(cfg.JWTSecret):
		problems = append(problems, "NEXUS_JWT_SECRET is still the CHANGE_ME template value")
	case len(cfg.JWTSecret) < minJWTSecretLen:
		problems = append(problems, fmt.Sprintf("NEXUS_JWT_SECRET must be at least %d characters", minJWTSecretLen))
	}

	redisDBRaw := strings.TrimSpace(getenv("NEXUS_REDIS_DB"))
	if redisDBRaw != "" {
		n, err := strconv.Atoi(redisDBRaw)
		if err != nil || n < 0 {
			problems = append(problems, fmt.Sprintf("NEXUS_REDIS_DB=%q is not a non-negative integer", redisDBRaw))
		} else {
			cfg.RedisDB = n
		}
	}

	if len(problems) > 0 {
		return nil, fmt.Errorf("invalid configuration:\n  - %s", strings.Join(problems, "\n  - "))
	}
	return cfg, nil
}

func defaultString(v, fallback string) string {
	if v == "" {
		return fallback
	}
	return v
}

func isPlaceholder(v string) bool {
	return strings.Contains(v, placeholderPrefix)
}
