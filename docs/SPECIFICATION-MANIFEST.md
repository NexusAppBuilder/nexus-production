# APPROVED SPECIFICATION MANIFEST — NEXUS

**Prepared:** 2026-12-09. **Source tree:** R2 `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` (HEAD `691f456`; 14 tracked docs modified-but-uncommitted — AGENTS.md, README.md and 12 guide parts — hashes below are of the **worktree**, which is the latest owner text).
**Versioning note:** these documents carry **no explicit version field**. "Rev" below is the file's last-modified date, which is the only version marker available. Do not invent semver.
**Integrity:** full SHA-256 values are in `SHA256SUMS.txt`; the prefix shown here identifies the file quickly. Re-hash before any later handoff — edited files will no longer match.

## 1. Requested category → document mapping

| Requested category | Canonical document(s) |
|---|---|
| Product Requirements | `01-PRODUCT-ARCHITECTURE.md`, "Nexus Production Upgrade Plan — Premium Android.md" |
| Business Rules | `00-INDEX.md` §4/§11 (decisions + invariants), `11-MONETIZATION-LEDGER.md` |
| Feature Specifications | `04-BACKEND.md`, `05-API-CONTRACT.md`, `06-FLUTTER-APP.md` |
| Approved Prototype | `nexus-social-shell-v16.html` |
| UI/UX Specifications | `06-FLUTTER-APP.md`, prototype v16 (22 screens) |
| Architecture Specifications | `01-PRODUCT-ARCHITECTURE.md`, `09-INFRASTRUCTURE-CICD.md` |
| Security and Privacy Specifications | `08-SECURITY-PRIVACY.md`, `AGENTS.md §9` |
| Database Specifications | `03-DATABASE.md` (DDL 012–019) |
| API Specifications | `05-API-CONTRACT.md` |
| Development Instructions | `AGENTS.md`, `02-DEVELOPMENT.md` |
| Production Engineering Guide | `docs/production-guide/00…16` (Parts 00–16) |

## 2. Manifest

Prefixes are the first 12 hex chars of SHA-256; full values in `SHA256SUMS.txt`.

