# NEXUS-RULES-v1.0 — Repository Rules (enforceable extract)

**Rules ID:** `NEXUS-RULES-v1.0`
**Parent baseline:** `NEXUS-BASELINE-v1.0` (Revision 3)
**Normative sources:** `AGENTS.md` (owner-controlled, 2026-12-05) · `docs/production-guide/13-QA-RELEASE-GATES.md` · `NEXUS-BASELINE-v1.0` §§3–15
**Status:** `DERIVED EXTRACT — APPENDIX (non-normative)`
**Canonical rules:** `rules/RULES.md` + `rules/00-program-index.md` … `rules/06-repository-protection.md`
**Date:** 2026-12-15
**Owner:** Nexus Platform — Engineering
**Applies to:** every commit, PR, migration, CI job, release and agent session in `NexusAppBuilder/nexus-production`

> **STATUS — DERIVED EXTRACT / APPENDIX.** The canonical repository rules are `rules/RULES.md` and `rules/00-program-index.md` … `rules/06-repository-protection.md`. This file is a **derived index** of the baseline (rule IDs `R-<AREA>-<NNN>`, mapped to `BL-*` lines) kept for lookup. Where this file and the canonical files differ, **the canonical files win** — report the mismatch, never resolve it silently.
>
> **Topic → canonical file.** program → `00-program-index.md` · governance → `01-project-governance.md` · architecture → `02-architecture.md` · performance → `03-performance-engineering.md` · security/privacy → `04-security-privacy.md` · testing/release → `05-testing-release.md` · repository protection → `06-repository-protection.md`
> **Map + conflicts:** `rules/NEXUS-RULES-APPENDIX-MAP.md` — appendix group → canonical file, and the Rev 3 vs `RULES.md` v0.2 conflict register (MAP-C01…C18; map v1.4). Read it before citing any `R-*` ID.
>
> **What this is.** The short, checkable form of the baseline: every rule has an ID, a MUST / MUST NOT, its source, and where it is enforced.
> **What it is not.** A replacement for `AGENTS.md`, the canonical rules, or the baseline.

---

## 0. Document control (the format)

### 0.1 Rule ID scheme

```
R-<AREA>-<NNN>
```
`AREA` ∈ `HARD` hard stops · `INV` invariants · `IDN` identity & sessions · `PRV` privacy · `MNY` money & ledger · `DB` data & migration · `API` API & contract · `BLD` build, style & codegen · `TST` testing · `GIT` git & PR · `AGT` AI-agent behaviour · `EVD` evidence & definition of done · `PRF` performance · `REL` release.
`NNN` is allocated in blocks of 10 per area and **never reused**; a withdrawn rule is marked `REMOVED` and kept.

### 0.2 Rule columns

| Column | Meaning |
|---|---|
| **ID** | `R-…` — cite this in PRs and review comments |
| **Rule** | **MUST** / **MUST NOT** / **SHOULD** — see §0.3 |
| **Source** | `BL-*` baseline line, `INV-nn` / `S-nn`, `AGENTS.md §n`, Part 13 §n |
| **Enforcement** | where it is checked: `CI` · `test` · `review` · `DB` (schema/trigger) · `runtime` · `stop` (human stop condition) |

### 0.3 Normative words

| Word | Meaning | If violated |
|---|---|---|
| **MUST** / **MUST NOT** | Absolute. | Blocking — PR rejected / gate fails |
| **SHOULD** | Default; deviation needs a written reason in the PR. | Logged |
| **OPEN** | Decision or value not yet ratified — not a licence to guess. | Stop and ask |

### 0.4 Status legend (requirements, not rules)

`RV` runtime-verified · `IS` implemented-static · `P` partial · `U` unverified · `M` missing · `V` violated · `UNMEASURED` target frozen, no measurement.

---

## 1. Precedence and conflict handling

| ID | Rule | Source |
|---|---|---|
| `R-GIT-001` | **MUST** read sources in this order (top wins): (1) explicit owner instruction in the task → (2) `AGENTS.md` → (3) `docs/production-guide/` 00–15 → (4) repository source / contracts / migrations (wins on **facts**) → (5) prototype and older spec papers (UX intent only). | AGENTS §0 |
| `R-GIT-002` | **MUST NOT** silently resolve a conflict. State it, cite both sources, ask for a decision. | AGENTS §0 |
| `R-GIT-003` | If the repository contradicts the guide on a **fact** (endpoint, column, command) → the repository wins; **MUST** stop and report the drift instead of "fixing" code to match a document. | AGENTS §0 |
| `R-GIT-004` | If a task contradicts an invariant (§3) or a security/privacy rule (§5 / §14), **MUST** refuse the conflicting part and state the rule and the safe alternative. | AGENTS §0 |
| `R-GIT-005` | Required decisions that are **OPEN** (D-021 store payments; F-1 design D-1…D-3; C-1/C-2 API contract; C-14 Caddy↔Nginx) **MUST NOT** be guessed — stop and ask. | AGENTS §15 · Baseline §19.2 |

---

