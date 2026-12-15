# Nexus — Production Grade Guide

**Document set version:** 1.3 · **Date:** 2026-12-07
**Scope:** Project building → production deployment → app live (Play Store / App Store) → steady-state operations.
**Product:** Nexus — Myanmar-first social + dating app with a two-tier model (free user, business owner), township-level location privacy, points-based business posts, and a single-owner Super Dashboard combining platform admin and business tools.
**Repository of record (main):** `https://github.com/NexusAppBuilder/nexus-production.git`
**Local working copy:** `C:\Users\KoMaw\Documents\nexus-production`

This is the master index. Read it first; it defines the rules every other part assumes.

> **Recorded conflicts and scope hold (README §6):**
> - **C-03 — scope hold (`RD-027` `APPROVED`):** ledger, points, vouchers, boosts, business posts, and marketplace are held out of v1 and not carried into the corrected Rev 5. Any decision, invariant, schema, endpoint, screen, or schedule in this guide set that describes those domains is retained as post-v1 design reference only; do not build them in v1. Premium (`RD-038`) is unaffected.
> - **C-05 — location wording:** "township-level only" applies to the personal profile and content (`[O]-02`). Nearby Discovery is a separate retained module governed by `[O]-08` (`RD-029`, `RD-031`, `RD-032`).
> - **C-06 — guest identity (`OPEN`):** the guide-set model is Google/Apple sign-in only; the corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:33–45, 72, 96, 118–124`) defines guest accounts and `POST /auth/guest`. Owner decision required — do not silently resolve.

---

## 1. How to use this guide

1. Read Part 01 (product + architecture) and Part 02 (development environment) before writing code.
2. Freeze the database contract in Part 03 before building the API (Part 04/05) — the schema is the hardest thing to change later.
3. Build backend, contract, and app in the order: **DB → domain services → GraphQL contract → Flutter client → Super Dashboard**.
4. Treat Part 13 (QA + release gates) as the definition of done. No stage advances without its evidence record.
5. Use Part 09 (infra) and Part 10 (runbooks) during deployment; use Part 14 (store launch) only after all gates pass.
6. Every command in this guide is written to be copy-pasteable on the stated host. Where a value is environment-specific it is a variable, not a secret.

**Rule:** nothing in this guide is "done" because it was written. Each item is done when the evidence named in §10 exists.

---

## 2. Part map

| # | File | Contents |
|---|---|---|
| 00 | `00-INDEX.md` | This index: rules, decision register, conventions, glossary |
| 01 | `01-PRODUCT-ARCHITECTURE.md` | Personas, tiers, business model, C4 context/container views, service topology, ADRs, environments |
| 02 | `02-DEVELOPMENT.md` | Repo layout, local Windows setup, Docker dev stack, env vars, migrations, seed, run/test commands, branch & review workflow |
| 03 | `03-DATABASE.md` | Full DDL: identity, social, dating, market, ledger, ops; roles/grants, RLS, indexes, triggers, retention, backups, migration policy |
| 04 | `04-BACKEND.md` | Go service internals: bootstrap, config, auth (Google/Apple), sessions, device binding, middleware, feeds, chat, media, points ledger, outbox, workers, notifications |
| 05 | `05-API-CONTRACT.md` | Complete GraphQL SDL, operations, pagination, errors, subscriptions, REST auth/media endpoints, versioning, rate limits |
| 06 | `06-FLUTTER-APP.md` | Flutter architecture, flavors, secure storage, auth, GraphQL client, offline, push, deep links, tier gating, localization, tests, build/signing |
| 07 | `07-SUPER-DASHBOARD.md` | Single-owner Admin + Business console: stack, RBAC matrix, every module, admin API, audit, safeguards, UI spec, deployment |
| 08 | `08-SECURITY-PRIVACY.md` | Threat model, authZ, secrets, encryption, township privacy, PII minimization, retention/deletion, moderation/CSAM, abuse, ASVS checklist, incident response |
| 09 | `09-INFRASTRUCTURE-CICD.md` | VPS hardening, systemd, Nginx, TLS, Postgres/Redis ops, object storage, CI/CD workflows, blue/green deploy, rollback, Cloudflare, monitoring stack |
| 10 | `10-OPERATIONS-RUNBOOKS.md` | SLOs, alert catalog, on-call, and step-by-step runbooks with exact commands |
| 11 | `11-MONETIZATION-LEDGER.md` | Points economy, top-up (manual voucher → PSP), verification, boosts, refunds, reconciliation, invoicing, fraud controls |
| 12 | `12-ANALYTICS-GROWTH.md` | Event taxonomy, PII-free analytics, KPI definitions, funnels, dashboards, experimentation |
| 13 | `13-QA-RELEASE-GATES.md` | Test pyramid, environments, gap analysis vs v7 spec, stage gates G0–G8, evidence log, sign-off templates, load/security/accessibility/localization QA |
| 14 | `14-APP-STORE-LAUNCH.md` | Play Console end-to-end (12-testers rule, data safety, closed testing, staged rollout), App Store path, assets, deep-link verification, signing |
| 15 | `15-LAUNCH-POSTLAUNCH.md` | T-14 → T+30 launch runbook, go/no-go, support, cost model, capacity triggers, monthly ops calendar, handoff |

Supporting files in this guide set (already exist, referenced here):

- `nexus-social-shell-v16.html` / `.min.html` — final interactive prototype (tier behavior is the UX reference).
- `nexus-v15-production-blueprint.md` — tier/points/location behavior handoff.
- `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` — B1–B5 decision paper (partially superseded; see D-004).
- `NEXUS-v1-USABILITY-TEST.md` — 5-user test kit and freeze gates.
- `logo.png` — brand mark.

---

## 3. Ground truth vs. proposal (read this before trusting any detail)

The production repository of record is `https://github.com/NexusAppBuilder/nexus-production.git`; its local working copy is `C:\Users\KoMaw\Documents\nexus-production`. This guide set is authored alongside the prototype and product documents and therefore separates verified facts from design decisions. Where the repository and this guide disagree on a fact, the repository wins (state the drift; do not silently "fix" either side).

