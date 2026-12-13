# G0 deployable artifact — build instructions (PR2)

- **Package:** PR2 `build/g0-deployable-artifact`
- **Date:** 2026-12-13 (Asia/Yangon)
- **Status:** G0 remains **PARTIALLY VERIFIED — OPEN**. This package proves the
  backend can be built into a deployable, reproducible artifact. No runtime
  deployment is authorized by PR2; staging deployment is PR3.

## 1. Artifact

`backend/Dockerfile` builds a static, non-root image:

| Stage | Base image (digest-pinned) |
|---|---|
| build | `golang:1.27.5-bookworm@sha256:d4287285014a0f2664e06158c254c19ac707abbdc2120e66cf6a5b6b6d29ed8f` |
| runtime | `gcr.io/distroless/static-debian12:nonroot@sha256:afa5c872c891853ca7fcf1f12c3edb23f7eeef36189728842dd51042ff57f7ab` |

Build properties: `CGO_ENABLED=0`, `-trimpath`, `-buildvcs=false`,
`-ldflags='-s -w'`, binary and directory mtimes normalized to epoch, no secrets
baked in (configuration is environment-only).

## 2. Build command

From the repository root:

```
SOURCE_DATE_EPOCH=0 docker buildx build --load \
  --provenance=false --sbom=false \
  -t nexus-bff:<sha> backend
```

## 3. Double-build rule

A build is accepted only when two clean builds produce the **same image
digest**:

```
SOURCE_DATE_EPOCH=0 docker buildx build --load --no-cache \
  --provenance=false --sbom=false -t nexus-bff:build1 --iidfile /tmp/iid1 backend
SOURCE_DATE_EPOCH=0 docker buildx build --load --no-cache \
  --provenance=false --sbom=false -t nexus-bff:build2 --iidfile /tmp/iid2 backend
test "$(cat /tmp/iid1)" = "$(cat /tmp/iid2)"
```

If the digests differ, the build **fails**. A differing digest may only be
accepted as a documented exception with cause, scope, and the owner's
approval; it is never accepted automatically.

Measured on 2026-12-13: two `--no-cache` builds produced the same image ID
`sha256:a54de697ea18c209639fc2c7b9cc48cfc8756d39e438781408121c2746486691`.

## 4. Smoke procedure

The BFF serves `GET /healthz` (200 while serving) and `GET /readyz`
(200 when the database is reachable, 503 otherwise). Configuration
(`NEXUS_ENV`, `NEXUS_DB_DSN`, `NEXUS_JWT_SECRET`) is environment-only.

```
docker run -d --name bff --network host \
  -e NEXUS_ENV=test \
  -e NEXUS_DB_DSN='postgres://<user>:<password>@127.0.0.1:5432/<db>?sslmode=disable' \
  -e NEXUS_JWT_SECRET='<at least 32 characters>' \
  nexus-bff:<sha>
curl -fsS http://127.0.0.1:8080/healthz
curl -fsS http://127.0.0.1:8080/readyz
docker logs bff
```

CI runs the same smoke against the PostgreSQL service. Locally verified on
2026-12-13: `healthz` 200 and `readyz` 200 with Postgres up; after stopping
Postgres, `readyz` 503 and `healthz` 200.

## 5. Recorded fields for the gate record

- Commit SHA and merge SHA; CI run ID/URL for that SHA
- Image ID/digest (local image ID for PR2; registry digest once pushed)
- Base image digests (above) and toolchain (`evidence/g0/toolchain.md`)
- Double-build comparison output and smoke results
- Exceptions, if any, with cause/scope/approver

## 6. Rollback

PR2 is repository-only: revert the commit. No runtime deployment is authorized
by this package, so there is no deployed state to roll back.

## 7. Exclusions

- Application logic and authentication
- Staging host/configuration (PR3)
- Working-tree drift and `review/`
- `docs/FILE-INDEX.md` (PR5)
- Supply-chain hardening (R-02/F-04) — separate `ci/g0-supply-chain` approval

## 8. Approval

Approved by the owner (KoMaw) under the frozen PR2 scope. The approval date is
recorded in the PR5 evidence consolidation.