## 2. Hard stops — never do these (class A)

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-HARD-001` | **MUST NOT** `git push --force`, rewrite shared history, or amend pushed commits. | AGENTS §9 | review |
| `R-HARD-002` | **MUST NOT** `DROP` / `TRUNCATE` on production, delete backup or WAL files, or `rm -rf` data directories. | AGENTS §9 | stop |
| `R-HARD-003` | **MUST NOT** disable RLS, the ledger trigger or the audit trigger to make something work. | AGENTS §9 | DB / review |
| `R-HARD-004` | **MUST NOT** edit an applied migration file or the migrations table. Fix forward with a new numbered migration. | AGENTS §9, §6.3 · S-06 | review / DB |
| `R-HARD-005` | **MUST NOT** add a third-party SDK that collects location, contacts or advertising IDs. | AGENTS §9 | review / CI |
| `R-HARD-006` | **MUST NOT** submit a store build whose purchase flow contradicts the resolved payments option (D-021 is **OPEN** — no store submission until closed). | AGENTS §9, §14 | stop |
| `R-HARD-007` | **MUST NOT** print a token, password, JWT, refresh token, private key or full env dump — even for debugging. Mask `Authorization`, `Cookie`, `eyJ…`, `AKIA…`. If a secret is exposed: stop, do not repeat it, report the exposure path. | AGENTS §9 | review |
| `R-HARD-008` | **MUST NOT** run `migration 017` before NX-03 approval and NX-09 tracking. | Baseline BL-MNY-002 | stop |
| `R-HARD-009` | **MUST NOT** run `npm`, create a React app, or use Playwright for the dashboard — the Super Dashboard is Flutter Web (D-022). | AGENTS §0, §6.5 | review / CI |
| `R-HARD-010` | **MUST NOT** ship the HTML prototype, embed it in a WebView, or port its `localStorage`/DOM logic as production code. | AGENTS §0 | review |
| `R-HARD-011` | **MUST NOT** edit `AGENTS.md` without explicit owner instruction. | AGENTS header | review |
| `R-HARD-012` | **MUST NOT** commit or push unless the owner asks. Commit and push are separate operations. | AGENTS §10 | stop |
| `R-HARD-013` | **MUST NOT** skip, disable or delete a failing test to make CI pass. No `--no-verify`. No `t.Skip` without a linked issue and an expiry date. | AGENTS §8 | CI / review |
| `R-HARD-014` | **MUST NOT** log request bodies for auth, chat, dating or media endpoints. | AGENTS §9 | review |
| `R-HARD-015` | **MUST NOT** add `latitude`, `longitude`, `geography`, a GPS permission or a map-SDK dependency anywhere. | AGENTS §9 · S-02 | CI grep / review |
| `R-HARD-016` | **MUST NOT** add a new REST endpoint — REST is allowed only for **auth, media and health** (GraphQL is the only public API). | AGENTS §4 | review / contract test |
| `R-HARD-017` | **MUST NOT** touch production data, credentials or shared infrastructure without explicit owner authorization. | AGENTS §15 | stop |
| `R-HARD-018` | **MUST NOT** add top-level directories or new services without an owner-approved ADR in Part 01. | AGENTS §5 | review |

---

## 3. Invariant rules (INV-01…12, S-01…08)

> Each invariant **MUST** map to an automated test. Removing a test without an owner decision is a violation (`AGENTS.md §3`).

### 3.1 Product invariants

| ID | Rule | As-built (2026-12-09) |
|---|---|---|
| `R-INV-01` | Free-tier composer **MUST** expose exactly Feeling, Photo, Nearby (client tier state + server `kind` allowlist). | `U` |
| `R-INV-02` | Business tier **MUST** always expose the Business composer tab — explicit tier state, not CSS/visibility tricks. | `M` |
| `R-INV-03` | Free tier **MUST NOT** show points UI anywhere — server `tier` drives UI; never infer from local flags. | `P` |
| `R-INV-04` | Business posts **MUST NOT** appear in For You — query filter + DB guard + insert-time check; only Nearby. | `U` |
| `R-INV-05` | Business post cost **MUST** be `round(reach_km × 10)`; allowed 0.4 / 0.8 / 1.5 km → 4 / 8 / 15 points; server pricing function only. | `M` |
| `R-INV-06` | Insufficient balance **MUST** disable posting and show Contact Nexus; server **MUST** reject with `POINTS_INSUFFICIENT`. | `U` |
| `R-INV-07` | Verification **MUST** be 10,000 MMK one-time; boost 50 points — server-configured entitlements, not UI flags. | `P` |
| `R-INV-08` | Location **MUST** be stored/displayed at township level only — township FK/string; no geo columns; API validation. | `V` (C-15) |
| `R-INV-09` | Growth features (groups, referrals, events) **MUST** be free for both tiers — no tier check on those mutations. | `M` |
| `R-INV-10` | One phone ↔ one account; migration **MUST** be limited to 1 per 30 days with a 24 h cancel window — device binding service + DB constraints. | `P` |
| `R-INV-11` | Dating **MUST** be 3 openers / 7-day dormancy, remotely configurable in `ops.remote_config` — never hardcoded in the app. | `P` |
| `R-INV-12` | Dating **MUST** require 18+ — server-side attestation record + gate before any dating mutation. | `P` |

### 3.2 System invariants

| ID | Rule | As-built |
|---|---|---|
| `R-INV-S01` | Points **MUST** move only through balanced double-entry postings (`sum = 0`) inside a transaction with an idempotency key. Wallets never go negative. **No** direct `UPDATE ledger.balances`. | `P` |
| `R-INV-S02` | **No** `latitude`/`longitude`/`geography(Point)` anywhere; **no** GPS permission; email stored hashed; analytics exclude content and suppress aggregates below 20 users. | `V` |
| `R-INV-S03` | Tokens **MUST** be verified server-side on every request; refresh tokens rotate; reuse burns the family; device key hash binds the session. | `P` |
| `R-INV-S04` | Services **MUST** own their schemas — social code never writes `ledger`/`market`; money changes go through the ledger service/function. | `U` |
| `R-INV-S05` | Every admin write **MUST** be audited with actor, before/after, reason, request ID; RBAC enforced server-side. | `M` |
| `R-INV-S06` | Migrations **MUST** be forward-only; applied files immutable; destructive changes use expand → contract across releases. | `V` |
| `R-INV-S07` | **No** secret in the repo, logs, chat, screenshots or error messages. Required secrets **MUST** fail boot; there are no defaults. | `P` |
| `R-INV-S08` | No task is "done" without commit SHA + CI run ID + test output (§13). | `M` |

---

## 4. Identity, onboarding & session rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-IDN-001` | Device login **MUST** require proof of possession of a per-device key — never `device_id` + phone alone (F-1 is a live violation). | BL-IDN-001 | test (negative matrix) |
| `R-IDN-002` | Proof **MUST** be a nonce + timestamp-window challenge; server stores only a hash; replayed/stale nonces **MUST** be rejected. | BL-IDN-002 | test |
| `R-IDN-003` | A successful rebind **MUST** invalidate the old device (old device → 401). | BL-IDN-003 | test |
| `R-IDN-004` | `auto_code_hash` **MUST** be compared during device login (currently written, never read). | BL-IDN-004 | test |
| `R-IDN-005` | Sign-in **MUST** be Google/Apple only — **no guest accounts**. | AGENTS §1 | review / test |
| `R-IDN-006` | Onboarding **MUST** issue a unique **custom ID** — 4–16 chars, lowercase letters/digits, reserved list rejected, Unicode lookalikes rejected; duplicate under concurrency → exactly one success, loser gets `register.id_taken`. | AGENTS §1 · Part 13 §2.2 | test |
| `R-IDN-007` | Access tokens **MUST** be **EdDSA JWT, 15 minutes**. Refresh **MUST** be opaque, rotating, 30 days, reuse detection burns the family. | AGENTS §9 · D-019 | test |
| `R-IDN-008` | Google ID tokens and Apple identity tokens **MUST** be verified server-side (issuer, audience, expiry, signature). Client claims are never trusted. | AGENTS §9 | test |
| `R-IDN-009` | One active device per account. Migration is self-serve **once per 30 days** with a **24-hour cancel window**; further migrations go through support — enforced in the database. | AGENTS §9 · INV-10 | test / DB |
| `R-IDN-010` | A server-side logout endpoint **MUST** exist and invalidate the refresh token; revoked sessions **MUST** be rejected on every request. | BL-IDN-021/022 | test |
| `R-IDN-011` | Recovery OTP: 6 digits, 10-minute TTL in Redis, single-use (`GetDel`), constant-time comparison. | BL-IDN-010 | test |
| `R-IDN-012` | `phone_verified` **MUST NOT** be set `true` without a verified proof. | BL-IDN-012 | test |
| `R-IDN-013` | Staff access **MUST** be a separate identity: argon2id + TOTP, HttpOnly cookie + CSRF, Cloudflare Access in front. | AGENTS §9 | review |
| `R-IDN-014` | No phone numbers stored; email stored as a hash; display name is a nickname, not a legal name. | AGENTS §9 | CI grep / review |