### 3.1 Verified facts (from the built system and prior delivery records)

| Area | Fact |
|---|---|
| Client stack | Flutter (stable; local 3.50.0 / CI pinned 3.47.x), Dart 3.x, Android SDK; no iOS toolchain on the Windows host |
| Backend | Go, `-race` in CI on ubuntu-24.04 with pinned Go 1.27.1 + gcc-14; local Go 1.27.4 cross-compiles static Linux binaries |
| API surface | GraphQL BFF in front of Go domain services; integration harness expects `TEST_SOCIAL_URL` / `TEST_DATING_URL` |
| Database | PostgreSQL 16 + PostGIS 3.4; schemas `identity`, `social`, `dating`, `market`, `ledger`; `identity.schema_version` at 11 |
| DB roles | `nexus_owner`, `nexus_app`, `nexus_moderator`, `nexus_social`, `nexus_dating`; `deploy/init-roles.sql`; `cmd/migrate` |
| Cache/queue | Redis 7 (WSL locally on 6379; test DB 15) |
| Containers | `nexus-postgis` (`postgis/postgis:16-3.4`, host port 5434); image builds routed to CI → GHCR |
| CI/CD | GitHub Actions: `ci.yml` (verify), `release.yml` (images + size gate + GHCR), `mobile-release.yml` (`v*` tags) |
| Production host | `root@149.28.136.202`, key `~/.ssh/id_nexus`; prod Go 1.22.2; Nginx + systemd |
| Android signing | Upload keystore provisioned; release APK cert `CN=Golden Goal, O=NEXUS, C=MM`, SHA-256 `76cefa0b…f689a79f`; CI decodes the same keystore from secrets and fails closed |
| Prototype behavior | Tier gating, points math (`round(km × 10)`), township-only location, growth surfaces — see `nexus-v15-production-blueprint.md` |
| Stage model | Stage-gated Roadmap v3 (S0–S8), P0/P1/P2 backlog; external gates: independent pentest at S4, moderation staffing/SLA at S4/S5 |