| # | Document | Original repository path | Size / Lines | Rev | Approval status | SHA-256 (prefix) | Key sections |
|---|---|---|---|---|---|---|---|
| 1 | AGENTS.md | `AGENTS.md` | 33,981 B / 615 | 2026-12-06 | **Normative**, owner-controlled | `950016dfd910` | §0 precedence, §3 invariants, §6 commands, §9 security, §12 DoD, §14 priorities |
| 2 | Guide index & decision register | `docs/production-guide/00-INDEX.md` | 25,301 B / 349 | 2026-12-09 | Approved | `3d14442a6bd5` | §4 decisions 98–120, §5 env 147–176, §10 DoD 284–297, §11 invariants 298–317 |
| 3 | Product architecture | `docs/production-guide/01-PRODUCT-ARCHITECTURE.md` | / 478 | 2026-12-09 | Approved | `8d35f2a3f20a` | tiers, topology, ADRs, NFRs |
| 4 | Development | `docs/production-guide/02-DEVELOPMENT.md` | / 587 | 2026-12-09 | Approved | `4d959a6279e8` | layout, setup, migrations, commands |
| 5 | Database | `docs/production-guide/03-DATABASE.md` | / 1621 | 2026-12-09 | Approved | `144e4e814121` | DDL 012–019, roles, RLS, triggers, backup |
| 6 | Backend | `docs/production-guide/04-BACKEND.md` | / 1119 | 2026-12-09 | Approved | `bd7bc9f12f29` | auth, feeds, chat, media, ledger, outbox, jobs |
| 7 | API contract | `docs/production-guide/05-API-CONTRACT.md` | / 983 | 2026-12-09 | Approved | `d8ec2afc53c9` | GraphQL SDL, errors, cursor pagination, rate limits |
| 8 | Flutter app | `docs/production-guide/06-FLUTTER-APP.md` | / 706 | 2026-12-09 | Approved | `96fb93de4c99` | architecture, offline, tier gating, signing |
| 9 | Super dashboard | `docs/production-guide/07-SUPER-DASHBOARD.md` | / 765 | 2026-12-09 | Approved; **stack section superseded by D-022 (Flutter Web)** | `96998874bb1a` | modules, RBAC, audit |
| 10 | Security & privacy | `docs/production-guide/08-SECURITY-PRIVACY.md` | / 536 | 2026-12-09 | Approved | `18e6d2f2375b` | threat model, tokens §3.1 60–63, privacy, CSAM |
| 11 | Infrastructure & CI/CD | `docs/production-guide/09-INFRASTRUCTURE-CICD.md` | / 1152 | 2026-12-09 | Approved | `52991b5fadb0` | Nginx, systemd, CI, blue/green |
| 12 | Operations runbooks | `docs/production-guide/10-OPERATIONS-RUNBOOKS.md` | / 1231 | 2026-12-09 | Approved | `cf1d06ece35a` | SLOs, alerts, RB-xx runbooks |
| 13 | Monetization ledger | `docs/production-guide/11-MONETIZATION-LEDGER.md` | / 670 | 2026-12-09 | Approved | `31e980b664ab` | points, vouchers, boosts, reconciliation |
| 14 | Analytics & growth | `docs/production-guide/12-ANALYTICS-GROWTH.md` | / 580 | 2026-12-09 | Approved | `199ec17b5a4c` | events, KPIs, <20 suppression |
| 15 | QA & release gates | `docs/production-guide/13-QA-RELEASE-GATES.md` | / 471 | 2026-12-09 | Approved | `cdae8b83a9a1` | G0–G8, test matrix, evidence rules |
| 16 | App store launch | `docs/production-guide/14-APP-STORE-LAUNCH.md` | / 413 | 2026-12-09 | Approved | `208540b96567` | §0, §10 D-021 adapter |
| 17 | Launch & post-launch | `docs/production-guide/15-LAUNCH-POSTLAUNCH.md` | / 421 | 2026-12-09 | Approved | `7f3e7a78a77b` | T−21→T+30, go/no-go |
| 18 | Perplexity workflow guide | `docs/production-guide/16-PERPLEXITY-GUIDE.md` | 88,584 B / 1251 | 2026-12-09 | Operational (Myanmar) | `fb94fe161083` | §4–§12 workflow |
| 19 | Production upgrade plan | `Nexus Production Upgrade Plan — Premium Android.md` | 27,194 B / — | 2026-12-05 | Approved plan; "npm dashboard" superseded by D-022 | `d94756f9ec1c` | Phases 0–8, performance targets |
| 20 | Approved prototype | `nexus-social-shell-v16.html` | 315,899 B / — | 2026-12-05 | **Frozen UX reference** — never ship as code | `5e032d324b11` | 22 screen ids |
| 21 | v15 blueprint | `nexus-v15-production-blueprint.md` | 10,548 B / — | 2026-12-05 | Historical (lower precedence) | `748aeb33c185` | UX/architecture intent |
| 22 | v7 gap report | `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` | 14,703 B / — | 2026-12-03 | Partially superseded — **B3 (Firebase) void per D-004** | `157400847698` | B1, B2, B4, B5 |
| 23 | Usability test sheet | `NEXUS-v1-USABILITY-TEST.md` | 21,197 B / — | 2026-12-03 | Template, unpopulated | `8c13ae197f85` | T1–T7 capture rows |

`"—"` under lines means the file was measured by bytes only; no line count was fabricated.

## 3. Attachments included in this bundle

Copied byte-for-byte into `ATTACHMENTS/`; originals untouched.

| File | Why attached | SHA-256 (prefix) |
|---|---|---|
| `AGENTS.md` | Operating rules every session must follow | `950016dfd910` |
| `00-INDEX.md` | Decisions, invariants, env, DoD | `3d14442a6bd5` |
| `16-PERPLEXITY-GUIDE.md` | Session workflow reference | `fb94fe161083` |
| `Nexus Production Upgrade Plan — Premium Android.md` | Phase 0–8 and performance targets | `d94756f9ec1c` |
| `nexus-social-shell-v16.html` | Approved UX reference | `5e032d324b11` |

Guide Parts 01–15 are **not** copied: they are large and stable, and are referenced by path + hash above. Attach the specific part each phase names.

## 4. Preservation rules

- The manifest describes the R2 worktree; HEAD `691f456` holds older text for 13 of the listed documents (AGENTS.md and guide Parts 00–05, 07–11, 13). If a doc changes, this manifest is stale — regenerate before the next handoff.
- No draft is labelled approved here. Items 21–23 carry their true status (historical / partially superseded / template).
- No secret, credential, or personal data appears in any listed file's first-party content; do not attach `.env*` or database dumps.