---

## 5. Privacy & data-handling rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-PRV-001` | **No** coordinates, GPS permission or map SDK (see `R-HARD-015`). Township string/FK only. | INV-08 · S-02 · D-006 | CI grep |
| `R-PRV-002` | Email **MUST** be stored hashed (not plaintext; no unique `lower(email)`). | S-02 · C-5 | test / review |
| `R-PRV-003` | Media **MUST** be re-encoded server-side to strip EXIF (including GPS); MIME and size validated; scanned before public. | AGENTS §9 | test |
| `R-PRV-004` | Analytics **MUST NOT** include content; only pseudonymous UUIDs; aggregates below **20 users** suppressed; dating data never joins social reports. | AGENTS §9 · S-02 | test |
| `R-PRV-005` | Device identifier **MUST NOT** live in backup-eligible storage; Android `allowBackup=false` / data-extraction rules. | BL-PRV-005 | manifest test |
| `R-PRV-006` | Data-subject export and delete **MUST** exist and propagate (FR-DSR-01). | BL-PRV-006 | test |
| `R-PRV-007` | Logs carry method/path only — no tokens, no PII, no request bodies for auth/chat/dating/media. | BL-PRV-007 | review |
| `R-PRV-008` | Media **MUST** go presign → direct PUT/POST → server-complete → worker re-encode/scan; **bytes never proxy through the BFF**. | AGENTS §4 | review / test |
| `R-PRV-009` | Evidence files and reports **MUST NOT** contain a secret, DSN, token or PII; masked output only. | BL-PRV-009 | review |
| `R-PRV-010` | `OTP_DEBUG=1` is development-only; the dev top-up endpoint **MUST** return 404 when off. | BL-PRV-010 | test |

---