### 3.2 Proposals in this guide (must be ratified before build)

| Proposal | Where | Default |
|---|---|---|
| Canonical DDL for all schemas | Part 03 | This document is the schema of record; reconcile numbering with `identity.schema_version` |
| Three deployables (`bff`, `social`, `dating`) + worker | Part 01, 04 | Modular monolith split by product surface; if the repo is one binary, keep package boundaries and split at S4 |
| `ops` schema for moderation/audit/config | Part 03 | New schema; does not alter the five product schemas |
| ~~Super Dashboard = React/Vite SPA + admin GraphQL~~ | Part 07 | **Superseded by D-022** — the dashboard is Flutter Web (`apps/dashboard`), static `build/web` behind Nginx, no SSR |
| Manual points top-up (voucher) before PSP | Part 11 | Launch with manual/offline settlement, PSP in Phase 2 |
| Domain names `nexus.mm`, `api.nexus.mm`, `admin.nexus.mm`, `cdn.nexus.mm` | All | Placeholders; substitute owner-confirmed DNS names |
| Android `applicationId` `mm.nexus.app` | Part 06, 14 | Must match the Play Console app that will be created; cannot change after first upload |

If a proposal conflicts with the repository, **the repository wins** and this guide must be amended in the same PR.

---

## 4. Decision register

All product/engineering decisions that materially shape the build. Each has an owner and a status. "Ratified" means the decision is frozen until a written reversal.

| ID | Decision | Status | Rationale |
|---|---|---|---|
| D-001 | Go backend + PostgreSQL, not Firebase/Firestore | Ratified (supersedes B3) | SQL moderation/reporting, predictable cost, ledger integrity, no vendor lock-in |
| D-002 | PostgreSQL 16 + PostGIS, schemas `identity/social/dating/market/ledger` (+`ops`) | Ratified | Matches deployed system; domain isolation |
| D-003 | GraphQL BFF as the only mobile-facing API; REST only for auth, media, health | Ratified | One typed contract, fewer round trips, codegen for Flutter |
| D-004 | Firebase/Firestore recommendation in `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` B3 is void | Ratified 2026-11 | The product shipped on Go/Postgres instead |
| D-005 | Dating isolated in its own service + DB role; 18+ only | Ratified | Safety/compliance blast-radius control |
| D-006 | Personal profile/content location is township-level only; **no lat/lng columns on profile/content/business tables** (`[O]-02`); Nearby Discovery is a separate module governed by `[O]-08` (README §6 C-05) | Ratified + owner decisions | Privacy promise made in-product; reduces breach impact |
| D-007 | Points are a server-side double-entry ledger; client balance is display-only | Ratified | Prevents tampering; required for refunds/audit |
| D-008 | Business post price `round(reach_km × 10)`, `reach_km` chosen from owner-configured tiers | Ratified (product) | Preserves prototype behavior; see §11 for privacy-safe mapping |
| D-009 | Verification fee 10,000 MMK one-time; boost 50 points | Ratified (product) | Matches prototype copy |
| D-010 | One phone ↔ one account; 1 migration/30 days + 24h cancel window | Ratified (B1 default) | Abuse control vs support cost |
| D-011 | Dating openers = 3; dormancy = 7 days; remotely configurable | Ratified (B2 default) | Lower pressure, less spam |
| D-012 | 18+ self-declaration at launch; KYC/liveness in Phase 2 | Ratified (B5 default) | Cost/privacy tradeoff; paired with fast enforcement |
| D-013 | Myanmar-first UI, English fallback; all strings in ARB files | Ratified | Product promise |
| D-014 | Manual points settlement at launch; PSP integration later | Proposed | No payment gateway contract yet; avoids blocked launch |
| D-015 | Single-owner Super Dashboard with role scaffolding for future staff | Ratified | Matches operating model; least-privilege ready |
| D-016 | Blue/green app deploys on one VPS; Postgres on the same host initially | Proposed | Cost; revisit at >50k MAU or single-point-of-failure review |
| D-017 | Object storage: S3-compatible (Cloudflare R2) via presigned URLs | Proposed (supersedes S3/R2 choice, keeps R2) | Zero egress, edge delivery for Myanmar |
| D-018 | Media moderation: hash match + classifier + human queue | Proposed | CSAM duty of care |
| D-019 | Access JWT 15 min + rotating opaque refresh 30 days | Proposed | Standard, revocable |
| D-020 | English is the language of this document set; product UI is Myanmar-first | Ratified | Engineering handoff clarity |
| D-021 | Store distribution of points purchase requires Play Billing / StoreKit (option A) unless counsel approves B/C in writing | **Open — must close before G8** | Play Payments policy + Apple 3.1.1; see Part 14 §0; supersedes the in-app purchase part of D-014 |
| D-022 | Super Dashboard is **Flutter Web** in `apps/dashboard`; React/Vite/TypeScript and `npm`/Playwright tooling are superseded | Ratified (owner directive 2026-12-05) | One Dart toolchain and test runner with the mobile app; static `build/web` served by Nginx behind Cloudflare Access |
| D-023 | Encryption provider = **`gcpkms`**; device attestation = **`playintegrity`**; two least-privilege service accounts | Ratified (owner directive 2026-12-07) | Play Integrity already requires a GCP project, so KMS stays on one vendor; implementation detail and open items in §4.1 |

