# Nexus — Project Building (Process-Ordered Guide Set)

**Repository of record:** `https://github.com/NexusAppBuilder/nexus-production.git`
**Local working copy:** `C:\Users\KoMaw\Documents\nexus-production`
**Placed:** 2026-12-15 · **Source:** full copy of the Nexus Production Grade Guide set (Parts 00–16) plus the companion documents it references. The copied guide files are unchanged; only their folders are organized by build process.

Three root-level items are the **main process anchors** of this repository:

| Anchor | Role |
|---|---|
| `README.md` (this file) | Single entry point: precedence, process order, gates, evidence paths, conflicts |
| `evidence/` | Single evidence home: gate evidence `G0.md` … `G8.md` (Part 13 §10.1) and item evidence `<item-id>.md` (`AGENTS.md` §12) |
| `references/` | Supporting documents named by the guide (prototype, blueprint, gap report, usability test, upgrade plan, logo) |

The guide set itself lives in `project-building/` in **process folders**:

- **Folder number = build step** (the order work is done).
- **File prefix = guide part number** (the original `NN-` name is kept, so `03-DATABASE.md` stays `03-DATABASE.md` inside `01-database/`).
- Where a guide part says `docs/production-guide/...` (for example the evidence path in Part 13), read the evidence path as the root `evidence/` folder in this repository; other `docs/production-guide/` references mean this guide set (`README.md` + `project-building/`).

Nothing here is "done" because it is written: an item is done only when its evidence exists (Part 00 §10, Part 13 §10, `AGENTS.md` §12).

---

## 1. Precedence in this repository (read first)

The repository's history carries an Owner-ratified rules program (`rules/`, removed from the working tree on owner instruction 2026-12-15 — files remain in git history at commit `aec8c9c`; see §7). Per `rules/README.md` and `RD-026` (2026-12-15), the five-layer order is:

1. Owner written decision — `rules/OWNER-DECISIONS.md` (history only)
2. Owner source corpus — `Baseline/`
3. Approved rules program — `rules/RULES.md` + `rules/00`–`06` (`APPROVED`, history only)
4. Technical guide proposals — this guide set (Parts 00–16, `project-building/AGENTS.md`, blueprints, prototype)
5. Repository code — evidence of what exists, never authority

A lower layer must not override a higher one. Where this guide set disagrees with a higher layer, the higher layer wins and the differing item is `OPEN` until the owner decides — do not silently pick a side. The conflicts already recorded are listed in §6.

Because this guide set is layer 4 in this repository, its `AGENTS.md` is placed inside the guide set (`project-building/AGENTS.md`), not at the repository root, so it does not read as a competing root instruction file. The rules-program documents themselves are no longer in the working tree; their decisions remain recorded here and in `docs/production-guide/README.md` as the precedence history.

---

## 2. Layout

```text
nexus-production/
├── README.md                              # MAIN PROCESS ENTRY — this file
├── evidence/                              # MAIN EVIDENCE HOME
│   └── .gitkeep                           # G0.md … G8.md, <item-id>.md (create when used)
├── references/                            # MAIN REFERENCE SET
│   ├── nexus-social-shell-v16.html / .min.html
│   ├── nexus-v15-production-blueprint.md
│   ├── NEXUS-v7-PRODUCTION-SPEC-GAPS.md
│   ├── NEXUS-v1-USABILITY-TEST.md
│   ├── Nexus Production Upgrade Plan — Premium Android.md
│   └── logo.png
├── project-building/                      # GUIDE SET — process folders (build order)
│   ├── AGENTS.md                          # companion operating rules of the guide set (layer 4 here)
│   ├── 00-foundations/                    # read first
│   │   ├── 00-INDEX.md
│   │   ├── 01-PRODUCT-ARCHITECTURE.md
│   │   └── 02-DEVELOPMENT.md
│   ├── 01-database/        03-DATABASE.md
│   ├── 02-backend/         04-BACKEND.md
│   ├── 03-api-contract/    05-API-CONTRACT.md
│   ├── 04-security-privacy/ 08-SECURITY-PRIVACY.md
│   ├── 05-mobile-app/      06-FLUTTER-APP.md
│   ├── 06-super-dashboard/ 07-SUPER-DASHBOARD.md
│   ├── 07-monetization-ledger/ 11-MONETIZATION-LEDGER.md
│   ├── 08-analytics-growth/ 12-ANALYTICS-GROWTH.md
│   ├── 09-infrastructure-cicd/ 09-INFRASTRUCTURE-CICD.md
│   ├── 10-qa-release-gates/ 13-QA-RELEASE-GATES.md
│   ├── 11-app-store-launch/ 14-APP-STORE-LAUNCH.md
│   ├── 12-operations-runbooks/ 10-OPERATIONS-RUNBOOKS.md
│   ├── 13-launch-postlaunch/ 15-LAUNCH-POSTLAUNCH.md
│   └── 14-perplexity-process/ 16-PERPLEXITY-GUIDE.md
├── docs/production-guide/               # PROVENANCE RECORD ONLY (no copies kept) — see its README.md
└── Baseline/                              # layer 2 owner source corpus
```