## 6. Money, ledger & payment rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-MNY-001` | Every balance change **MUST** be a balanced double-entry posting (`sum = 0`) in one transaction with an **idempotency key**; only that path writes `ledger.balances`; no negative balances. | S-01 | test / DB |
| `R-MNY-002` | A double-spend attempt **MUST** fail under concurrency (`-count=50`); a replayed idempotency key **MUST** return the original entry. | BL-MNY-004 | test |
| `R-MNY-003` | Handlers (`coins.go`, `market.go`, `payments.go`) **MUST NOT** write ledger balances directly. | BL-MNY-003 | review |
| `R-MNY-004` | Every mutation that moves money **MUST** carry `Idempotency-Key` (UUIDv7) with server-side replay handling. | AGENTS §7 | contract test |
| `R-MNY-005` | Manual adjustments **MUST** go through `ops.adjust_points` with a reason and audit; above threshold requires dual control. | AGENTS §9 | review |
| `R-MNY-006` | Price, cost, balance and credit **MUST** be server-authoritative — ignore client-supplied amounts. | AGENTS §9 | test |
| `R-MNY-007` | Schema-level checks **MUST** run: unbalanced journal entries = 0 rows; crafted insert cannot make a wallet negative; `ops.audit_log` rejects updates. | Part 13 §2.3 | DB test |
| `R-MNY-008` | While **D-021 is OPEN**: no in-app purchase UI, no store submission; ledger, vouchers, boosts and business posts may be built independently. | AGENTS §14 | stop |
| `R-MNY-009` | If D-021 = **A (store billing)**: server verifies purchase with Google/Apple, inserts `market.payment_events` idempotently, credits with key `store:<transactionId>`, acknowledges within the store deadline; replay and refund tests required. | AGENTS §14 · Part 14 §10 | test |
| `R-MNY-010` | If D-021 = **B/C (outside the apps)**: written payments-counsel approval in the decision register, all purchase CTAs/links removed from store builds, review notes prepared. | AGENTS §14 | evidence |
| `R-MNY-011` | Pricing **MUST** reject values other than 4 / 8 / 15 (0, 3, 5, 100 rejected). | Part 13 §2.1 | unit test |

---

## 7. Data model & migration rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-DB-001` | Migrations **MUST** be forward-only; applied files and the migrations table are immutable. Production **never** runs `down` — roll back code, not applied migrations. | AGENTS §6.3 · S-06 | review |
| `R-DB-002` | Migrations **MUST** start at **`012`** after `identity.schema_version = 11` (Part 03); do not renumber history. | AGENTS §6.3 | review |
| `R-DB-003` | Every schema PR **MUST** include a rollback note and the fresh-migrate output: empty DB → `go run ./cmd/migrate up` → `go test -tags=integration ./... -count=1`. | AGENTS §6.3 | CI job `migrate-fresh` |
| `R-DB-004` | The **fresh-DB rule**: every integration run and staging reset **MUST** apply **all migrations from 001** on an empty database. A migration that cannot run from zero is rejected even if it works locally. | Part 13 §1.3 | CI |
| `R-DB-005` | **One** migration runner only: `go run ./cmd/migrate version|up|down 1`; delete or wrap the other. | BL-DB-005 | review |
| `R-DB-006` | Destructive DDL **MUST** be expand → contract across releases: add nullable/new → backfill → switch reads → drop later. | AGENTS §7 · S-06 | review |
| `R-DB-007` | **UUIDv7** primary keys; **`timestamptz` UTC**; **`bigint` for MMK and points**; never float. | AGENTS §7 | review / DB |
| `R-DB-008` | Naming: `idx_`, `uq_`, `fk_`, `ck_` prefixes; plural snake_case tables; `citext` for custom IDs. | AGENTS §7 | review |
| `R-DB-009` | Every new table **MUST** have: grants for `nexus_app` (least privilege), RLS where tenant/user-scoped, `created_at`, and an index supporting its primary query. | AGENTS §7 | review |
| `R-DB-010` | Integration tests that call `resetDB` → `FlushDB` **MUST** run against a dedicated DB and Redis — never a shared/dev Redis. | BL-DB-009 | CI |
| `R-DB-011` | `017_ledger_posting.sql` **MUST NOT** be applied or included in fresh-migrate until NX-03 approves and NX-09 tracks it. | BL-MNY-002 | stop |
| `R-DB-012` | `ops` schema / `ops.remote_config` **MUST** exist for INV-11 (remote-configurable dating limits); it is currently absent. | BL-DB-006 | review |

---

## 8. API & contract rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-API-001` | **One public API: GraphQL** (`gqlgen`, schema-first in `contracts/`). REST only for **auth, media, health**. | AGENTS §4 · D-003 | contract test |
| `R-API-002` | Client **MUST** call only BFF `/graphql`, `/auth/*`, `/media/*`, WS — never the DB or services directly. | AGENTS §4 | review |
| `R-API-003` | Topology: `Flutter → BFF :8080 → social :8081 / dating :8082 (loopback only)`; admin API `:8090` loopback behind Cloudflare Access + Nginx; dashboard → admin API only. | AGENTS §1, §4 | review |
| `R-API-004` | Pagination **MUST** be cursor-only on stable `(created_at, id)` — **no offset pagination**. | AGENTS §7 | test |
| `R-API-005` | Schema changes **MUST** be additive within a release window; removals/renames need the Part 05 compatibility policy and owner-approved deprecation. | AGENTS §7 | contract diff |
| `R-API-006` | Contract tests **MUST** run: schema snapshot diff (removal/rename fails unless `schema-approved` + client-compat note), persisted-query validation, complexity/depth limit → `query_too_complex`, every documented error code has a producing test. | Part 13 §2.4 | CI |
| `R-API-007` | Errors **MUST** be typed domain errors with stable codes; never raw `pq`/`pgx` errors to clients. | AGENTS §7 | review |
| `R-API-008` | Every `byId` resolver **MUST** pass an IDOR probe test; authorization matrix per role × resource. | Part 13 §7 | CI (G2) |
| `R-API-009` | Auth rate limits **MUST** be 10/min + 60/h; exceeding → 429 with no bypass via header/IP spoof. | BL-API-016 | test (G1) |
| `R-API-010` | The BFF **MUST** expose `/healthz` and `/readyz`. | AGENTS §14 · Phase 1 | test |
| `R-API-011` | Client IP **MUST** come from a trusted-proxy allowlist (never trust the first `X-Forwarded-For`). | BL-API-019 | test |
| `R-API-012` | The client is **never** the enforcement point — tier, cost, balance, privacy, block/report and 18+ gates are server-side. | AGENTS §4 | review |