### 4.1 D-023 implementation detail

**Scope.** `CRYPTO_PROVIDER=gcpkms` wraps the data-encryption key for the DSR export envelope (`dsr.go` encrypt/decrypt only; no other data path). `ATTESTATION_PROVIDER=playintegrity` gates `GET /api/v1/radar` and `POST /api/v1/dating/swipe` on a fresh, single-use nonce record.

**Blast radius.** Turning `playintegrity` on in production affects **both** endpoints for every user. The client attests best-effort in the background after login, so a Play Integrity failure is invisible to the user and surfaces as `403` on radar and dating swipe. Outside development the API rejects the `log` provider, so there is no "attestation off" production mode.

| Service account | Grant | Env var |
|---|---|---|
| KMS | `roles/cloudkms.cryptoKeyEncrypterDecrypter` on the one key resource | `GCP_SERVICE_ACCOUNT_JSON` |
| Play Integrity | Play Integrity API enabled in the project; app-level access in Play Console for the account | `GOOGLE_SERVICE_ACCOUNT_JSON` |

The two env names differ and **both** must be populated; each value is single-line JSON (env values cannot span lines). No AWS KMS variables (`KMS_KEY_ID`, `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION`) are used.

**Open / unverified (as of 2026-12-07).**

- Play Console app with package `mm.nexushub.nexus_app` — existence and linkage to the GCP project **UNKNOWN**.
- The guide's §3 placeholder (`mm.nexus.app`) disagrees with the repository (`mobile/android/app/build.gradle.kts`); the repository wins and `GOOGLE_PLAY_PACKAGE_NAME` must match the Play Console app, not the placeholder.
- KMS key ring/key not created; resource path is a placeholder.
- `docker compose config -q` against a dummy env file not yet run (no Docker on the build host).
- Real `encrypt`/`decrypt` and `decodeIntegrityToken` calls unverified; only `Validate()` presence checks passed.

The S-02 disposition proposed in the migration-016 review takes the next free decision ID.

---

## 5. Environment matrix