`rules/` is **not in the working tree** (removed 2026-12-15 on owner instruction; all 11 files remain in git history at commit `aec8c9c`). See §7.

There is one `evidence/` folder only (repository root). Gate evidence and item evidence both go there — no nested duplicate.

`docs/production-guide/` is **not** the guide set. On 2026-12-15 the eight rules-cited files were restored there as provenance copies, audited against the guide set in `project-building/`, and removed again because all eight contain content that conflicts with the guide set (guest accounts, GPS/geohash, iOS scope, precedence, OTP, gate names, held domains, retention values). Only the audit record `docs/production-guide/README.md` remains; the eight files stay in git history (`04ad6fd` / `04f8012`).

---

## 3. Project Building — process order

### 3.1 Read before writing code

| Order | Read | Why |
|---|---|---|
| 0 | `rules/README.md` → `rules/RULES.md` → `rules/00`–`06` (git history only, last at commit `aec8c9c`; not in the working tree) | The approved layer-3 program; it outranks this guide set |
| 1 | `project-building/00-foundations/00-INDEX.md` | Guide rules, decision register, conventions, DoD |
| 2 | `project-building/00-foundations/01-PRODUCT-ARCHITECTURE.md` | Personas, tiers, topology, ADRs, environments |
| 3 | `project-building/00-foundations/02-DEVELOPMENT.md` | Repo layout, local setup, migrations, run/test commands |
| 4 | `project-building/AGENTS.md` | Build/test/commit behavior of the guide set (layer 4 — see §1) |

### 3.2 Build order (DB → service → contract → client → dashboard)

Paths are under `project-building/`.

| Step | Folder | Work | Guide part | Main output |
|---|---|---|---|---|
| 0 | `00-foundations/` | Read first | `00-INDEX.md`, `01-PRODUCT-ARCHITECTURE.md`, `02-DEVELOPMENT.md` | shared understanding, dev environment |
| 1 | `01-database/` | Database contract (freeze first) | `03-DATABASE.md` (commands: `02-DEVELOPMENT.md` §6) | migrations, roles, RLS, triggers |
| 2 | `02-backend/` | Domain / backend services | `04-BACKEND.md` | Go services: auth, identity, feed, chat, media, ledger, outbox |
| 3 | `03-api-contract/` | GraphQL API contract | `05-API-CONTRACT.md` | SDL in `contracts/`, generated Go/Dart artifacts |
| 4 | `04-security-privacy/` | Security & privacy (constrains all steps) | `08-SECURITY-PRIVACY.md` | threat model, token/secret/privacy rules, moderation playbooks |
| 5 | `05-mobile-app/` | Flutter mobile app (Android first) | `06-FLUTTER-APP.md` | `apps/mobile` |
| 6 | `06-super-dashboard/` | Super Dashboard — Flutter Web | `07-SUPER-DASHBOARD.md` | `apps/dashboard` (stack = Flutter Web, D-022) |
| 7 | `07-monetization-ledger/` | Monetization / points ledger | `11-MONETIZATION-LEDGER.md` | vouchers, boosts, reconciliation (see conflict C-03 in §6) |
| 8 | `08-analytics-growth/` | Analytics & growth | `12-ANALYTICS-GROWTH.md` | event taxonomy, KPIs, dashboards |
| 9 | `09-infrastructure-cicd/` | Infrastructure & CI/CD | `09-INFRASTRUCTURE-CICD.md` | Nginx, systemd, CI workflows, blue/green deploy |
| 10 | `10-qa-release-gates/` | QA & release gates (definition of done) | `13-QA-RELEASE-GATES.md` | test suites, G0–G8 evidence, sign-off |
| 11 | `11-app-store-launch/` | Store launch | `14-APP-STORE-LAUNCH.md` | Play Console / App Store procedure |
| 12 | `12-operations-runbooks/` | Operations runbooks | `10-OPERATIONS-RUNBOOKS.md` | SLOs, alerts, runbooks |
| 13 | `13-launch-postlaunch/` | Launch & post-launch | `15-LAUNCH-POSTLAUNCH.md` | T−14 → T+30 runbook, go/no-go |
| 14 | `14-perplexity-process/` | Perplexity-adapted process guide | `16-PERPLEXITY-GUIDE.md` | phase/gate process, brief and evidence templates, TBD registry |