---

## 9. Build, style & codegen rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-BLD-001` | Generated code (`*.gen.go`, gqlgen output, `*.g.dart`, `*.graphql.dart`) **MUST** be committed; never hand-edit; `scripts/check-generated.sh` must show no diff. | AGENTS §5 | CI |
| `R-BLD-002` | Toolchain **MUST** be: Go **1.27.x**, Flutter **3.47.x** (CI pin; local 3.50.x tolerated), Docker, PostgreSQL client tools, Node 22 only for repository tooling. | AGENTS §6 | CI |
| `R-BLD-003` | Production host Go is 1.22.2 — **never build there**; cross-compile. | AGENTS §6 | review |
| `R-BLD-004` | Package boundaries (`bff`, `social`, `dating`, `worker`, `ledger`, `identity`) **MUST** be kept; a cross-package import that reverses a domain dependency is a design error — propose an interface instead. | AGENTS §4 | review |
| `R-BLD-005` | Go style: `gofmt` clean, `go vet` clean, `staticcheck` clean; wrap errors with `%w`; `context.Context` first parameter; no package-level mutable state; parameterized SQL only; row locks (`FOR UPDATE`) where money/counters are involved; table-driven tests with named cases; concurrency invariants get `-count=50`. | AGENTS §7 | CI |
| `R-BLD-006` | Dart/Flutter style: feature-first `features/<name>/{data,domain,presentation}`; widgets never call the API directly; `flutter analyze --fatal-infos` clean; `dart format` clean; **no hardcoded user-facing strings** (ARB, Myanmar first); **no raw hex colours** — use theme tokens; dashboard widgets contain no authorization logic. | AGENTS §7 | CI |
| `R-BLD-007` | GraphQL style: schema-first in `contracts/`; regenerate Go and Dart artifacts; never hand-edit generated types. | AGENTS §7 | CI |
| `R-BLD-008` | Comments explain **why**, not what; no commented-out code; behaviour/contract/schema changes update the matching guide part and `docs/` in the same PR. | AGENTS §7 | review |
| `R-BLD-009` | Secrets **MUST** come from env (`NEXUS_` prefix) or root-only `/etc/nexus/*.env` (0600); **no defaults**; missing required secret → boot fails. | AGENTS §9 · S-07 | test |
| `R-BLD-010` | Signing: `android/key.properties` is local-only and gitignored; CI decodes the keystore from secrets and fails closed. Verify upload cert SHA-256 `76cefa0bd66dbec47838d0b0770ea0942bf89881a8a9f00a461b04c7f689a79f` before release; never commit a keystore or password. | AGENTS §6.4 | CI |
| `R-BLD-011` | A missing script named in `AGENTS.md §6` is a **Phase 0 blocker** — record it; do not fabricate its output or substitute a result. | AGENTS §6.6 | review |
| `R-BLD-012` | Stack is fixed: Flutter Android-first, Dart 3, GraphQL client, secure storage, FCM; Flutter Web dashboard; Go GraphQL BFF; PostgreSQL 16 + PostGIS 3.4; Redis 7; Cloudflare R2 + CDN; Nginx + Cloudflare; GitHub Actions + GHCR + signed AAB. | AGENTS §1 | review |

---

## 10. Testing rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-TST-001` | Test level **MUST** match the change type: unit (pure logic) · integration against real Postgres (resolver/service) · fresh migrate + schema-invariant queries (migration) · double-spend + ledger balance + idempotency replay (money) · positive/negative token + reuse burn + migration limit (auth) · business-post/block exclusion + duplicate-free pagination (feed) · widget + device journey (Flutter UI) · widget + Chrome integration + RBAC denial (dashboard) · schema diff + persisted-query + codegen diff (contract) · budget check + EXPLAIN (perf path). | AGENTS §8 | CI |
| `R-TST-002` | A bug fix **MUST** include a regression test that fails before the fix. | AGENTS §8 | review |
| `R-TST-003` | Flutter golden tests **MUST** run only in CI (Linux) with bundled Myanmar fonts; **never** regenerate goldens on Windows. | AGENTS §8 | review |
| `R-TST-004` | Integration tests **MUST** use synthetic data only — never production PII. | AGENTS §8 · Part 13 §1.4 | review |
| `R-TST-005` | Coverage is tracked by **invariant coverage**, not a percentage: every invariant in Part 03 and every security rule in Part 08 needs a test that fails if the rule is removed. | AGENTS §8 · Part 13 §1.1 | review |
| `R-TST-006` | Integration-tagged tests need a dedicated DB + Redis (`NEXUS_TEST_DB_DSN`; test reset calls `FlushDB`). | AGENTS §6.2 · BL-DB-009 | CI |
| `R-TST-007` | Required suites **MUST** exist: onboarding ID race · device binding · refresh rotation · business-post double-spend · ledger invariants · feed isolation · moderation · dating · RLS · vouchers. | Part 13 §2.2 | CI |
| `R-TST-008` | E2E: 8 core journeys on the device matrix — low-end Android (2 GB RAM) + one iPhone-class; throttled 3G (400 kbps, 300 ms RTT) and 20% loss profiles are mandatory for chat, feed pagination and media upload. | Part 13 §3.2–3.4 | CI nightly |
| `R-TST-009` | Security tests: token abuse, rate-limit bypass, IDOR, upload abuse, webhook forgery, secret scan, dependency scan (govulncheck), SAST (staticcheck + gosec) — every PR. | Part 13 §7 | CI |
| `R-TST-010` | Accessibility & localization pass: contrast ≥ 4.5:1 (large ≥ 3:1), 1.3× text scaling, Myanmar line-height 1.75, tap targets ≥ 44×44 pt, no English leak on Myanmar-first screens. | Part 13 §3.3 | test |