| Environment | Purpose | Data | Who can deploy | URL pattern |
|---|---|---|---|---|
| Local | Developer machines | Synthetic + `nexus_ci_*` DBs | Developer | `http://localhost:8080` |
| CI | Automated verification | Ephemeral Postgres/Redis services | Actions | n/a |
| Staging | Pre-production rehearsal, store builds | Anonymized/synthetic | Release manager | `stg.api.<domain>` (Cloudflare Access) |
| Production | Live users | Real | Owner via approved deploy | `api.<domain>` |

Rules:

- **No production data in staging.** Staging seeds are generated by `cmd/seed --profile=staging`.
- **No direct writes to production** except through the API, the Super Dashboard, or a reviewed migration.
- Staging must run the **same container image digest / binary SHA** that production will run.

### 5.1 Version matrix

| Component | Version | Notes |
|---|---|---|
| Go | 1.27.x (CI 1.27.1) | Prod host has 1.22.2 — never build there; cross-compile `CGO_ENABLED=0 GOOS=linux GOARCH=amd64` |
| Node (tooling only) | 22 LTS | Repository tooling and scripts only; the dashboard builds with Flutter (D-022) |
| Flutter | CI 3.47.x; local 3.50.x | Pin in CI; document local drift |
| PostgreSQL | 16.x + PostGIS 3.4 | `postgis/postgis:16-3.4` |
| Redis | 7.x | AOF everysec |
| Nginx | 1.24+ | HTTP/2, brotli if available |
| Android | compile/target latest required by Play at submission | verify Console requirement each release |
| Ubuntu | 24.04 LTS | Prod and CI parity |

---

## 6. Non-negotiables

These are invariants. A PR that violates one is rejected regardless of feature value.

1. **Secrets never enter the repo, logs, chat, or screenshots.** Environment files are mode `600`; CI secrets are masked; tokens are never printed even when debugging.
2. **No stored coordinates for profile/content.** No `latitude`/`longitude`/`geography(Point)` columns for users, posts, groups, events, or businesses; raw GPS is memory-only and never reaches the DB. Township strings only (`[O]-02`). Nearby Discovery is a separate retained module governed by `[O]-08` (geohash-7 + weekly jitter 200–500 m; band/bearing only to the client; consent per `RD-032`; README §6 C-05).
3. **No client-trusted money.** Points and MMK move only through balanced double-entry postings created server-side in one transaction with an idempotency key. Only the ledger module's posting path may update `ledger.balances` as its in-transaction aggregate; no other service writes it (S-01).
4. **No business post in For You.** Enforced at query level and with a DB check/consumer guard; the client is not the enforcement point.
5. **Dating is 18+ and isolated.** No dating data in social feeds, exports, or analytics dimensions below city level.
6. **Every admin write is audited** with actor, before/after, reason, request ID.
7. **Every migration is forward-only and reversible by expand/contract**, never by editing an applied file.
8. **No destructive production action without a confirmed backup and an explicit owner instruction.**
9. **PII is minimized at write time**: OAuth subject + display name + township are the identity core; no email/phone plaintext unless legally required.
10. **A release is not "done" without evidence**: CI run URL/ID, commit SHA, artifact hash, and the test/screenshot trail named in Part 13.

---

## 7. Canonical conventions

### 7.1 Identifiers

- **Primary keys:** UUIDv7 generated in Go (`github.com/google/uuid` `NewV7`), column type `uuid`.
- **Time:** `timestamptz`, UTC. Presentation converts to `Asia/Yangon`. Never store local time.
- **Money:** MMK as `bigint` (no subunit in practice). Points as `bigint`. **Never float.**
- **Text:** `text` + `CHECK` constraints; `citext` for case-insensitive custom IDs and handles.
- **Enums:** Postgres `text` + `CHECK` (easier to evolve than native enums); API exposes GraphQL enums.
- **Soft delete:** `deleted_at timestamptz` only where the product needs restore/audit; otherwise hard delete via retention job.

### 7.2 Naming