### 3.3 Release gates G0–G8 and evidence (Part 13 §9)

| Gate | Theme | Exit evidence (summary) | Approver | Evidence file |
|---|---|---|---|---|
| G0 | Foundations | CI runs lint/vet/staticcheck/govulncheck/tests; fresh-DB migrate; dev compose boots; backup+restore drill; secret scan clean; staging exists | Eng lead | `evidence/G0.md` |
| G1 | Identity | Google+Apple verification tests; onboarding incl. ID race; refresh rotation + reuse burn; device bind + 1/30-day migration + 24h cancel; session revocation; auth rate limits; mobile onboarding on 2 devices | Eng lead + Product | `evidence/G1.md` |
| G2 | Social core | Post create (3 kinds); media pipeline with EXIF strip; For You excludes business posts; Nearby township behavior; likes/comments; block/mute; report intake + P1 quarantine; feed load SLO; IDOR + upload abuse tests | Eng lead + T&S lead | `evidence/G2.md` |
| G3 | Chat | Chat idempotency; offline queue + reconnect exactly-once; WS auth; block enforcement; push delivery; dormancy job; chat load test (1,000 sockets) | Eng lead | `evidence/G3.md` |
| G4 | Business & money | Tier gating; ledger invariants; pricing 4/8/15; double-spend test; voucher issue/redeem; boost lifecycle; verification flow; receipts; day-1 reconciliation; dashboard money screens RBAC + audit | Eng lead + Owner | `evidence/G4.md` |
| G5 | Growth | Referral attribution server-side; group create; event interest; growth events visible; no PII in analytics; k≥20 suppression verified | Product + Eng | `evidence/G5.md` |
| G6 | Dating (flag) | 18+ gate enforced; dating profile/photos; like/match canonical; 3 openers / 7 days config-driven; isolation from social reports; moderation coverage; staffing confirmed | T&S lead + Product | `evidence/G6.md` |
| G7 | Hardening | Pentest complete, critical/high fixed + retested; load at 2× peak within SLO; DR drill (RTO 2h / RPO 15m); accessibility + localization pass; dashboards/alerts live; on-call staffed; runbooks drilled | Eng lead + Owner | `evidence/G7.md` |
| G8 | Launch | Store listings approved; staged rollout plan; status page; support macros; privacy policy published; go/no-go signed; rollback rehearsed | Owner | `evidence/G8.md` |

Procedure: open `evidence/Gx.md` from the Part 13 §10.1 template, record the candidate SHA and CI run ID, attach manual evidence, and obtain the approver's signature. Any missing row = gate open. No stage advances without its evidence file (Part 00 §1, Part 13 §9.2).

### 3.4 Evidence locations

| Evidence | Path |
|---|---|
| Gate evidence (G0–G8) | `evidence/Gx.md` at repository root (Part 13 §10.1) |
| Item evidence (`<item-id>`) | `evidence/<item-id>.md` at repository root (`AGENTS.md` §12) |
| QA artifacts (load, pentest, known issues) | `docs/qa/` per Part 13 §10 / Part 13 §13 — create when first used |

### 3.5 Current state (2026-12-15)

- The local working copy contains `README.md`, `evidence/`, `references/` (main process anchors), `project-building/` (guide set, process folders), `Baseline/` (owner corpus), `docs/production-guide/README.md` (provenance audit record), `.gitattributes`, `.gitignore`. `rules/` was removed from the working tree on owner instruction (git history only).
- `backend/`, `apps/`, and `contracts/` are **not in the repository yet**, so Phase 0 baseline / gate G0 cannot run. Record it as `BLOCKED: source not in local repo`. Do not fabricate baseline output, and do not start feature code before the Phase 0 baseline exists (`project-building/AGENTS.md` §14).
- Old/draft files were removed from the working tree on owner instruction; they remain in git history — see §7.