---

## 11. Git, commit & PR rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-GIT-010` | Trunk-based: `main` is always deployable. Branch names `feat/<slug>`, `fix/<slug>`, `chore/<slug>`, `docs/<slug>`. | AGENTS §10 | review |
| `R-GIT-011` | Commits **MUST** use Conventional Commits: `feat:`, `fix:`, `chore:`, `docs:`, `test:`, `refactor:`, `perf:`, `build:`, `ci:`. | AGENTS §10 | CI / review |
| `R-GIT-012` | Stage **named files only**; never `git add -A` / `git add .` when unrelated work exists. | AGENTS §10 | review |
| `R-GIT-013` | Commit only when the owner asks; push only when the owner asks. Never amend or force-push a shared branch; revert with a new commit. | AGENTS §10 | stop |
| `R-GIT-014` | A PR **MUST** contain: what changed and why; test evidence (commands + output); migration plan if schema changed; rollback note for auth/money/infra/schema; doc updates. | AGENTS §10 | review |
| `R-GIT-015` | One review required; at single-owner size the owner may self-review with a written checklist that goes in the PR. | AGENTS §10 | review |
| `R-GIT-016` | **Do not** mix unrelated refactors, formatting sweeps or dependency upgrades into a feature PR. | AGENTS §10 | review |
| `R-GIT-017` | Every PR **MUST** state which baseline `BL-*` / rule `R-*` lines it touches and complete the baseline conformance checklist. | BL-REPO-002 | review |

---

## 12. AI-agent behaviour rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-AGT-001` | **Before writing**: read `AGENTS.md`, the relevant guide part, the target files, their tests, any related migration/contract; search the repo for the symbol/endpoint/table before assuming it exists. | AGENTS §11 | review |
| `R-AGT-002` | **Before writing**: restate the change in one sentence and list the files to touch. If the list touches auth, money, schema or public API, wait for explicit approval when the task didn't already authorize it. | AGENTS §11 | review |
| `R-AGT-003` | **Never invent** endpoints, GraphQL fields, tables, columns, env vars, CLI flags, feature flags or error codes. Propose the smallest addition with file references and ask. | AGENTS §11 | review |
| `R-AGT-004` | **Never guess** product rules (prices, tiers, dating parameters, migration limits). If a case is not covered → ask. | AGENTS §11 | review |
| `R-AGT-005` | **Never assume** a library, package or service exists because it is common — verify in `pubspec.yaml` / `go.mod` / code. | AGENTS §11 | review |
| `R-AGT-006` | Change only what the task requires; no drive-by refactors, renames or formatting; do not upgrade dependencies, change CI or alter infrastructure unless asked; remove scratch files; leave the worktree clean apart from intended changes. | AGENTS §11 | review |
| `R-AGT-007` | Run the relevant `AGENTS.md §6` commands and paste the **actual** output (masked). If a command cannot run, say exactly why and what remains unverified. | AGENTS §11 | review |
| `R-AGT-008` | Never claim a feature works because the code compiles — state what was and was not tested (device, network, browser). | AGENTS §11 | review |
| `R-AGT-009` | A CI pass is tied to a commit SHA and run ID — do not cite a run that predates the change. | AGENTS §11 | review |
| `R-AGT-010` | If a test fails: fix the cause or report it. Do not delete, skip or loosen the assertion. | AGENTS §11 | review |
| `R-AGT-011` | **Stop and ask** when: the task conflicts with an invariant / security rule / ratified decision; two sources disagree and the repo does not settle it; the change touches money, auth, privacy, schema or a public contract without explicit instruction; required credentials/device/environment are missing; acceptance criteria are not testable as written. | AGENTS §11 | stop |
| `R-AGT-012` | When asking: state the options, the tradeoff, the recommendation and the exact decision needed. Do not proceed on a guess. | AGENTS §11 | review |
| `R-AGT-013` | Report tersely and factually: what changed, evidence, what is unverified, next step. No secrets or PII in any message, commit or evidence file. | AGENTS §11 | review |
| `R-AGT-014` | If the source repository is not readable at a stable SHA, stop and answer exactly: `BLOCKED: source not accessible at a stable SHA.` | Baseline §14.6 | stop |

---

## 13. Evidence & definition-of-done rules

