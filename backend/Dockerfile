# Build stage — Go 1.27.5 toolchain, base image pinned by digests (PR2).
# The digest below is the multi-arch index digest resolved 2026-12-13; it is
# part of the artifact's reproducibility contract.
FROM golang:1.27.5-bookworm@sha256:d4287285014a0f2664e06158c254c19ac707abbdc2120e66cf6a5b6b6d29ed8f AS build

WORKDIR /src

# Module cache layer: only re-downloads when the manifests change.
COPY go.mod go.sum ./
RUN go mod download

COPY . .

# Deterministic build: no VCS stamp, trimmed paths, no CGO, stripped symbols.
RUN CGO_ENABLED=0 GOOS=linux go build \
      -trimpath \
      -buildvcs=false \
      -ldflags='-s -w' \
      -o /out/nexus-bff ./cmd/bff \
    && mkdir -p /out/rootfs/usr/local/bin \
    && cp /out/nexus-bff /out/rootfs/usr/local/bin/nexus-bff \
    && touch -d @0 /out/rootfs/usr /out/rootfs/usr/local /out/rootfs/usr/local/bin /out/rootfs/usr/local/bin/nexus-bff

# Runtime stage — distroless static, non-root, no shell, CA certs included.
FROM gcr.io/distroless/static-debian12:nonroot@sha256:afa5c872c891853ca7fcf1f12c3edb23f7eeef36189728842dd51042ff57f7ab

COPY --from=build /out/rootfs/ /

USER nonroot:nonroot
EXPOSE 8080

# Configuration is environment-only (AGENTS.md S-07); no secrets are baked in.
ENTRYPOINT ["/usr/local/bin/nexus-bff"]