---

## 4. Guide contents (`project-building/`)

| Part | Folder | File | Contents |
|---|---|---|---|
| 00 | `00-foundations/` | `00-INDEX.md` | Master index: rules, decision register, conventions, DoD, glossary |
| 01 | `00-foundations/` | `01-PRODUCT-ARCHITECTURE.md` | Product, tiers, C4 views, topology, ADRs, environments |
| 02 | `00-foundations/` | `02-DEVELOPMENT.md` | Repo layout, Windows setup, Docker dev stack, migrations, commands |
| 03 | `01-database/` | `03-DATABASE.md` | DDL: identity, social, dating, market, ledger, ops; roles, RLS, triggers, backups |
| 04 | `02-backend/` | `04-BACKEND.md` | Go services: auth, sessions, feeds, chat, media, ledger, outbox, workers |
| 05 | `03-api-contract/` | `05-API-CONTRACT.md` | GraphQL SDL, pagination, errors, subscriptions, REST auth/media |
| 06 | `05-mobile-app/` | `06-FLUTTER-APP.md` | Flutter architecture, flavors, storage, offline, push, tier gating, l10n |
| 07 | `06-super-dashboard/` | `07-SUPER-DASHBOARD.md` | Super Dashboard modules, RBAC, audit, deployment (stack = Flutter Web) |
| 08 | `04-security-privacy/` | `08-SECURITY-PRIVACY.md` | Threat model, authZ, secrets, encryption, privacy, CSAM, incidents |
| 09 | `09-infrastructure-cicd/` | `09-INFRASTRUCTURE-CICD.md` | VPS, systemd, Nginx, Postgres/Redis ops, R2, CI/CD, blue/green |
| 10 | `12-operations-runbooks/` | `10-OPERATIONS-RUNBOOKS.md` | SLOs, alert catalog, on-call, runbooks |
| 11 | `07-monetization-ledger/` | `11-MONETIZATION-LEDGER.md` | Points economy, top-up, verification, boosts, reconciliation |
| 12 | `08-analytics-growth/` | `12-ANALYTICS-GROWTH.md` | Event taxonomy, KPI definitions, funnels, dashboards |
| 13 | `10-qa-release-gates/` | `13-QA-RELEASE-GATES.md` | Test pyramid, gate definitions G0–G8, evidence templates |
| 14 | `11-app-store-launch/` | `14-APP-STORE-LAUNCH.md` | Play Console end-to-end, App Store path, signing |
| 15 | `13-launch-postlaunch/` | `15-LAUNCH-POSTLAUNCH.md` | Launch runbook T−14 → T+30, go/no-go, support, cost model |
| 16 | `14-perplexity-process/` | `16-PERPLEXITY-GUIDE.md` | Adapted Perplexity process guide: Phase 0–8, gates, evidence, templates, TBD registry |

---

## 5. Reference documents (`references/`)

| File | Use |
|---|---|
| `nexus-social-shell-v16.html` / `.min.html` | Interactive UX reference (tier behavior). Never ship it, embed it, or port its `localStorage`/DOM logic as production code |
| `nexus-v15-production-blueprint.md` | Tier / points / location behavior handoff |
| `NEXUS-v7-PRODUCTION-SPEC-GAPS.md` | B1–B5 decision paper (partially superseded — D-004) |
| `NEXUS-v1-USABILITY-TEST.md` | 5-user test kit and freeze gates |
| `Nexus Production Upgrade Plan — Premium Android.md` | Phases 0–8, performance targets (dashboard instructions superseded — D-022) |
| `logo.png` | Brand mark |

---

## 6. Recorded conflicts — do not silently resolve

The guide set was authored before the repository's Owner-ratified rules program (`rules/`, 2026-12-15; files now in git history only, see §7). The following differences are recorded here; each needs an owner decision before either side is relied on.