| ID | Rule | Source | Enforcement |
|---|---|---|---|
| `R-EVD-001` | A task is complete only when all five exist: (1) code/config merged to `main` via a linked PR; (2) tests at the required level green in CI for the final SHA; (3) evidence file; (4) rollback note for schema/infra/money/auth; (5) docs updated. | AGENTS §12 | review |
| `R-EVD-002` | The evidence file **MUST** be `docs/production-guide/evidence/<item-id>.md` with: item/PR · commit SHA · CI run URL/ID · commands run + result · tests added and what they prove · manual verification · rollback note · docs updated · approver/date · timestamp (UTC). | AGENTS §12 | review |
| `R-EVD-003` | A local green run is not evidence. A chat statement is not evidence. A screenshot without a commit SHA is not evidence. | AGENTS §12 | review |
| `R-EVD-004` | Gate evidence **MUST** be `docs/production-guide/evidence/G0.md … G8.md`: candidate SHA, CI run, migration version, environment; automated evidence table; manual evidence table; exceptions/known issues; sign-off (Eng / Product / Owner). | Part 13 §9.2, §10.1 | gate |
| `R-EVD-005` | **Any missing row = the gate is open.** A gate can be reopened by a post-release incident (recorded in the same file, with a regression test). | Part 13 §9.2 | gate |
| `R-EVD-006` | Release sign-off **MUST** record: app SHA/tag, backend SHA, gates closed G0–G8 (links), test summary, known issues file, rollout plan, rollback slot, approvals. | Part 13 §10.2 | gate |
| `R-EVD-007` | Evidence files are append-only per release; a re-run adds a dated section. | BL-QA-021 | review |

### 13.1 Gate exit criteria (G0–G8 — the short form)

| Gate | Theme | Exit (must all exist) |
|---|---|---|
| **G0** | Foundations | CI (lint/vet/staticcheck/govulncheck/tests) · fresh-DB migrate · dev compose boots · backup+restore drill · secret scan clean · staging exists |
| **G1** | Identity | G0 · Google+Apple verification tests · onboarding + custom-ID race · refresh rotation + reuse burn · device bind + 1/30-day migration + 24 h cancel · session revocation · auth rate limits · mobile onboarding on 2 devices |
| **G2** | Social core | G1 · post create (3 kinds) · media pipeline with EXIF strip · For You excludes business posts · Nearby township · likes/comments · block/mute · report + P1 quarantine · feed load SLO · IDOR + upload abuse tests |
| **G3** | Chat | G2 · send idempotency · offline queue + reconnect exactly-once · WS auth · block enforcement · push on 2 platforms · dormancy job · chat load (1,000 sockets) |
| **G4** | Business & money | G3 · tier gating · ledger invariants · pricing 4/8/15 · double-spend · voucher issue/redeem · boost lifecycle · verification flow · receipt · reconciliation day-1 empty · dashboard money screens RBAC + audit · month-end dry run |
| **G5** | Growth | G4 · referral attribution · group create · event interest · growth events · no PII in analytics · k≥20 suppression verified |
| **G6** | Dating (flag) | G5 · 18+ gate · dating profile/photos · like/match canonical · 3 openers / 7 days config-driven · dating isolation · moderation coverage · staffing confirmed |
| **G7** | Hardening | G6 or dating deferred in writing · pentest complete · critical/high fixed + retested · load 2× peak within SLO · DR RTO 2 h / RPO 15 m · a11y + l10n pass · dashboards/alerts live · on-call staffed · runbooks drilled |
| **G8** | Launch | G7 · store listings approved · staged rollout plan · status page · support macros · privacy policy · go/no-go signed · rollback rehearsed · **D-021 closed** |

> The upgrade plan's 9-item checklist (G1–G9) is a checklist, not a second gate system — **never report "G9 passed"**. Gates are canonical only as G0–G8.

---

## 14. Performance rules (release targets — frozen)

| ID | Rule | Target |
|---|---|---|
| `R-PRF-001` | Cached first feed render | ≤ 500 ms |
| `R-PRF-002` | Critical API p95 | ≤ 300 ms |
| `R-PRF-003` | Cold app startup | ≤ 2.5 s |
| `R-PRF-004` | Warm app startup | ≤ 1.2 s |
| `R-PRF-005` | Scroll | 60 FPS target on low-end Android |
| `R-PRF-006` | Crash-free sessions | ≥ 99.8% at release (halt floor 99.5%) |
| `R-PRF-007` | Thumbnail display | ≤ 1 s on a normal test network |
| `R-PRF-008` | Chat local send feedback | ≤ 100 ms |
| `R-PRF-009` | Duplicate messages after retry | 0 |

| ID | Rule | Source |
|---|---|---|
| `R-PRF-010` | Every metric **MUST** be measured on a named physical Android device, network profile and dataset; the setup is recorded in the evidence file. | AGENTS §13 |
| `R-PRF-011` | All §14 targets are currently `UNMEASURED` — **MUST NOT** be quoted as achieved. | BL-PERF-015 |
| `R-PRF-012` | Performance-sensitive changes **MUST** attach before/after measurements and an EXPLAIN for the query. | AGENTS §8 · BL-PERF-013 |
| `R-PRF-013` | Load targets **MUST** be met: feed 200 rps → p95 < 400 ms, err < 0.5% · post create 50 rps → p95 < 500 ms · chat 1,000 sockets → delivery p95 < 3 s · business post 20 rps → p95 < 700 ms · presign 50 rps → p95 < 200 ms · soak 2× peak 2 h → memory growth ≤ 10% · spike 0→5× in 60 s → recover ≤ 2 min. | Part 13 §6.1 |
| `R-PRF-014` | Capacity before G8: PG connections < 70%, no lock waits > 1 s; Redis < 70% with 0 steady evictions; Node CPU < 70% at p95; outbox lag < 5 s; p95 within SLO for the soak. | Part 13 §6.3 |
| `R-PRF-015` | If no physical device is available, report **unverified** rather than estimate. | BL-PERF-012 |