| Thing | Convention | Example |
|---|---|---|
| Schema | lowercase domain | `social` |
| Table | plural snake_case | `posts`, `chat_members` |
| Column | snake_case | `created_at` |
| Index | `idx_<table>_<cols>` | `idx_posts_township_created` |
| Unique | `uq_<table>_<cols>` | `uq_users_custom_id` |
| FK | `fk_<table>_<ref>` | `fk_posts_author` |
| Check | `ck_<table>_<rule>` | `ck_posts_kind` |
| GraphQL type | PascalCase | `BusinessPost` |
| Go package | short lowercase | `feed`, `ledger` |
| Env var | `NEXUS_` prefix | `NEXUS_DB_DSN` |

### 7.3 Branch / commit / review

- Trunk-based: `main` always deployable; short-lived `feat/<slug>`, `fix/<slug>`, `chore/<slug>`.
- Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `test:`, `refactor:`, `perf:`, `build:`, `ci:`).
- PR requires: green CI, one review (owner may self-review with a written checklist at this team size), migration plan if schema changes, and a rollback note.
- **Never amend or force-push a shared branch.** Revert with a new commit.

### 7.4 API conventions

- GraphQL endpoint `POST /graphql`; persisted queries in production (allowlist).
- Cursor pagination (Relay connections), stable sort key `(created_at, id)`.
- Mutations that move money or create value (Part 05 §6) require an `Idempotency-Key` header (UUIDv7), retained 24 h; for `sendMessage` it MUST carry the same UUID as `clientMsgId` — one message, one key.
- Errors use a stable `code` + human `message`; never leak SQL or stack traces.
- Timestamps are RFC 3339 UTC strings.

### 7.5 Documentation conventions

- Each part is self-contained but cross-references by part number.
- Code blocks are labeled with the target path in the first line comment.
- "MUST / SHOULD / MAY" follow RFC 2119 semantics.
- Anything not verified is marked **[PROPOSED]** or **[UNVERIFIED]** inline.

---

## 8. Roles and responsibilities (RACI)

At launch the owner holds every accountable role. The table exists so work can be delegated without renaming responsibilities.

| Area | Accountable | Responsible (default) | Consulted |
|---|---|---|---|
| Product scope & pricing | Owner | Owner | Design lead |
| Database schema | Eng lead | Backend | Owner |
| Security & privacy | Owner | Backend + external pentester | Legal counsel |
| Moderation policy | Owner (T&S) | Moderator(s) | External advisor |
| Release approval | Owner | Release manager | Eng lead |
| Store submissions | Owner | Mobile | — |
| Incident command | Owner | On-call engineer | — |
| Financial reconciliation | Owner | Finance/ops | Accountant |

External gates that cannot be waived by engineering:

- Independent penetration test + remediation sign-off before public launch (S4).
- Moderation staffing/SLA in place before Dating opens beyond closed testing (S4/S5).
- Privacy policy and terms published before any store submission.

---

## 9. Risk register (top 10)

| # | Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| R1 | CSAM/illegal content uploaded | Medium | Severe | Hash match, quarantine, human queue, escalation runbook, reporting |
| R2 | Points ledger tampering/duplication | Medium | High | Server-authoritative ledger, idempotency, DB constraints, reconciliation |
| R3 | Minor accesses Dating | Medium | Severe | 18+ gate, report category, rapid suspension, Phase-2 liveness |
| R4 | Account sharing / ban evasion | High | Medium | Device binding, migration limits, attestation |
| R5 | Township inference/re-identification | Low | High | No coordinates, k-anonymity checks on aggregates, no precise geo in analytics |
| R6 | Single VPS failure | Medium | High | Backups, restore drills, documented rebuild, upgrade trigger |
| R7 | Store rejection (data safety/privacy) | Medium | Medium | Pre-submission checklist, privacy policy, accurate forms |
| R8 | Myanmar font/rendering bugs | Medium | Medium | CI goldens on Linux, native review, no local regeneration |
| R9 | Payment disputes (manual top-ups) | Medium | Medium | Receipts, voucher audit, reconciliation, dual control |
| R10 | Key/secret leakage | Low | Severe | Secret scanning, least privilege, rotation runbook |

