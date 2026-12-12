// Package platform provides the shared runtime plumbing used by every NEXUS
// binary: the HTTP server with liveness/readiness probes and the PostgreSQL
// connection pool.
package platform

import (
	"context"
	"encoding/json"
	"log/slog"
	"net/http"
	"time"
)

// Version is stamped into probe responses; overridden at build time.
var Version = "dev"

// Pinger is the readiness dependency; *pgxpool.Pool satisfies it.
type Pinger interface {
	Ping(ctx context.Context) error
}

// Deps is what a handler needs. DB may be nil in tests; a nil DB makes the
// readiness probe report "not configured" instead of panicking.
type Deps struct {
	Logger *slog.Logger
	DB     Pinger
}

type probeResponse struct {
	Status  string `json:"status"`
	DB      string `json:"db,omitempty"`
	Version string `json:"version"`
}

// NewHandler builds the HTTP handler. Routes:
//
//	GET /healthz  liveness  — process is up, always 200 once serving
//	GET /readyz   readiness — DB reachable, 503 otherwise
func NewHandler(deps Deps) http.Handler {
	logger := deps.Logger
	if logger == nil {
		logger = slog.Default()
	}
	mux := http.NewServeMux()

	mux.HandleFunc("GET /healthz", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, http.StatusOK, probeResponse{Status: "ok", Version: Version})
	})

	mux.HandleFunc("GET /readyz", func(w http.ResponseWriter, r *http.Request) {
		if deps.DB == nil {
			writeJSON(w, http.StatusServiceUnavailable, probeResponse{
				Status: "degraded", DB: "not configured", Version: Version,
			})
			return
		}
		ctx, cancel := context.WithTimeout(r.Context(), 2*time.Second)
		defer cancel()
		if err := deps.DB.Ping(ctx); err != nil {
			logger.Warn("readiness probe failed", "error", err)
			writeJSON(w, http.StatusServiceUnavailable, probeResponse{
				Status: "degraded", DB: "unreachable", Version: Version,
			})
			return
		}
		writeJSON(w, http.StatusOK, probeResponse{Status: "ready", DB: "ok", Version: Version})
	})

	return mux
}

// NewHTTPServer wraps a handler with timeouts. ReadHeaderTimeout bounds slow
// header attacks; IdleTimeout keeps pooled keep-alives from piling up. The
// write timeout is intentionally unset until WebSocket support is added.
func NewHTTPServer(addr string, handler http.Handler) *http.Server {
	return &http.Server{
		Addr:              addr,
		Handler:           handler,
		ReadHeaderTimeout: 5 * time.Second,
		IdleTimeout:       120 * time.Second,
	}
}

func writeJSON(w http.ResponseWriter, code int, body any) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(body)
}