| ID | Conflict | Position recorded today (C-01–C-05: 2026-12-15; C-06: 2026-12-16) |
|---|---|---|
| C-01 | **Precedence** — `AGENTS.md` §0 places itself above the guide (layer 2), while `rules/README.md` and `RD-026` place this guide set (including `AGENTS.md`) at layer 4. | `RD-026` governs in this repository. That is why `AGENTS.md` lives in `project-building/` and not at the repository root. |
| C-02 | **Gate names** — Part 13 and `AGENTS.md` use G0–G8 (Foundations → Launch); `RD-037` ratifies six gate names (Design → Build → Security → Performance → Release → Staged rollout). The execution-roadmap file that also used Stage 1–6 / G1–G6 was removed from the working tree on 2026-12-15 and remains in git history. | `RD-037` names are `APPROVED`. Never mix the G0–G8, RD-037, and roadmap G1–G6 IDs in one record. |
| C-03 | **Scope** — `RD-027` holds ledger, points, vouchers, boosts, business posts, and marketplace out of v1, while Part 11 and parts of 03/04/07 describe them. | `RD-027` governs: do not build held domains. |
| C-04 | **Platform** — `AGENTS.md` §0 says iOS is out of scope until reopened; `[O]-03` and `RD-040` put Android + iOS in scope with Android GA first. | Owner decisions govern (layer 1): Android GA first, then iOS. |
| C-05 | **Location** — `AGENTS.md` §9 / INV-08: no GPS, no coordinates. `[O]-08` (with `RD-029`, `RD-031`): Nearby Discovery is retained with geohash-7 + jitter; raw GPS is memory-only and never reaches the DB; the personal profile stays township-only. | Personal profile remains township-only (`[O]-02`); Nearby Discovery is a separate module governed by `[O]-08`. |
| C-06 | **Guest identity model** — corpus `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:33–45, 72, 96, 118–124` defines guest accounts (`accounts`, `auth_identities`, `device_bindings`, `sessions`, `device_cooldowns`) and `POST /auth/guest`, and its test matrix expects guest behavior (`T-1`, `T-5`, `T-10`, `T-12`, `T-14`). Guide set: `project-building/AGENTS.md:44` says "Google/Apple sign-in only (no guest)"; `project-building/03-api-contract/05-API-CONTRACT.md` §4.1–4.6 has no `/auth/guest`; `project-building/02-backend/04-BACKEND.md` §5 onboarding is OAuth → `status='pending'` → `active`; `project-building/01-database/03-DATABASE.md` §5 `users.status` CHECK has no `guest` and there is no `device_cooldowns` table. Related downstream differences (table names; test matrix vs guide-local tests) are recorded in `docs/Phase_2_—_Identity_Coding_Agent_Prompt_အသင့်ပြင်.md`. | `OPEN` — owner decision required (`GOV-05`/`GOV-07`). Per `RD-026` the corpus is layer 2 above the guide set at layer 4, but this is not resolved here; `RD-039` (`APPROVED`, cooldown device-only) cites corpus `:59–61` but does not decide guest. |

---

## 7. Removed from the working tree (2026-12-15, owner instruction)

| Removed | Former path |
|---|---|
| Archived baseline revisions and recovery archive | `Baseline/[H]/` |
| Archived commit plan | `docs/archive/` |
| Rules appendix / draft files | `rules/NEXUS-RULES-v1.0.md`, `rules/NEXUS-RULES-APPENDIX-MAP.md`, `rules/APPENDIX-REMEDIATION.md`, `rules/REV5-RE-DERIVATION-DRAFT.md` |
| Rules program (all 11 files) | `rules/` — `00-program-index.md` … `06-repository-protection.md`, `OWNER-DECISIONS.md`, `README.md`, `RULES.md`, `SHA256SUMS` (removed 2026-12-15; last in git commit `aec8c9c`) |
| Superseded baseline copy | `NEXUS-BASELINE-v1.0.md` |
| Superseded guide location | `docs/production-guide/` — guide parts moved to `README.md` + `project-building/` + `evidence/` + `references/`; the folder now holds only the provenance audit record (see §2 and `docs/production-guide/README.md`) |

Tracked files that were removed remain in git history. The `rules/` files (including `rules/OWNER-DECISIONS.md`, append-only, and `rules/README.md`) were removed from the working tree on owner instruction, 2026-12-15; they remain readable at commit `aec8c9c` and still cite some removed files as historical sources. The eight files cited by `rules/` were restored as provenance copies in `docs/production-guide/` on 2026-12-15, then removed after audit because their content conflicts with the guide set (0 kept, 8 removed — conflict table in `docs/production-guide/README.md`).