---

## 10. Definition of done (applies to every item in every part)

An item is complete only when all of the following exist:

1. **Code/config** merged to `main` with a linked PR.
2. **Tests** at the appropriate level (unit/integration/contract/e2e) and green in CI.
3. **Evidence record** in `evidence/<item-id>.md` containing: commit SHA, CI run URL/ID, commands run, raw output (secrets masked), screenshots where UI, and timestamp.
4. **Rollback note** (one paragraph) for anything touching schema, infra, money, or auth.
5. **Docs updated** in this set if behavior or contract changed.

A local green run is not evidence. A chat statement is not evidence. A screenshot without a commit SHA is not evidence.

---

## 11. Product invariants that the code must encode

These come from the prototype and are contractual. Each maps to a test in Part 13.

| ID | Invariant | Enforcement |
|---|---|---|
| INV-01 | Free tier composer exposes exactly Feeling, Photo, Nearby | Client tier state + API `kind` allowlist for tier |
| INV-02 | Business tier always exposes the Business composer tab | Explicit tier state (not CSS-class toggling) |
| INV-03 | Free tier has no points UI anywhere | Feature flag derived from server `tier` |
| INV-04 | Business posts appear only in Nearby, never For You | Query-level filter + DB guard |
| INV-05 | Business post cost = `round(reach_km × 10)` | Server pricing function; client previews |
| INV-06 | Insufficient balance disables posting and shows Contact Nexus | Server rejects with `POINTS_INSUFFICIENT` |
| INV-07 | Verification 10,000 MMK; boost 50 points | Server-configured entitlements, not UI flags |
| INV-08 | Personal profile and content location stored/displayed at township level only (`[O]-02`); Nearby Discovery is separate (`[O]-08`) | Column type + API validation; no raw GPS in DB (README §6 C-05) |
| INV-09 | Growth features free for both tiers | No tier check on group/referral/event mutations |
| INV-10 | One phone ↔ one account; migration limited | Device binding service + constraints |
| INV-11 | Dating: 3 openers, 7-day dormancy, remote-configurable | `ops.remote_config` + service logic |
| INV-12 | 18+ required for Dating | Server-side age attestation record + gate |

---

## 12. Glossary

| Term | Meaning |
|---|---|
| **BFF** | Backend-for-frontend: the public GraphQL service the Flutter app talks to |
| **Tier 1** | Free user; no business surfaces |
| **Tier 2** | Business owner; business composer, points wallet, business page |
| **Township** | Myanmar administrative locality string, e.g. `"Kamayut, Yangon"`; the only location precision stored |
| **Reach** | Business-configured post radius in km (0.4/0.8/1.5 tiers), used to price a business post |
| **Points** | Prepaid unit for business posts/boosts; integer ledger balance |
| **Verification** | One-time 10,000 MMK business page review |
| **Boost** | 50-point promotion of a business post in Nearby |
| **Super Dashboard** | Single-owner console combining platform admin and the owner's own business tools |
| **Stage gate** | Evidence-backed approval point G0–G8 mapped to Roadmap v3 S0–S8 |
| **Expand/contract** | Migration pattern: add new shape, dual-write/backfill, switch reads, drop old shape |
| **Outbox** | Table of domain events written in the same transaction, published asynchronously |
| **RLS** | Postgres Row-Level Security |
| **Idempotency key** | Client-generated UUID ensuring a mutating request applies at most once |

---

## 13. Change control for this document set

- Any change to a ratified decision (D-xxx) requires a new ADR appended to Part 01 and a version bump here.
- Schema changes are recorded in Part 03's migration log and in `identity.schema_version`.
- The guide is versioned with the product; tag it alongside releases (`docs-v1.0`, `docs-v1.1`).
- If implementation diverges, fix the guide in the same PR that diverges — never leave a known-false statement.

---

**Next:** [01-PRODUCT-ARCHITECTURE.md](01-PRODUCT-ARCHITECTURE.md)
