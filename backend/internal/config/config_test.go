package config

import (
	"strings"
	"testing"
)

func fakeEnv(kv map[string]string) func(string) string {
	return func(k string) string { return kv[k] }
}

func validEnv() map[string]string {
	return map[string]string{
		"NEXUS_ENV":        "development",
		"NEXUS_DB_DSN":     "postgres://nexus_app:secret@127.0.0.1:5434/nexus?sslmode=disable",
		"NEXUS_JWT_SECRET": strings.Repeat("s", 32),
	}
}

func TestLoadValid(t *testing.T) {
	cfg, err := Load(fakeEnv(validEnv()))
	if err != nil {
		t.Fatalf("Load: %v", err)
	}
	if cfg.Env != EnvDevelopment {
		t.Errorf("Env = %q, want development", cfg.Env)
	}
	if cfg.LogLevel != "info" {
		t.Errorf("LogLevel = %q, want default info", cfg.LogLevel)
	}
	if cfg.HTTPAddr != ":8080" {
		t.Errorf("HTTPAddr = %q, want default :8080", cfg.HTTPAddr)
	}
	if cfg.RedisAddr != "127.0.0.1:6379" {
		t.Errorf("RedisAddr = %q, want default 127.0.0.1:6379", cfg.RedisAddr)
	}
	if cfg.RedisDB != 0 {
		t.Errorf("RedisDB = %d, want 0", cfg.RedisDB)
	}
}

func TestLoadOverrides(t *testing.T) {
	kv := validEnv()
	kv["NEXUS_ENV"] = "production"
	kv["NEXUS_LOG_LEVEL"] = "debug"
	kv["NEXUS_HTTP_ADDR"] = "127.0.0.1:9000"
	kv["NEXUS_REDIS_ADDR"] = "redis:6379"
	kv["NEXUS_REDIS_DB"] = "3"

	cfg, err := Load(fakeEnv(kv))
	if err != nil {
		t.Fatalf("Load: %v", err)
	}
	if cfg.Env != EnvProduction || cfg.LogLevel != "debug" || cfg.HTTPAddr != "127.0.0.1:9000" {
		t.Errorf("unexpected override result: %+v", cfg)
	}
	if cfg.RedisAddr != "redis:6379" || cfg.RedisDB != 3 {
		t.Errorf("unexpected redis override: %+v", cfg)
	}
}

func TestLoadRejects(t *testing.T) {
	tests := []struct {
		name    string
		mutate  func(map[string]string)
		wantSub string
	}{
		{
			name:    "missing env",
			mutate:  func(kv map[string]string) { delete(kv, "NEXUS_ENV") },
			wantSub: "NEXUS_ENV is required",
		},
		{
			name:    "unknown env",
			mutate:  func(kv map[string]string) { kv["NEXUS_ENV"] = "prod" },
			wantSub: "NEXUS_ENV=\"prod\"",
		},
		{
			name:    "missing dsn",
			mutate:  func(kv map[string]string) { delete(kv, "NEXUS_DB_DSN") },
			wantSub: "NEXUS_DB_DSN is required",
		},
		{
			name:    "placeholder dsn",
			mutate:  func(kv map[string]string) { kv["NEXUS_DB_DSN"] = "postgres://nexus_app:CHANGE_ME@db/nexus" },
			wantSub: "CHANGE_ME template",
		},
		{
			name:    "missing jwt",
			mutate:  func(kv map[string]string) { delete(kv, "NEXUS_JWT_SECRET") },
			wantSub: "NEXUS_JWT_SECRET is required",
		},
		{
			name:    "placeholder jwt",
			mutate:  func(kv map[string]string) { kv["NEXUS_JWT_SECRET"] = "CHANGE_ME_MIN_32_CHARS_CHANGE_ME_MIN_32_CHARS" },
			wantSub: "CHANGE_ME template",
		},
		{
			name:    "short jwt",
			mutate:  func(kv map[string]string) { kv["NEXUS_JWT_SECRET"] = "short" },
			wantSub: "at least 32 characters",
		},
		{
			name:    "bad log level",
			mutate:  func(kv map[string]string) { kv["NEXUS_LOG_LEVEL"] = "verbose" },
			wantSub: "NEXUS_LOG_LEVEL",
		},
		{
			name:    "bad redis db",
			mutate:  func(kv map[string]string) { kv["NEXUS_REDIS_DB"] = "one" },
			wantSub: "NEXUS_REDIS_DB",
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			kv := validEnv()
			tt.mutate(kv)
			_, err := Load(fakeEnv(kv))
			if err == nil {
				t.Fatal("Load succeeded, want error")
			}
			if !strings.Contains(err.Error(), tt.wantSub) {
				t.Errorf("error %q does not contain %q", err, tt.wantSub)
			}
		})
	}
}

func TestLoadCollectsAllProblems(t *testing.T) {
	_, err := Load(fakeEnv(map[string]string{}))
	if err == nil {
		t.Fatal("Load succeeded, want error")
	}
	for _, want := range []string{"NEXUS_ENV", "NEXUS_DB_DSN", "NEXUS_JWT_SECRET"} {
		if !strings.Contains(err.Error(), want) {
			t.Errorf("error %q does not mention %s", err, want)
		}
	}
}