---

## 15. Release rules

| ID | Rule | Source |
|---|---|---|
| `R-REL-001` | **Android is the launch platform**; iOS builds are out of scope until the owner reopens them in writing. | AGENTS §0, §14 |
| `R-REL-002` | Release proceeds only through G0 → G8; G8 requires D-021 closed, store listings approved, staged rollout plan, status page, support macros, privacy policy, go/no-go signed, rollback rehearsed. | Part 13 §9.1 |
| `R-REL-003` | **Staged rollout**: e.g. Play 5% → 25% → 100% with 24 h observation each; internal testers → limited rollout → monitor crash / API latency / login failure / chat delivery / payment-ledger metrics → raise only if stable; error rate rising → stop rollout and roll back. | Part 13 §10.2 · Upgrade Plan §6.2 |
| `R-REL-004` | Release records **MUST** tie app version, backend version and schema version together; do not assume a DB migration can be undone by rolling back the app. | Upgrade Plan §6.2 |
| `R-REL-005` | Severity policy: S1 (data loss / security breach / payment error / crash on launch / outage) blocks · S2 (core journey broken) blocks · S3 ships with owner approval + known-issues note · S4 cosmetic. Triage SLA S1 1 h, S2 4 h, S3 next business day; known-issues list per release. | Part 13 §8 |
| `R-REL-006` | Hotfix: branch from the production tag → minimal fix + regression test → CI green → same pipeline; release-candidate SHA is immutable. | Part 13 §12 |
| `R-REL-007` | Launch timeline follows Part 15 (`T−21 → T+30`, go/no-go). | Part 15 |
| `R-REL-008` | Every change carries a rollback note; schema/auth/money/infra changes need a written rollback path. | AGENTS §12 |
| `R-REL-009` | Blue/green deploy is **PROPOSED** (D-016) — not verified as configured. | Baseline §15 |

---

## 16. Enforcement map — where each rule group is checked

| Rule group | Primary enforcement | Gate |
|---|---|---|
| `R-HARD-*` | review + stop conditions | all |
| `R-INV-*` | automated test per invariant; invariant-coverage map | G1–G6 |
| `R-IDN-*` | negative token matrix, reuse-burn, migration-limit, device proof tests | G1 |
| `R-PRV-*` | grep (geo/keywords), EXIF fixture, analytics suppression unit, manifest check | G2 / G6 |
| `R-MNY-*` | `TestBoostDoubleSpend -count=50`, ledger balance query, idempotency replay, pricing table | G4 |
| `R-DB-*` | `migrate-fresh` CI job, schema-invariant queries, review | G0 |
| `R-API-*` | schema diff, persisted-query validation, contract tests, IDOR table test, rate-limit test | G2 |
| `R-BLD-*` | CI (gofmt/vet/staticcheck/govulncheck), `check-generated.sh`, `preflight.sh` | G0 |
| `R-TST-*` | CI test suites, nightly E2E, device matrix | G1–G7 |
| `R-GIT-*` | PR review checklist | all |
| `R-AGT-*` | session stop conditions + PR review | all |
| `R-EVD-*` | gate evidence files (`G0.md … G8.md`), release sign-off | G0–G8 |
| `R-PRF-*` | k6 load runs, device traces, evidence file | G7 |
| `R-REL-*` | G8 go/no-go, release sign-off, store review notes | G8 |

---

## 17. Changing these rules

| ID | Rule |
|---|---|
| `R-CHG-001` | A rule **MUST NOT** be changed in a PR. Changes go through the baseline change-control procedure (`NEXUS-BASELINE-v1.0` §17): RFC → class A/B/C → owner sign-off → new baseline version → this file's matching version bump. |
| `R-CHG-002` | If a rule in this file conflicts with `NEXUS-BASELINE-v1.0` or `AGENTS.md`, the baseline / AGENTS.md wins and the mismatch is reported as a defect in this file. |
| `R-CHG-003` | New rules take the next free `R-<AREA>-<NNN>`; retired rules are marked `REMOVED` and kept. |

---

## Appendix — PR conformance block (paste into every PR)

```markdown
### Rules conformance — NEXUS-RULES-v1.0
- [ ] No R-HARD-* violated
- [ ] No R-INV-* (INV-01…12) or R-INV-S* (S-01…08) contradicted
- [ ] Identity/session rules R-IDN-* held (no guest · Google/Apple only · 15-min EdDSA · rotating refresh)
- [ ] Privacy rules R-PRV-* held (no geo · email hashed · EXIF strip · suppression <20)
- [ ] Money rules R-MNY-* held (double-entry · idempotency · no direct balance writes)
- [ ] Data rules R-DB-* held (forward-only · fresh-migrate output · no 017)
- [ ] API rules R-API-* held (GraphQL only · cursor pagination · contract test)
- [ ] Build rules R-BLD-* held (generated code committed · analyze clean · no hardcoded strings)
- [ ] Tests per R-TST-* added and executed
- [ ] Git/PR rules R-GIT-* followed
- [ ] Evidence per R-EVD-* (SHA + CI run ID + evidence file + rollback note)
- [ ] Performance (R-PRF-*) measured if the path is sensitive
- [ ] Touched BL-* / R-* lines listed
```

---

**Next:** this file lives at `rules/NEXUS-RULES-v1.0.md`; a rule change follows `NEXUS-BASELINE-v1.0` §17. Derived from `NEXUS-BASELINE-v1.0` (Rev 3) and `AGENTS.md` (2026-12-05).
