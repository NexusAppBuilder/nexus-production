# SPECIFICATION INDEX — NEXUS

**Verified:** 2026-12-09. Root: `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab\` (R2).
The guide has **no explicit version fields**; "status" below comes from the owner decisions in `00-INDEX.md §4` and AGENTS' normative marker. R2 has 14 uncommitted edits — the worktree, not HEAD `691f456`, is the latest text.

| # | Document | Lines | Status | Defines | Key sections | Depends on | Conflicts |
|---|---|---|---|---|---|---|---|
| 1 | `AGENTS.md` | 615 | **Normative**, owner-controlled (2026-12-06) | Precedence, invariants, commands, security, DoD, priorities | §0, §3, §6, §9, §12, §14 | guide set | C-1, C-7, C-8, C-9 |
| 2 | `docs/production-guide/00-INDEX.md` | 349 | Approved | Decision register D-001…D-023, invariants, env matrix, DoD | §4 98–120, §5 147–176, §10 284–297, §11 298–317 | — | D-021 open |
| 3 | `01-PRODUCT-ARCHITECTURE.md` | 478 | Approved | Tiers, topology, ADRs, NFRs | whole | 00 | C-2 |
| 4 | `02-DEVELOPMENT.md` | 587 | Approved | Layout, setup, migrations | whole | 00 | C-7, C-9 |
| 5 | `03-DATABASE.md` | 1621 | Approved | Target DDL 012–019, roles, RLS, triggers, backup | whole | 01 | C-11 |
| 6 | `04-BACKEND.md` | 1119 | Approved | Auth, feeds, chat, media, ledger, outbox, jobs | auth, ledger | 01/03 | C-1, C-3 |
| 7 | `05-API-CONTRACT.md` | 983 | Approved | GraphQL SDL, errors, cursor pagination, rate limits | whole | 01/04 | C-1 |
| 8 | `06-FLUTTER-APP.md` | 706 | Approved | App architecture, offline, tier gating, signing | whole | 05 | C-4, C-13 |
| 9 | `07-SUPER-DASHBOARD.md` | 765 | Approved; **stack superseded by D-022** | Modules, RBAC, audit | whole | 05 | C-10 |
| 10 | `08-SECURITY-PRIVACY.md` | 536 | Approved | Threat model, tokens, privacy, CSAM | §3.1 60–63, §3.3 79, §3.4 86 | 04 | C-3, C-5 |
| 11 | `09-INFRASTRUCTURE-CICD.md` | 1152 | Approved | Nginx, systemd, CI, blue/green | whole | 01 | C-14 |
| 12 | `10-OPERATIONS-RUNBOOKS.md` | 1231 | Approved | SLOs, alerts, RB-xx runbooks | whole | 09 | — |
| 13 | `11-MONETIZATION-LEDGER.md` | 670 | Approved | Points, vouchers, boosts, reconciliation | whole | 03/04 | C-6 |
| 14 | `12-ANALYTICS-GROWTH.md` | 580 | Approved | Events, KPIs, suppression <20 | whole | 08 | — |
| 15 | `13-QA-RELEASE-GATES.md` | 471 | Approved | G0–G8, test matrix, evidence rules | whole | all | no evidence for current SHA |
| 16 | `14-APP-STORE-LAUNCH.md` | 413 | Approved | Play/App Store procedure, D-021 adapter | §0, §10 | 11 | C-6 |
| 17 | `15-LAUNCH-POSTLAUNCH.md` | 421 | Approved | T−21→T+30, go/no-go | whole | 13/14 | — |
| 18 | `16-PERPLEXITY-GUIDE.md` | 1251 | Operational (Myanmar) | Perplexity workflow, Phase 0–8 prompts | §4–§12 | 02 | Written assuming source absent from R2 (still true for R2) |
| 19 | `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` | — | Partially superseded | B1–B5 decision paper | B1, B2, B4, B5; **B3 void** | 00 | B3 void (D-004) |
| 20 | `Nexus Production Upgrade Plan — Premium Android.md` | — | Approved plan | Phases 0–8, performance targets | whole | 13 | "npm dashboard" superseded (D-022) |
| 21 | `nexus-social-shell-v16.html` | — | **Frozen UX reference** | Screens, copy, states | 22 screen ids | — | never ship as code |
| 22 | `nexus-v15-production-blueprint.md` | — | Historical | UX/architecture intent | — | — | lower precedence |
| 23 | `NEXUS-v1-USABILITY-TEST.md` | — | Test sheet, empty | T1–T7 capture rows | — | 21 | — |

R1 as-built records (evidence, not specs): `docs/ARCHITECTURE.md` (REST monolith, schema isolation, whisper TTL), `READINESS.md` (2026-11-07 gate claims), `MASTER_PLAN_STATUS.md` (2026-11-08 phases), `STORE_COMPLIANCE.md`, `PAYMENT_CERT.md`, `DSR_DESIGN.md`, `PENTEST_SCOPE.md`, `PHASE_D_RECON.md`.

## Decision register digest (`00-INDEX.md` lines 98–120)

Ratified: D-001 Go/Postgres; D-002 schemas + PostGIS; D-003 GraphQL BFF as the only public API; D-004 Firebase void; D-005 dating isolation/18+; D-006 township-level only, no lat/lng; D-007 double-entry points; D-008 pricing `round(reach_km×10)`; D-009 10,000 MMK verification / 50-pt boost; D-010 one phone/account, 1 migration/30d + 24h cancel; D-011 3 openers/7-day dormancy; D-012 18+ self-declaration at launch; D-013 Myanmar-first ARB; D-015 single-owner dashboard with RBAC scaffolding; D-020 English docs/Myanmar UI; D-022 Flutter Web dashboard; D-023 GCP KMS + Play Integrity.
Proposed: D-014 manual settlement at launch; D-016 single-VPS blue/green; D-017 R2 object storage; D-018 media moderation pipeline; D-019 15-min access + rotating refresh.
Open: **D-021** store payments (blocks G8).

## Recorded conflicts (state, do not silently resolve)

| ID | Conflict | Sources | Type |
|---|---|---|---|
| C-1 | REST-only API vs GraphQL BFF | R1 `README.md` + `server.go:102–173` (78 REST routes) vs D-003 / Part 05 | **Owner decision** |
| C-2 | Single `cmd/api` vs bff/social/dating/worker | `backend/cmd` vs Part 01/04 | Owner decision (follows C-1) |
| C-3 | 24 h access / 30 d non-rotating refresh | `internal/auth/jwt.go:16–18`, `auth.go:354` vs D-019 / Part 08 §3.1 | Fix forward |
| C-4 | No ARB localization | `mobile/lib` (no `.arb`) vs D-013 | Fix forward |
| C-5 | Plaintext email + unique `lower(email)` | `migrations/016:4–7` vs S-02 | **Security fix** |
| C-6 | Stripe + coins purchase UI in-app | `payments.go`, `subscriptions.go`, `paywall.dart` vs D-014 + open D-021 | **Owner decision** |
| C-7 | `cmd/migrate` has no `version/up/down` | `cmd/migrate/main.go` (env only) vs AGENTS §6.3 | Doc drift |
| C-8 | Unprefixed env names | `.env.example` (`DATABASE_URL`, `JWT_SECRET`, `DEVICE_AUTH_SECRET`) vs AGENTS §9 `NEXUS_` | Doc drift |
| C-9 | Go 1.26, Flutter ≥3.5 | `backend/go.mod:3`, `mobile/pubspec.yaml:22` vs §5.1 (Go 1.27.x, Flutter 3.47) | Environment drift |
| C-10 | Dashboard absent | R1 tree + public `.gitkeep` vs D-022 | Gap |
| C-11 | No `ops` schema | `migrations/` vs D-002 / Part 03 | Gap |
| C-12 | Duplicate `ci.yml` at root | root `ci.yml` + `.github/workflows/ci.yml` | Cleanup |
| C-13 | No secure storage / offline / FCM | `mobile/pubspec.yaml` vs Part 06 | Gap |
| C-14 | Caddy instead of Nginx | `deploy/Caddyfile`, `docker-compose.prod.yml` vs Part 09 | Gap or amendment |
| C-15 | Geo coordinates stored | `migrations/002_dating.sql` (`geography(Point,4326)`) vs INV-08 / S-02 | **Security/privacy fix** |

Owner resolution is required only for C-1/C-2 (API contract), C-6/D-021 (payments), and whether to amend the guide for C-14. C-5 and C-15 are security/privacy fixes (NX-12) that need owner scheduling, not redesign. The rest are implementation debt tracked in `MASTER-ENGINEERING-BACKLOG.md`.
