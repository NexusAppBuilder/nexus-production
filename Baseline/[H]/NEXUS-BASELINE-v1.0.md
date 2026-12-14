# NEXUS-BASELINE-v1.0 — Baseline of Record

**Program:** NEXUS — Production Upgrade Master Plan / Global Premium Production Strategy
**Baseline ID:** `NEXUS-BASELINE-v1.0` · **Revision:** **Rev D (R2 numbered corpus reconciled; 17 files)** · supersedes Rev A, B, C and C.1 (§20.4, §21)
**Status:** `FROZEN` for ratified design decisions · `AS-BUILT` for R1 reality · `OPEN` where a conflict or owner decision remains
**Effective:** 2026-12-14 · **Corpus verified:** design corpus 2026-12 (owner-approved) · engineering corpus 2026-12-09 at R1 `8553997`, R2 `691f456`, R3 `c7d79fa`
**Priority:** Performance First · **Platforms:** **Android first, iOS second — both in scope** (`C-B01` resolved) · **Quality:** Global Grade / Premium Production · **Release:** Staged Production
**Primary objective:** Build a fast, smooth, reliable, secure and commercially scalable Nexus platform **without sacrificing the existing product design and functionality.**

> **Rev C in one line:** the owner has now ratified a design corpus (identity v1.2, consolidated build guide v1.0/v2.0, location/nearby, abuse+offline, master engineering instructions, post-layout decision) and the **Android + iOS** platform decision — so the identity model is no longer `PROPOSED`, the platform question is closed, and performance targets exist with provenance. What remains genuinely unresolved is **backend language (Go vs NestJS)** and **dashboard stack (Flutter Web vs React)** — recorded as `C-B02` / `C-B03`, not silently chosen.

---

## 0. Document control (the format itself)

### 0.1 Mandatory section order

| # | Section | Purpose | Frozen? |
|---|---|---|---|
| 0 | Document control | Format, ID scheme, status labels | No (stable) |
| 1 | Baseline declaration | Authority order, two corpora, scope | Yes |
| 2 | Corpus state | Repos, SHAs, counts, design-corpus status | Yes (dated) |
| 3 | Governance | Agent rules, severity, read order, stop conditions | Yes — A |
| 4 | Decision register | D-01…D-16 (new) + D-001…D-023 (legacy) with mapping | Yes |
| 5 | Invariants | Product / system / identity / location / offline | Yes — A |
| 6–9 | Domain baselines | Identity, device+secrets, session+binding, premium | Yes |
| 10 | Data model | Identity+entitlement tables, domain tables, as-built migrations | Yes |
| 11 | API & contract | REST today, GraphQL target, sync endpoints, limits | Yes |
| 12 | Delivery system | Three planning systems reconciled, toolchain, CI/CD, DoD | Yes |
| 13 | Quality gates | G0–G8, test pyramid, security testing, evidence | Yes |
| 14 | Performance | Sourced targets, conditions, monitoring thresholds | Yes (targets) |
| 15 | Security & privacy | Identity, location privacy, purge, evidence, store compliance | Yes — A |
| 16 | Release & platform | Android→iOS, staged rollout, store checklists, rollback | Yes |
| 17 | Out of scope | Won't-have list, excluded documents | Yes |
| 18 | Change control | Amendment classes | Yes |
| 19 | Traceability, gaps, blockers | BL → requirement → gate → evidence | Yes |
| 20 | Ratification | Sign-off, revision log, Rev A/B corrections | Yes |

### 0.2 ID scheme

```
BL-<AREA>-<NNN>
```
`GOV` governance · `COR` corpus · `INV` invariants · `IDN` identity · `DEV` device/secrets · `BND` session/binding · `PRM` premium · `OFF` offline/sync · `LOC` location/nearby · `DB` data · `API` contract · `BLD` delivery · `QA` gates · `PERF` performance · `SEC` security/privacy · `REL` release · `OOS` out-of-scope · `GAP` open item.
`NNN` in blocks of 10, never reused; withdrawn items stay as `REMOVED`.

### 0.3 Status labels

| Label | Meaning | If violated |
|---|---|---|
| **MUST / MUST NOT** | Absolute | Blocking |
| **SHOULD** | Default; deviation needs a written reason | Logged |
| `RATIFIED` | Owner-approved (D-xx, INV, S, A1–A3) | Blocking (class A) |
| `AS-BUILT` | Observed in R1 at the named SHA | Recorded, not blessed |
| `TARGET` | Approved design, not built | Tracked by task |
| `OPEN` | Owner decision missing | Blocks dependent gate |
| `PROPOSED` | Not ratified | Cannot close a gate |
| `BLOCKED` | Prerequisite missing | Stop |

---

## 1. Baseline declaration

### 1.1 Two corpora, one precedence chain

| Rank | Corpus | Contents | Standing |
|---|---|---|---|
| **C1** | **Design corpus (2026-12, owner-approved)** | Identity Design Guide v1.2 · Consolidated Build Guide v1.0/v2.0 · Location/Nearby · Abuse+Offline-First · Master Engineering Instructions · Post-layout decision · Identity Technical Summary (v1.2+v1.3) | Governs product behaviour, identity, offline, location, premium, purge |
| **C2** | **Production guide (R2, 2026-12-09, approved)** | `AGENTS.md`, `00-INDEX.md` (D-001…D-023), Parts 01–16, Upgrade Plan, prototype v16 | Governs engineering gates, evidence, DoD, NX backlog, as-built remediation |
| **C3** | **Source of truth for what exists** | R1 code at `8553997` + worktree | Evidence only — never a spec |

| ID | Requirement |
|---|---|
| `BL-GOV-001` | C1 **supersedes** Identity Guide v1.0–v1.3 and Build Guide v1.0 for product behaviour (stated in C1 headers). Its identity section replaces the phone-anchored model in C2's D-010. |
| `BL-GOV-002` | C2 still governs **gates, evidence, DoD and repository remediation** — C1 does not define a release process. |
| `BL-GOV-003` | Where C1 and C2 **conflict on technology or platform** (`C-B02`, `C-B03`), neither wins by default: the conflict is recorded and the owner decides. No agent may scaffold either option meanwhile. |
| `BL-GOV-004` | C3 never outranks C1 or C2. Code that contradicts a spec is a defect (`V`), not an amendment. |
| `BL-GOV-005` | Every claim about current state MUST cite R1 SHA + file/symbol, or be labelled `AS-BUILT` from the 2026-12-09 corpus. |
| `BL-GOV-006` | No secret, token, DSN, device id or PII may be printed, logged, committed or attached — including in evidence files. |
| `BL-GOV-007` | If the source is unreadable at a stable SHA, answer exactly: `BLOCKED: source not accessible at a stable SHA`. |

### 1.2 Scope

In scope: identity & device binding, sessions/tokens, premium entitlement, offline-first sync, location/nearby privacy, data purge/evidence/abuse logging, post media layout, performance targets, gates/evidence, release staging, platform scope, and the as-built remediation backlog.

Not in scope: full DDL text (Part 03), full SDL (Part 05), UI spec Part 06, infra Part 09, SLO/runbook text Part 10, ledger mechanics Part 11, analytics Part 12, store submission text Part 14, launch calendar Part 15 — referenced, not supplied.

### 1.3 Sources read for Rev C (26 documents)

| Group | Files | Used for |
|---|---|---|
| Design corpus (8) | Identity Design Guide v1.2 · Consolidated Build Guide · Identity Technical Summary (v1.2+v1.3) · Location/Nearby · Abuse+Offline · Master Engineering Instructions · Post-layout decision · (this baseline) | §§4–16 |
| Engineering corpus (18) | PROJECT-CONTEXT · SPECIFICATION-INDEX/MANIFEST · REPOSITORY-INVENTORY · FILE-INDEX · SYMBOL-INDEX · REQUIREMENT-IMPLEMENTATION-MATRIX · TECHNICAL-DEPENDENCY-MAP · MASTER-ENGINEERING-BACKLOG · TEST-EVIDENCE-INDEX · PERPLEXITY-CONTEXT-PACK · PERPLEXITY-PHASE-PROMPTS · STARTUP-PROMPT · HANDOFF-README · SESSION-STATE · SHA256SUMS · prototype v16 · README | §§2, 12, 13, 19 |

| ID | Requirement |
|---|---|
| `BL-GOV-010` | A document that carries no SHA-256 in the R2 manifest is cited as **C1 design authority**, not as an R2 approved spec — the two approval tracks must not be conflated. |
| `BL-GOV-011` | The R2 guide's 23-spec manifest remains the integrity anchor for C2; C1 documents are integrity-anchored by the handoff bundle only. |

---

## 2. Corpus state

### 2.1 Repositories (unchanged since 2026-12-09)

| Ref | Root | HEAD | Working tree |
|---|---|---|---|
| R1 source | `C:\Users\KoMaw\Documents\nexus` | `85539970ce84…32a148` | 182 staged deletions, 135 modified, 25 untracked |
| R2 specs | `…\Qoder\2026-12-02\d930abab` | `691f456927cf…a878f455` | 14 guide files modified-uncommitted |
| R3 reports | `R2/NEXUS-AGENT-EXECUTION/` | `c7d79fa8b92d…9b4a47` | dirty |
| Public mirror | `cmasoftwarecom-cell/Nexus` | `c7d79fa` | 40 files, **no source** |

### 2.2 Verified counts (R1 worktree, 2026-12-09)

448 working files · 88 Go files · 41 Go test files (188 `Test*`) · 78 REST routes · 17 migrations (`001`–`017`) · 17 Dart lib files · 5 Dart tests (33 declarations) · schemas `social/dating/market/ledger/identity`, **no `ops`** · **0 CI runs** for this tree.

### 2.3 Design-corpus status (C1)

| Document | Self-declared status | Effect on baseline |
|---|---|---|
| Identity Design Guide **v1.2** | "Approved Decisions အပေါ် အခြေခံသော **Final Revision**"; replaces Build Guide §10 identity + Preparing Guide §7.2; **removes Phone OTP + SMS** | Identity model → `RATIFIED` (§6) |
| Consolidated Build Guide **v1.0 / v2.0** | "Approved Decisions အပေါ် အခြေခံသော Consolidated Revision"; replaces Build Guide v1.0 and Identity Guide v1.0–v1.3 | D-01…D-16 register (§4.1), data model, purge, offline, sprints |
| Master Engineering Instructions | "Platform: Android First"; "Architecture: Flutter + Go + PostgreSQL + Redis + React Dashboard" | Agent rules (§3), performance targets (§14), PR rules (§12) |
| Location / Nearby | design/system level, 7 open questions (§8) | §10.4 shapes, §15 location privacy, `BL-GAP` items |
| Abuse + Offline-First | decision-aligned design | §5 offline invariants, §15 abuse logging |
| Post-layout decision | "ဤစီမံချက်အတွက် အကောင်းဆုံး" — approved for the plan | §5.3 media layout |
| Identity Technical Summary (v1.2+v1.3) | Consolidated specification | QR transfer + premium detail (§6.6, §9) |

### 2.4 Conflict summary introduced by C1

| ID | Conflict | Sides | Status |
|---|---|---|---|
| `C-B01` | Platform scope | Master Plan header "Android + iOS" vs old project context "iOS out of scope" | **RESOLVED** — Android first, iOS second, both in scope (§16.1) |
| `C-B02` | Backend language | **RESOLVED — Go.** `D-001` ratified (Go + PostgreSQL, not Firebase/Firestore); `D-004` voids the v7 B3 recommendation; Part 04 is Go end to end; R1 code is Go. The NestJS reading in C1 §3.2 is **superseded**. | **CLOSED 2026-12-14** (§21.1) |
| `C-B03` | Dashboard stack | **RESOLVED — Flutter Web** in `apps/dashboard`, static `build/web` behind Nginx, no SSR. React/Vite/TypeScript and `npm`/Playwright are **superseded** by `D-022` (owner directive 2026-12-05). | **CLOSED 2026-12-14** (§21.1) |
| `C-B04` | Planning systems | NX-01…NX-16 (remediation) vs Phase 0–8 (engineering program) vs Sprint 0–8 (greenfield) | **OPEN** — reconciliation in §12.1 |
| `C-B05` | Legacy phone accounts | C2 D-010 (phone ↔ account) superseded by C1 D-01/D-02 (no phone) | **RESOLVED IN DESIGN** — OTP/SMS-free bridge, **Appendix E**; execution needs an account census (0 vs N) |

---

## 3. Governance rules for every session

### 3.1 Non-negotiable agent rules (Master Engineering Instructions §1.3 — adopted verbatim in substance)

| ID | Rule |
|---|---|
| `BL-GOV-020` | Inspect before modifying; preserve working functionality; follow repository conventions. |
| `BL-GOV-021` | Do not replace architecture without evidence and approval; do not rewrite whole modules. |
| `BL-GOV-022` | Never invent API contracts, database schemas or configuration. |
| `BL-GOV-023` | Never silently delete functionality; never bypass failing tests; never weaken security for convenience. |
| `BL-GOV-024` | Never expose credentials, tokens or private data; never commit secrets. |
| `BL-GOV-025` | Never deploy to production or merge a PR without explicit authorization; never force-push or rewrite shared history. |
| `BL-GOV-026` | Never report unexecuted tests as passed; a test that could not run is **not** a passed test. |

### 3.2 Severity and stop conditions

| Severity | Definition | Handling |
|---|---|---|
| P0 | Auth bypass, data leakage, unauthorised financial op, data corruption, prod-blocking crash | Fix before any feature work |
| P1 | Broken core flow, wrong persistence, unreliable messaging, major perf, broken migration/recovery | Next in queue |
| P2 | UX defect, missing validation, optimisation, incomplete secondary feature | Backlog |
| P3 | Cosmetic, refactor, docs | Backlog |

| ID | Requirement |
|---|---|
| `BL-GOV-030` | Stop and report — do not improvise — when: source unreadable; a secret would enter history; history rewrite needed; a migration edit on a shared DB is implied; production access is implied; or an owner decision (`C-B02`, `C-B03`, `C-B05`, O-1…O-11) is missing. |
| `BL-GOV-031` | Record conflicts (`C-*`) instead of resolving them in code. |
| `BL-GOV-032` | Update `SESSION-STATE.md` at the end of every session: phase, task, files inspected/changed, tests run, results, known failures, next action. |

---

## 4. Decision register

### 4.1 Design corpus register — D-01…D-16 (Consolidated Build Guide §0)

| ID | Decision | Status | Baseline effect |
|---|---|---|---|
| D-01 | Phone = entry point (device hash); Google/Apple = owner proof (provider sub) | **RATIFIED** | §6.1 — replaces phone-anchored identity of C2 D-010 |
| D-02 | Phone OTP and SMS removed entirely | **RATIFIED** | `/auth/otp/*` → 404; `users.phone` → removed (`BL-DB-005`) |
| D-03 | Logout = delete session only; binding stays; resume allowed | **RATIFIED** | §8.3 |
| D-04 | "Sign out other devices" = revoke other sessions + `resume_allowed=false`; re-entry only via Google/Apple | **RATIFIED** | §8.3, guest cannot use it |
| D-05 | Account delete = remove bindings + identities, revoke sessions, 30-day device cooldown (blocks **new accounts only**) | **RATIFIED** | §6.5 |
| D-06 | iOS with Google must also offer Sign in with Apple | **RATIFIED** | §16.1 — App Store rule |
| D-07 | Premium entitlement on **account**, store receipt verified **server-side** | **RATIFIED** | §9; effectively closes C2 D-021 |
| D-08 | Phone change = QR transfer, 120 s token, single use | **RATIFIED** | §6.6 |
| D-09 | Purge T0 + T0+30 days; backup ≤35 days | **PROPOSED** — legal | §15.3 |
| D-10 | Drive backup client-encrypted; key never sent to server | **RATIFIED** (Drive scope pending) | §15.4 |
| D-11 | Report evidence in restricted vault, not user Drive; purge +30 days | **RATIFIED** (legal-hold rules pending) | §15.5 |
| D-12 | Cooldown scope: device only (vs device+provider vs device+IP/integrity) | **PENDING** | §6.5 |
| D-13 | Abuse logging = device hash only, no raw ID, 90 days | **RATIFIED** | §15.6 |
| D-14 | Offline-first: local DB is truth, outbox queue, per-type conflict rules | **RATIFIED** | §5.4, §7 |
| D-15 | Dating chat only after match; opener limit; dormant; forward disabled | **RATIFIED** | §5.2 |
| D-16 | No Dating bottom tab; entry via Profile > Privacy; social/dating data split | **RATIFIED** | §5.2 |

| ID | Requirement |
|---|---|
| `BL-GOV-040` | A `PENDING`/`PROPOSED` decision may not be implemented as if settled; the dependent UI/logic ships disabled with an explicit toggle until ratified. |
| `BL-GOV-041` | Only the owner moves a decision's status; agents record state. |

### 4.2 Legacy register — D-001…D-023 (C2) and its mapping

| C2 decision | New status | Mapping |
|---|---|---|
| D-001 Go + PostgreSQL | **RATIFIED** | `C-B02` closed 2026-12-14; Master Instructions + R1 agree on Go |
| D-002 schemas + PostGIS | RATIFIED, amended | C1 keeps PostGIS for geo but forbids stored raw coordinates (§10.4) |
| D-003 GraphQL BFF only public API | RATIFIED — still violated in R1 | `C-1`/`C-2`; C1 §3.3 draws a modular monolith, not a BFF |
| D-004 Firebase void | RATIFIED | C1 uses FCM/APNs only |
| D-005 dating isolation/18+ | RATIFIED | §5.2, D-15/D-16 |
| D-006 township only, no lat/lng | **SUPERSEDED in mechanism, not in intent** | C1 replaces township-only with geohash-7 cell + band + bearing, raw GPS never persisted (§10.4) |
| D-007 double-entry points | RATIFIED | §10.5, NX-03 |
| D-008 price `round(reach_km×10)` | RATIFIED | unchanged |
| D-009 10,000 MMK verify / 50-pt boost | RATIFIED | unchanged |
| **D-010 one phone ↔ one account; 1 migration/30 d; 24 h cancel** | **SUPERSEDED** by D-01/D-02/D-08 | phone no longer identity; migration limit replaced by QR + cooldown; `C-B05` migration gap |
| D-011 3 openers / 7-day dormancy | RATIFIED | now D-15; values still open (O-9) |
| D-012 18+ self-declaration | RATIFIED | plus age gate + store rule |
| D-013 Myanmar-first ARB | RATIFIED, still violated (`C-4`) | §12.4 |
| D-014 manual settlement | PROPOSED | payment path now D-07 |
| D-015 single-owner dashboard + RBAC | RATIFIED | stack = **Flutter Web** (`D-022`) |
| D-016 single-VPS blue/green | PROPOSED | C1 assumes AWS ECS/Terraform |
| D-017 R2 object storage | PROPOSED | C1: S3 **or** R2 |
| D-018 media moderation pipeline | RATIFIED in intent | C1 makes scanning **fail-closed** |
| D-019 15-min access + rotating refresh | **RATIFIED — confirmed by C1** | §8.1 |
| D-020 English docs / Myanmar UI | RATIFIED | — |
| **D-021 store payments (open, blocked launch)** | **CLOSED in substance by D-07 + §4.9** | formal closure line in `00-INDEX.md` still missing → `BL-GAP-014` |
| D-022 dashboard = Flutter Web | **RATIFIED** (owner directive 2026-12-05) | `C-B03` closed
| D-023 GCP KMS + Play Integrity | RATIFIED | App Attest added for iOS |

---

## 5. Invariants (class A)

### 5.1 Identity invariants (Identity Guide v1.2 §2 — 8 rules)

| ID | Invariant |
|---|---|
| INV-ID-01 | One device = one binding. |
| INV-ID-02 | One provider identity → one account. |
| INV-ID-03 | One account = one identity **per provider** (`UNIQUE (account_id, provider)`). |
| INV-ID-04 | Logout deletes the session only; binding untouched. |
| INV-ID-05 | "Sign out other devices" disables resume for others. |
| INV-ID-06 | Account deletion removes binding + identity and blocks **new account creation** on that device for 30 days. |
| INV-ID-07 | No Phone OTP / SMS anywhere in the system. |
| INV-ID-08 | iOS must offer Sign in with Apple when Google is offered. |

### 5.2 Product & dating invariants (C2 INV-01…INV-12, amended)

| ID | Invariant | As-built |
|---|---|---|
| INV-01…05, 07 | Composer kinds, business composer, no points UI on free, business posts Nearby-only, pricing, verification/boost SKUs | `U/P/M` unchanged; **tier model still absent** |
| INV-06 | Insufficient balance → block + `POINTS_INSUFFICIENT` | `U` |
| INV-08 | No coordinates stored anywhere | **`V`** — `geography(Point,4326)` in `002_dating.sql`; C1 strengthens this to raw-GPS-memory-only |
| INV-09 | Groups/referrals/events tier-free | `M` — absent |
| INV-10 | ~~Phone ↔ account, 1 migration/30 d~~ → **SUPERSEDED**: device binding + QR transfer + 30-day cooldown | `P` — neither model enforced |
| INV-11 | Dating: openers, dormancy, remote-configurable | `P` — no worker, no `ops` schema |
| INV-12 | Dating 18+ | `P` |

### 5.3 Location invariants (Location/Nearby §1 — A1…A3)

| ID | Invariant |
|---|---|
| INV-LOC-A1 | Location & discovery live in a **separate module**; with Dating off, no GPS is requested from social users. |
| INV-LOC-A2 | Raw GPS is **memory-only** and never reaches the database, logs or analytics. |
| INV-LOC-A3 | The client receives only **distance band + bearing bucket** — never metres or degrees. |

### 5.4 Offline invariants (Abuse+Offline §2)

| ID | Invariant |
|---|---|
| INV-OFF-01 | The local DB (Drift/SQLite) is the UI's source of truth; network responses are upserted, then rendered. |
| INV-OFF-02 | Every user action writes locally first, then enters a durable outbox; the outbox survives app termination. |
| INV-OFF-03 | Server processing is idempotent via `client_msg_id` / UUIDv7. |
| INV-OFF-04 | Premium purchase/restore, match resolution, QR transfer and account deletion are **online-only** and are visibly disabled offline. |
| INV-OFF-05 | Conflict policy is per data type: messages append-only with server `seq`; profile/settings field-level LWW with HLC; swipe queued but match decided server-side. |

### 5.5 System invariants (C2 S-01…S-08)

S-01 ledger double-entry (`P`) · **S-02 no coordinates + hashed email** (`V`) · S-03 token verify/rotate/reuse-burn (`P`, F-1) · S-04 schema isolation (`U`) · S-05 audited admin (`M`) · **S-06 forward-only migrations** (`V`) · S-07 no secrets/defaults (`P`) · S-08 SHA+CI evidence (`M`).

| ID | Requirement |
|---|---|
| `BL-INV-010` | C1 invariants (ID/LOC/OFF) are **equal in rank** to C2 INV/S. A feature that cannot satisfy one is mis-scoped. |
| `BL-INV-011` | `V` status is a defect with a named task, never a spec error. |
| `BL-INV-012` | Adding/removing an invariant = class A (§18). |

### 5.6 Media layout invariant (Post-layout decision — frozen)

| Rule | Value |
|---|---|
| 0 images | Text-first, background colour/gradient overlay |
| 1 image | Full-width card, aspect constrained **4:5 → 1.91:1** |
| 2+ images | **Swipe carousel**; dot indicator ≤10, above 10 → `1/12` counter |
| Tap | Opens post detail — never advances the carousel |
| Auto-play | Only in detail/preview; stops when the post leaves the viewport |
| Crossfade | 200–300 ms, **auto-play only**; disabled with reduced-motion; swipe uses slide only |
| Accessibility | Semantic label for dots, ≥4.5:1 contrast, gradient scrim over text, alt text in composer |
| Performance | Preload current ±1; evict off-screen; thumbnail (feed) + full-res (detail) from CDN |
| Explicitly rejected | Peek layout in feed; crossfade on swipe; autoplay in feed |

---

## 6. Identity baseline (ratified)

### 6.1 Layer model

| Layer | Answers | Key |
|---|---|---|
| Device hash | "Which account is on this phone?" — **entry point** | `device_hash` |
| Provider identity | "Whose account is this?" — **key** | `(provider, provider_sub)` |
| Account | Owns social, chat, dating, premium | `account_id` |

### 6.2 Device identity per platform

| Platform | Source | Rule |
|---|---|---|
| Android | `Settings.Secure.ANDROID_ID` | Survives uninstall/reinstall; changes on factory reset |
| iOS | Keychain-stored UUID | `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` — never migrates via iCloud backup |

| ID | Requirement |
|---|---|
| `BL-IDN-001` | The raw identifier travels to the server over TLS only; the server stores `HMAC-SHA256(pepper, raw_id)`. |
| `BL-IDN-002` | Pepper lives in Secret Manager only; a rotation migration plan is mandatory before first production use (O-10). |
| `BL-IDN-003` | The device hash is never returned to the client, never logged in plaintext, and never joined to abuse events with `account_id`. |
| `BL-IDN-004` | Android 64-bit `ANDROID_ID` **requires** the pepper — without it the value is brute-forceable in a breach. |

### 6.3 Sign-in resolution (6 cases — frozen)

| # | Device binding | Provider identity | Result |
|---|---|---|---|
| 1 | none | none | New account (check cooldown first) |
| 2 | exists (account X) | X | Sign in |
| 3 | exists (guest) | none | Attach identity to the guest account |
| 4 | none | exists (account Y) | Bind this phone to Y |
| 5 | exists (account X, has an identity) | Y ≠ X | **Move binding** to Y; X remains recoverable via its own provider |
| 6 | exists (guest) | Y (a different account) | **Reject** — "delete the guest first" |

| ID | Requirement |
|---|---|
| `BL-IDN-010` | Case 6 MUST reject; it MUST NOT silently delete or orphan the guest account. |
| `BL-IDN-011` | Case 5 MUST leave account X intact and recoverable; a binding move is not an account merge. |
| `BL-IDN-012` | Provider tokens are verified server-side: signature (Apple public key / Google JWKS), `iss`, `aud` (client ID / bundle ID), `exp`. |
| `BL-IDN-013` | Google/Apple **`sub`** is the only provider key. Relay email (`Hide My Email`) is never an identity and is stored only if notifications require it. |
| `BL-IDN-014` | Android-Gmail and iOS-Apple are **different identities**; a Google account created on Android can sign in on iOS via Google. |
| `BL-IDN-015` | Auto-login depends on the device hash alone — an accepted risk (§6.7) that MUST be mitigated by integrity attestation on sensitive actions. |

### 6.4 Guest restrictions

| Capability | Guest |
|---|---|
| Premium purchase / restore | **MUST NOT** |
| Sign out other devices | **MUST NOT** (no owner proof) |
| Send links / receive DM from strangers | **MUST NOT** |
| Independent account recovery | **MUST NOT** |

| ID | Requirement |
|---|---|
| `BL-IDN-020` | Guest restrictions are enforced in a policy layer keyed on `accounts.status = 'guest'`; the chat engine is not forked per tier. |
| `BL-IDN-021` | A guest sees a short periodic reminder (7 days) that linking Google/Apple removes the restrictions. |

### 6.5 Account deletion & cooldown

| Step | Effect |
|---|---|
| T0 | `accounts.status=deleted` · all `auth_identities` removed · all `device_bindings` removed · all `sessions` revoked · `device_cooldowns` = +30 days for those device hashes |
| T0+30 d | Hard purge of profile, posts, messages, media, dating data (`PROPOSED`, D-09) |
| Backup | ≤35 days retention; no restore during that window |

| ID | Requirement |
|---|---|
| `BL-IDN-030` | Cooldown blocks **new account creation only**; signing in to an existing Google/Apple account on that device MUST still work. |
| `BL-IDN-031` | Cooldown is friction, not proof: a factory reset changes `ANDROID_ID` and bypasses it. Document this honestly; do not advertise cooldown as a security control. |
| `BL-IDN-032` | Cooldown scope is `PENDING` (D-12); ship device-only, instrument abuse events for one month, then decide. |
| `BL-IDN-033` | A cooldown-active device shows an explicit state ("new accounts blocked for 30 days; sign in with an existing account"), never a generic error. |

### 6.6 QR phone transfer (D-08)

| Parameter | Value |
|---|---|
| Token | `token_hash` stored only; 120 s; single use |
| Confirmation | Biometric/passcode **on the old device** |
| Transaction | token used → old binding deleted → new binding created → old sessions revoked |
| Screen protection | `FLAG_SECURE` (Android) / secure screen (iOS) while the QR is displayed |
| Rate limit | ≤2 requests per 3 minutes |
| Rejection | new device holds a guest account; expired/replayed token; confirmation failed |

| ID | Requirement |
|---|---|
| `BL-IDN-040` | Consumption MUST be atomic — concurrent scan/confirm yields exactly one success. |
| `BL-IDN-041` | A lost old phone is recovered via Google/Apple sign-in + "sign out other devices", not via QR. |
| `BL-IDN-042` | Transfer MUST keep `account_id`, entitlement and all domain data unchanged. |

### 6.7 Accepted risk statement (must stay in the docs)

| ID | Requirement |
|---|---|
| `BL-IDN-050` | The device hash is an entry point that can be spoofed on a rooted device or emulator. This is **accepted** and mitigated only by: Play Integrity / App Attest on account creation, sign-out-others and deletion; no monetary value on guest accounts; IP + device rate limits. |
| `BL-IDN-051` | A device secret in Keystore/Keychain was **rejected** because Android Keystore data can be lost on uninstall, breaking "delete app → reinstall → same account". Do not "improve" this without an owner decision. |

---

## 7. Device identity, secrets & offline client

| ID | Requirement |
|---|---|
| `BL-DEV-001` | `DEVICE_AUTH_SECRET` MUST NOT fall back to `JWT_SECRET` (`config.go:210–215`, `AS-BUILT`); every required secret fails boot (S-07). |
| `BL-DEV-002` | Tokens live in Keychain/Keystore (`flutter_secure_storage`), never in `SharedPreferences`, never in code or logs. |
| `BL-DEV-003` | `allowBackup=false` + `dataExtractionRules` are mandatory before any token or device id is persisted (NX-13). |
| `BL-DEV-004` | The embedded PAT in R1 `.git/config` (revoked, 401) MUST be removed before the repo becomes readable and MUST NOT enter history. |
| `BL-OFF-001` | Client stack: Flutter + Riverpod + **Drift (SQLite)**; `http`/Dio with auth interceptor; outbox table `(id UUIDv7, entity, op, payload_json, attempts, next_retry_at, status)`. |
| `BL-OFF-002` | Retry = exponential backoff + jitter; duplicate messages after retry MUST be 0 (idempotency proof required). |
| `BL-OFF-003` | Delta sync per entity with `sync_cursor`; payloads are field-level patches. |
| `BL-OFF-004` | Battery-aware scheduling: WorkManager (Android) / BGTaskScheduler (iOS); battery-low stops background media upload but keeps text outbox. |
| `BL-OFF-005` | Offline UX has exactly four states — Online (nothing shown), Offline (banner), Syncing (small spinner), Failed (retry button); message ticks are hourglass / ✓ / ✓✓. |
| `BL-OFF-006` | CRDT is **not** used in MVP; do not introduce it without an ADR. |

---

## 8. Session & token baseline

### 8.1 Token model (D-019 confirmed by C1)

| Property | Value | As-built |
|---|---|---|
| Access token | 15 minutes | **24 h** (`jwt.go:16–18`) → `V` |
| Refresh | rotation + reuse detection (`family_id`); reuse ⇒ revoke whole family | non-rotating JWT → `V` |
| Storage | Keychain / Keystore | in-memory only (`state.dart:38`) → `P` |
| Revocation | server-side; logout endpoint | none → `V` |
| Claims | `sub`, `sid`/`family_id`, `exp`; no secrets | `sub`+`typ` only |

| ID | Requirement |
|---|---|
| `BL-BND-001` | Sessions MUST match §8.1 before any production release (NX-07). |
| `BL-BND-002` | Refresh reuse MUST revoke the entire family and emit an audit event. |
| `BL-BND-003` | Every authenticated request verifies the token (`server.go:309`); no route may bypass it. |
| `BL-BND-004` | Logout MUST revoke server-side; a client-only logout is not a logout. |
| `BL-BND-005` | Provider `sub` and device hash MUST NOT appear in plaintext logs. |

### 8.2 Device-binding record

`device_bindings (device_hash PK, account_id, resume_allowed, created_at, updated_at)` — PK enforces INV-ID-01.

### 8.3 Lifecycle matrix (frozen)

| Operation | Session | Binding | `resume_allowed` | Account |
|---|---|---|---|---|
| Logout (D-03) | Revoke current | Keep | true | Keep |
| Resume | Rotate | Keep | true | Keep |
| Sign out other devices (D-04) | Revoke others | Keep | **false** for others | Keep |
| Sign-in after sign-out-others | New session | Keep | true (that device) | Keep |
| QR transfer (D-08) | Revoke old | Old deleted, new created | new = true | Keep |
| Account delete (D-05) | Revoke all | Delete all | — | deleted + 30-day cooldown |
| Lost phone | Revoke all | New binding via provider sign-in | — | Keep |

| ID | Requirement |
|---|---|
| `BL-BND-010` | No operation outside this matrix may mutate sessions or bindings; a new row is a class-A amendment. |
| `BL-BND-011` | UI copy must state that logout is a pause, not a security control (Identity v1.2 §6). |

---

## 9. Premium & entitlement baseline (D-07)

| ID | Requirement |
|---|---|
| `BL-PRM-001` | Entitlement is keyed on `account_id`; no device dependency exists in the schema. |
| `BL-PRM-002` | Guest accounts cannot purchase; linking Google/Apple is required first. |
| `BL-PRM-003` | The client sends the receipt/purchase token; the **server** verifies via App Store Server API / Google Play Developer API before any entitlement write. |
| `BL-PRM-004` | `UNIQUE (store, store_txn_hash)` — one store transaction maps to one account; a second account is **rejected** with "already linked", never merged. |
| `BL-PRM-005` | Apple `appAccountToken` and Google `obfuscatedAccountId` are set to the account UUID, so store events can be attributed server-side. |
| `BL-PRM-006` | `Restore Purchases` is mandatory on iOS and available on Android; restore must reconcile, not duplicate. |
| `BL-PRM-007` | Renewal / cancel / refund arrive via App Store Server Notifications and Google RTDN, verified and idempotent; cancellation keeps access until verified expiry. |
| `BL-PRM-008` | Grace-period revocation is **PENDING** (O-3); ship "retain until verified expiry" as the default. |
| `BL-PRM-009` | Cross-platform premium is **not** supported in v1 (`Won't have`); the store UI must not imply otherwise. |
| `BL-PRM-010` | Client-side purchase success alone never activates Premium. |

---

## 10. Data model baseline

### 10.1 Identity (target, C1)

`accounts` · `auth_identities (provider, provider_sub) PK; UNIQUE(account_id, provider)` · `device_bindings (device_hash PK, resume_allowed)` · `sessions (family_id, revoked_at)` · `device_cooldowns` · `transfer_tokens (token_hash UNIQUE)` · `entitlements (account_id, store, store_txn_hash UNIQUE)`.

| ID | Requirement |
|---|---|
| `BL-DB-001` | `device_bindings.device_hash` is the PK — one phone, one binding, enforced by the database. |
| `BL-DB-002` | `auth_identities` PK is `(provider, provider_sub)` — one Gmail/Apple identity, one account. |
| `BL-DB-003` | **No phone column exists in any table.** Validation: schema grep returns zero. |
| `BL-DB-004` | `sessions.family_id` is required for reuse detection and family revocation. |
| `BL-DB-005` | `abuse_events (device_hash, event_type, created_at)` has **no** `account_id` column and no raw identifier column. |
| `BL-DB-006` | `reports` carries `legal_hold`, `retain_until`; `evidence_items` carries `content_hash` (SHA-256). |
| `BL-DB-007` | No latitude/longitude/geometry columns anywhere (INV-08 + INV-LOC-A2). |
| `BL-DB-008` | Dating tables have **no FK to the social profile**; joins happen in the application layer only after an explicit permission check (D-16 privacy boundary). |
| `BL-DB-009` | Client `outbox` is a durable local table, not a memory queue. |

### 10.2 Domain tables (C1 §3.4)

Social: `users`, `friendships` (pair-unique, `userA<userB`), `follows`, `posts`, `post_media`, `reactions`, `comments` (depth ≤2), `groups`, `group_members`, `pages`, `page_roles`.
Chat: `chats (dedupeKey UNIQUE)`, `chat_members`, `messages` — `(chatId, seq) UNIQUE`, `(chatId, client_msg_id) UNIQUE`; `read_receipts` monotonic.
Dating: `dating_profiles` (PK `user_id`), `dating_photos`, `dating_prompts`, `swipes` (`(actor,target)` UNIQUE), `matches` (`userA<userB`, race-safe), `dating_settings`.
Safety: `blocks`, `reports`, `evidence_items`, `abuse_events`.
Location: `location_snapshots (cell h7, band, bearing_bucket, accuracy_m, expires_at)` — **no lat/lng**; `live_location` in Redis (jittered point, TTL).
Transfer: `transfer_sessions`, `manifests`, `chunk_receipts`.

### 10.3 As-built migrations (R1 — reality, not target)

`001_social` (modified) · `002_dating` (**PostGIS geography — violates INV-08**) · `003_market_ledger` · `004_chat` · `005_social_logins` · `006_moderation` · `007_payments` · `008_subscriptions` · `009_seed_demo_data` (modified) · `010_notifications` · `011_market_categories` · `012_whisper_channels` *(untracked)* · `013_tachilek_seed` *(untracked)* · `014_tachilek_radar_seed` *(untracked)* · `015_device_auth` *(untracked — `device_id`, `auto_code_hash`)* · `016_email_recovery` *(untracked — plaintext email)* · `017_ledger_posting` *(untracked, ~1,065 lines, unapplied)*.

| ID | Requirement |
|---|---|
| `BL-DB-020` | The as-built schema is **not** the C1 schema. Reconciling them is a task (NX-09 + migration plan), never a side-effect of a feature PR. |
| `BL-DB-021` | Migrations stay forward-only and immutable once applied (S-06); `012`–`017` MUST be tracked before further schema work. |
| `BL-DB-022` | One migration runner only; `cmd/migrate` (env-only, no `version/up/down`) vs `scripts/migrate.sh` (re-applies every file) is a defect (`C-7`). |
| `BL-DB-023` | `017` MUST NOT be applied before NX-03 review. |

### 10.4 Location storage routing (frozen)

| Data | Store | Lifetime |
|---|---|---|
| Raw lat/lng | **RAM only** | deleted at request end; never logged |
| Jittered position | Redis GEO | 5–10 min (heartbeat) |
| geohash-7 cell | PostGIS point | 30 days |
| Distance band + bearing bucket | PostGIS | 30 days — the only thing sent to clients |
| Radar on/off, pause | Postgres | permanent |
| Swipe ledger | Postgres + Redis set | permanent / 90 days |

| ID | Requirement |
|---|---|
| `BL-LOC-001` | geohash length 7 (≈153 m) only, with a deterministic **weekly** jitter of 200–500 m applied **before** snapping. |
| `BL-LOC-002` | Read path: Redis hot → Redis cell cache (30–60 s) → PostGIS; total timeout 200 ms; degradation is slower, never an error. |
| `BL-LOC-003` | Radar rate limit 1 request / 5 s → 429 + `Retry-After`. |
| `BL-LOC-004` | A "do not appear in Radar" toggle plus a one-tap pause are mandatory — the statistical defences are not a guarantee. |
| `BL-LOC-005` | "Nearby" (Geo) and "Nearby Transfer" (BLE/Wi-Fi Direct) are **different systems** and must not share UI labels. |
| `BL-LOC-006` | H3, jitter period (week vs day), background location, band count (5), P2P marketing claims, transfer-history storage and Radar visibility for social users are **open decisions** (C1 §8; §19). |

### 10.5 Money

| ID | Requirement |
|---|---|
| `BL-DB-030` | Only the ledger posting function writes balances; integer minor units; idempotency key; immutable event history (S-01, D-007). |
| `BL-DB-031` | A dev top-up endpoint MUST be absent in production builds (404). |

---

## 11. API & contract baseline

| ID | Requirement |
|---|---|
| `BL-API-001` | Two statements are live: C2 D-003 (GraphQL BFF only) and C1 §3.3 (modular monolith with REST + WebSocket). Neither is implemented; the decision is `C-B02`/`C-B03`-dependent. |
| `BL-API-002` | Identity endpoints are frozen: `POST /auth/google`, `POST /auth/apple`, `POST /auth/guest`, `GET /auth/session`, `POST /auth/refresh`, `POST /auth/logout`, `POST /auth/sign-out-others`, `POST /account/delete`, `POST /transfer/{issue,scan,confirm}`. `POST /auth/otp/*` → **404**. |
| `BL-API-003` | Error envelope is single and additive; codes are never silently renamed. |
| `BL-API-004` | Feed pagination is cursor-based on stable `(created_at, id)`; offset pagination is not acceptable. |
| `BL-API-005` | Rate limits: auth 10/min + 60/h per device/IP; radar 1/5 s; transfer 2/3 min; purchase validation and restore per account. As-built is one 120/min per-IP bucket that trusts `X-Forwarded-For` unconditionally → `P`. |
| `BL-API-006` | Sync endpoints MUST accept `cursor` + idempotency key and return field-level patches (INV-OFF-03). |
| `BL-API-007` | No response may contain tokens, DSNs, stack traces, device ids, provider `sub`, coordinates or PII beyond the caller's record. |
| `BL-API-008` | Route inventory is 78 (REST, `AS-BUILT`); any contract freeze must be generated from the code, not from memory. |
| `BL-API-009` | Admin surface is separate (loopback + RBAC + audit), never a public resolver (S-05). |

---

## 12. Delivery system baseline

### 12.1 Three planning systems — reconciliation map

| System | Source | Scope | Use |
|---|---|---|---|
| **NX-01…NX-16** | C2 backlog | Remediate the **as-built** R1 repo (source consolidation, F-1, ledger, secrets, migrations, CI, privacy, mobile, ops, media, perf) | Use **while R1 remains the codebase** |
| **Phase 0–8** | Master Engineering Instructions | Engineering program: baseline → foundation → identity → social → messaging → business → dating → performance → production readiness | Use as the **phase vocabulary** (P0 must precede features) |
| **Sprint 0–8** | C1 consolidated | Greenfield build plan, 19 weeks (~5 months), ends with hardening | Use **only if** `C-B02` decides a new backend |

| ID | Requirement |
|---|---|
| `BL-BLD-001` | Exactly one planning system is active at a time for a given track; mixing NX and Sprint numbering in one report is a defect. |
| `BL-BLD-002` | No feature work before the Phase 0 baseline (C2 `AGENTS.md §14`) and before NX-01 makes the source readable. |
| `BL-BLD-003` | `C-B02` (Go vs NestJS) must be decided **before** Sprint 0 work starts; building NestJS discards R1, which must be an explicit owner choice. |

### 12.2 Toolchain

| Item | Value | Drift |
|---|---|---|
| Go | `go.mod` 1.26.0 | guide pins 1.27.x (`C-9`) |
| Flutter | SDK ≥3.5.0; owner 3.50.1; CI 3.47 | `C-9` |
| Node | 22 LTS (dashboard/codegen) | — |
| PostgreSQL | 16 + PostGIS | — |
| Redis | 7 (OTP, GEO, presence, rate limit) | — |
| Mobile state/DB | Riverpod + Drift | new in C1 |
| Search | Meilisearch or Elasticsearch | new |
| Media | S3 or R2 + CDN + FFmpeg worker | D-017 proposed |
| Infra | AWS ap-southeast-1, ECS Fargate, RDS, ElastiCache, CloudFront, Secrets Manager, KMS, Terraform | C1 target |
| CI/CD | GitHub Actions + Fastlane | — |

| ID | Requirement |
|---|---|
| `BL-BLD-010` | Toolchain pins must be identical in `go.mod`, CI and the guide, or the difference is documented as an amendment. |
| `BL-BLD-011` | Env naming converges on `NEXUS_` or the guide is amended (`C-8`); evidence commands use actual names meanwhile. |
| `BL-BLD-012` | No local `docker compose build` on the offline owner host; application images build in CI. |
| `BL-BLD-013` | Generated code (when codegen exists) is committed and CI fails on a diff. |

### 12.3 Branch / PR / DoD

| ID | Requirement |
|---|---|
| `BL-BLD-020` | Trunk-based: `main`, `develop`, `feature/NEX-123-*`, `bugfix/*`, `hotfix/*`; feature branch ≤2 days; no direct push to `main`/`develop`. |
| `BL-BLD-021` | Conventional Commits; PR ≤400 changed lines; one approval minimum; pre-commit lint + secret scan. |
| `BL-BLD-022` | PR body: Summary · Motivation · Repository evidence (files/symbols) · Implementation · Testing (exact commands + real results) · Security impact · Performance impact · Migration impact · Risks · Screenshots (UI) · Rollback. |
| `BL-BLD-023` | Definition of Done: code review approved · business-logic unit coverage ≥70% · CI green · staging QA pass · API spec/README updated · privacy/data impact recorded if applicable. |
| `BL-BLD-024` | Never claim a commit, push, PR or merge that did not actually succeed. |

### 12.4 Localisation

| ID | Requirement |
|---|---|
| `BL-BLD-030` | Myanmar Unicode first, English second (`D-013`/`D-020`); ARB files and `AppLocalizations` are mandatory — currently **absent** (`C-4`). |
| `BL-BLD-031` | Myanmar line-height must be wider than Latin defaults, and rendering must be verified on **both** Android and iOS. |

---

## 13. Quality gates & evidence baseline

### 13.1 Gate systems

| System | Gates | Use |
|---|---|---|
| C2 Part 13 | **G0–G8** (foundations → identity → social → chat → business → growth → dating → hardening → launch) | Release certification |
| Master Instructions | **Phase 0–8** | Work sequencing |
| C1 Launch checklist | Planning/Design/Tech/Dev/Testing/Deployment/Maintenance/Legal sign-offs | Go-live checklist |

| ID | Requirement |
|---|---|
| `BL-QA-001` | A gate is green only with an evidence file naming a commit SHA and a CI run **for that SHA**. |
| `BL-QA-002` | Local green is not CI green; historical logs and readiness docs are document claims. |
| `BL-QA-003` | G0 is **not started**: no CI run exists for `8553997` or the worktree. |

### 13.2 Test pyramid (frozen)

| Level | Coverage requirement |
|---|---|
| Unit (most) | `resolve_sign_in` all 6 cases, match rule, feed score, privacy check, distance rounding, cooldown, token rotation |
| Integration | PostgreSQL + PostGIS + Redis + WebSocket via Testcontainers; "A likes B, B likes A → match + chat opens"; two simultaneous chatters; geo 5 km in/out dataset |
| E2E (least) | Patrol: login, post, chat send, swipe, match, block, delete account, QR transfer, restore, logout/resume — ≥3 device models per platform |
| Performance | k6 profiles under 7.4 Mbps / 116 ms throttle; 10,000 concurrent users |
| Offline | Airplane mode create/edit/delete; reconnect replay (0 duplicates); outbox crash recovery; field-level merge; battery saver |

| ID | Requirement |
|---|---|
| `BL-QA-010` | Identity test matrix **1–20** (v1.2) and **1–35** (v1.3) both remain authoritative; tests 10, 13, 15, 18, 19, 20 are mandatory blockers. |
| `BL-QA-011` | `/auth/otp/*` must return 404 and SMS provider calls must be **0** — asserted by a CI/static check, not by inspection. |
| `BL-QA-012` | A screenshot without a SHA is not evidence. |
| `BL-QA-013` | UAT: 30–50 testers (TestFlight + Play closed testing); release only at **zero Critical/Major**; sign-off by PO + business owner. |
| `BL-QA-014` | Security testing: SAST in CI, dependency scan, secret scan, DAST on own staging, OWASP Mobile/API Top-10 checklists, external pen test before launch. |

### 13.3 Evidence contract (frozen fields)

```
# evidence/<item-id>.md
Item / PR · Commit SHA · CI run · Commands + result (masked) · Tests added ·
Manual verification (device/browser + screenshot path) · Rollback note ·
Docs updated · Approver / date
```

### 13.4 What has actually been executed

| Run | Environment | Result |
|---|---|---|
| Auth suite (Round 2) | disposable PG 16.15 `:55432` + Redis `:6380`, migrations 001–016 | **7 passed, 0 failed, 0.643 s** |
| Credential probe | GitHub API | **401** (PAT revoked) |

| ID | Requirement |
|---|---|
| `BL-QA-020` | Nothing else may be claimed as passing: `go test ./...`, `flutter analyze/test`, `build appbundle`, fresh-migrate 001→017, integration, k6, backup/restore, DR and every CI workflow remain **unverified**. |
| `BL-QA-021` | 188 Go test functions and 33 Dart declarations exist — existence is not evidence. |

---

## 14. Performance baseline — targets now sourced

> **Provenance.** Rev A's invented numbers stay withdrawn. Rev C uses only numbers stated in C1/C2: Master Engineering Instructions Part 9 ("recommended premium performance targets"), Consolidated Build Guide §7.4/§7.5, Location/Nearby §2.3. They are **targets, not measured results**.

| ID | Metric | Target | Source | Status |
|---|---|---|---|---|
| `BL-PERF-001` | Cached first feed render | ≤500 ms | MEI Part 9 | TARGET |
| `BL-PERF-002` | Critical API p95 | ≤300 ms (defined test conditions) | MEI Part 9; C1 §7.4 | TARGET |
| `BL-PERF-003` | Cold start | ≤2.5 s on a **named** reference device; mid-range Android | MEI Part 9; C1 §7.4 | TARGET |
| `BL-PERF-004` | Scroll | 60 FPS | MEI Part 9 | TARGET |
| `BL-PERF-005` | Crash-free sessions | ≥99.8% (alert below 99.5%) | MEI Part 9; C1 §7.5 | TARGET |
| `BL-PERF-006` | Chat local feedback | ≤100 ms | MEI Part 9 | TARGET |
| `BL-PERF-007` | Message delivery (online) | ≤500 ms | C1 §7.4 | TARGET |
| `BL-PERF-008` | Radar open | p95 ≤300 ms | Location §2.3 | TARGET |
| `BL-PERF-009` | Radar payload | ~60 B/item; 50 items ≈3 KB (~1 KB gzipped) | Location §2.2 | TARGET |
| `BL-PERF-010` | Location read timeout | ≤200 ms total across the three tiers | Location §2.4 | TARGET |

| ID | Requirement |
|---|---|
| `BL-PERF-020` | Every measurement records: device model, build mode (release), network profile (7.4 Mbps / 116 ms), dataset size, and p50/p95. Without all five it is an anecdote. |
| `BL-PERF-021` | These remain **targets** until Phase 0 / NX-06 publishes `PERFORMANCE-BUDGET.md` with measured baselines; until then a gate may report "target defined, not measured". |
| `BL-PERF-022` | A regression >10% against a ratified budget blocks the owning gate. |
| `BL-PERF-023` | Monitoring alerts (C1 §7.5): API error >1%, p95 >500 ms, DB CPU >80%, crash-free <99.5%, abuse-event spike. |

---

## 15. Security & privacy baseline

### 15.1 Identity & sessions

`BL-SEC-001` provider tokens verified server-side · `BL-SEC-002` tokens 15 min / rotating family / revocable · `BL-SEC-003` device hash HMAC + pepper in Secret Manager · `BL-SEC-004` no coordinates stored or returned · `BL-SEC-005` no phone column, no OTP endpoints · `BL-SEC-006` integrity attestation (Play Integrity / App Attest) on account creation, sign-out-others, deletion.

### 15.2 Location privacy — five-layer trilateration defence (frozen)

| # | Layer | Rule |
|---|---|---|
| 1 | Band only | `under_1km / 1–3 / 3–5 / 5–10 / 10km+` — never metres |
| 2 | Bearing bucket | 8 directions — never degrees |
| 3 | Deterministic weekly jitter | 200–500 m, stable for a week so repeated polling cannot average it out |
| 4 | Grid snap | `ST_SnapToGrid` to the cell grid |
| 5 | Rate limit + transparency | radar 1/5 s; "Radar activity" shows how often the user's location was requested |

| ID | Requirement |
|---|---|
| `BL-SEC-010` | These are **statistical** protections, not proof; the visibility toggle (`BL-LOC-004`) is mandatory and must be reachable in one tap. |
| `BL-SEC-011` | Dating is off by default for new users; with Dating off, the location module must be idle (INV-LOC-A1) — verifiable by a test that asserts zero GPS calls. |
| `BL-SEC-012` | Media scanning (NSFW/CSAM/virus) is **fail-closed**: un-scanned media is never displayed. |

### 15.3 Purge & deletion

| Step | Time | Action |
|---|---|---|
| T0 | immediate | status=deleted, sessions revoked, identities/bindings removed, cooldown set |
| T0 | immediate | Instruct the user to cancel their store subscription themselves (Nexus cannot cancel it) |
| T0 | immediate | Notify the user to delete the client-side Drive backup if it cannot be deleted remotely |
| T0+30 d | hard purge | profile, posts, messages, media, dating data; delete evidence without legal hold |
| Backup | ≤35 d | snapshots expire; no restore during that window |

| ID | Requirement |
|---|---|
| `BL-SEC-020` | Purge durations are `PROPOSED` until legal sign-off (D-09 / O-1). |
| `BL-SEC-021` | The in-app account-deletion path is mandatory for store approval — it exists (`dsr.go`) but propagation is **unverified**. |

### 15.4 Drive backup (D-10)

Client-encrypted; key in Keychain/Keystore only; server never receives the key; losing the key means losing the backup — stated in UI. Dating match/chat excluded by default.

### 15.5 Report evidence (D-11)

Restricted vault; moderator/legal access only; access log (who, when); `content_hash` integrity; KMS-held key; retention 30 days after closure, +30 days on appeal, frozen under legal hold; never stored in the user's Drive.

### 15.6 Abuse logging (D-13)

`abuse_events (device_hash, event_type, created_at)`; events only `guest_created` and `account_deleted`; **no** raw id, provider sub or `account_id`; 90-day retention then aggregate counts; disclosed in the privacy policy as pseudonymous data.

| ID | Requirement |
|---|---|
| `BL-SEC-030` | Retention must be enforced by a scheduled job with a test asserting row counts after the job runs. |
| `BL-SEC-031` | Thresholds are set only after one month of real data (O-4); do not hardcode a cooldown policy before that. |

### 15.7 Store-compliance baseline

| ID | Requirement |
|---|---|
| `BL-SEC-040` | In-app account deletion, Restore Purchases, privacy policy URL, data-safety form, Apple privacy labels, 18+ gate, UGC moderation (report/block/filter), location purpose strings, Sign in with Apple on iOS. |
| `BL-SEC-041` | No external-payment steering inside the store build (D-07 replaced the Stripe/coins UI path, `C-6`). |

---

## 16. Release & platform baseline

### 16.1 Platform decision (`C-B01` closed by the owner)

| Item | Decision |
|---|---|
| Launch order | **Android first**, iOS second — both in scope |
| Android auth | Google + Guest |
| iOS auth | Google + **Apple** + Guest (App Store rule) |
| Shared code | One Flutter codebase; platform branches only where the OS requires |
| Premium | No cross-platform entitlement in v1 |
| Soft launch | One city (e.g. Yangon) to ~1,000 users, judged by KPI set |

| ID | Requirement |
|---|---|
| `BL-REL-001` | iOS is a committed second platform: it must not be "out of scope", and equally must not delay Android launch. |
| `BL-REL-002` | Any iOS-only capability gap must be listed in §17 with a reason; silent divergence is a defect. |
| `BL-REL-003` | Myanmar market share of Android vs iOS is an **open** validation item (O-7) that does not reopen the platform decision. |

### 16.2 Staged release

| Stage | Channel | Gate |
|---|---|---|
| Internal | Play internal / TestFlight | Phase 0 baseline + G0 |
| Closed | Play closed testing; TestFlight 30–50 testers | G1–G2 + UAT (0 Critical/Major) |
| Staged rollout | Play **5% → 20% → 100%**; iOS phased release | Crash-free ≥99.8%, API error ≤1%, purchase-validation success |
| GA | 100% | G8 + launch checklist + legal items O-1/O-2 closed |

| ID | Requirement |
|---|---|
| `BL-REL-010` | Release from `main` with a green CI run for the released SHA; production deploy behind a manual approval gate (GitHub Environment reviewers). |
| `BL-REL-011` | Rollback is by immutable image tag (commit SHA); migrations are expand → migrate → contract so rollback stays possible. |
| `BL-REL-012` | Force-update is controlled by remote config (minimum supported version); API deprecation window ≥3 months; security patch ≤7 days. |
| `BL-REL-013` | Backup/DR: RDS automated backup ≥7 days + PITR, S3 versioning, RTO ≤4 h, RPO ≤1 h, annual restore drill. |
| `BL-REL-014` | No store build may ship purchase CTAs until D-07's adapter is verified end-to-end in sandbox for both stores. |

---

## 17. Out of scope

| ID | Exclusion |
|---|---|
| `BL-OOS-001` | `Won't have` (v1): marketplace, live streaming, in-app payment wallet, cross-platform Premium, Phone OTP/SMS. |
| `BL-OOS-002` | Voice/video call (WebRTC), Secret chat (Signal Double Ratchet), Stories, Channels — `Could have` (v2). |
| `BL-OOS-003` | Full text of Parts 01/03/05/06/09/10/11/12/14/15 (referenced, not supplied). |
| `BL-OOS-004` | v15 blueprint (historical), v7 gap report (B3 void per D-004), usability sheet (unpopulated template). |
| `BL-OOS-005` | Prototype HTML as production code (frozen UX reference only). |
| `BL-OOS-006` | Background location at launch (recommended against; see §19). |
| `BL-OOS-007` | Redesign of a ratified decision; silent resolution of any `C-*` conflict. |

---

## 18. Change control

| Class | Examples | Requirements |
|---|---|---|
| **A** | INV/S/ID/LOC/OFF invariants, D-01…D-16, §15, platform scope | Owner + security/legal review + migration plan + `X.Y+1` + sign-off |
| **B** | Gates, evidence contract, toolchain pins, API error codes, release rules, performance budgets | Task + evidence + `X.Y` |
| **C** | Refactor, tests, docs, index updates | PR only; name touched `BL-*` |
| **C.1** | **2026-12-14** | Appendix E — OTP/SMS-free legacy identity bridge (P1–P4 ladder, M0–M5, Branch A/B) | `C-B05` resolved in design |
| **D** | **2026-12-14** | R2 **numbered corpus (17 files)** reconciled: `C-B02` → Go, `C-B03` → Flutter Web, `D-023` (gcpkms + Play Integrity), corpus NFR/SLO table adopted, migration-numbering collision, 4 new corpus defects | §21 |

| ID | Requirement |
|---|---|
| `BL-GOV-050` | A PR contradicting a `BL-*` line is rejected even with green tests. |
| `BL-GOV-051` | `PROPOSED`/`PENDING`/`OPEN` values never become acceptance criteria except through §20. |
| `BL-GOV-052` | Superseded lines are marked `SUPERSEDED BY …`, never deleted; withdrawn content is logged in §20.4. |
| `BL-GOV-053` | Re-verify §2 counts, §5 statuses, §10.3 tracked state and §13.3 evidence whenever R1 HEAD changes. |

---

## 19. Traceability, gaps, blockers

### 19.1 Traceability (BL → source → gate → evidence)

| BL block | Source | Gate | Evidence |
|---|---|---|---|
| `BL-IDN-001`…`004`, `050`…`051` | Identity v1.2 §3/§10, D-01 | G1 | `evidence/nx-02.md` |
| `BL-IDN-010`…`015` | Identity v1.2 §5, C1 §4.3 | G1 | auth suite + case matrix |
| `BL-IDN-020`…`021` | Identity v1.2 §12 | G1 | policy-layer tests |
| `BL-IDN-030`…`033` | D-05, D-12 | G1 | cooldown tests 8/14/15 |
| `BL-IDN-040`…`042` | D-08, C1 §4.8 | G1 | QR tests |
| `BL-BND-001`…`011` | D-019, S-03, §8.3 | G1 | `evidence/nx-07.md` |
| `BL-PRM-001`…`010` | D-07/§4.9 | G4 | store sandbox evidence |
| `BL-OFF-001`…`006` | D-14, Abuse+Offline §2 | G3 | offline/outbox tests |
| `BL-LOC-001`…`006` | INV-LOC-A1…A3, Location §2/§6 | G6 | trilateration + privacy tests |
| `BL-DB-001`…`031` | C1 §3.4, §5 | G0/G4 | `evidence/nx-09.md`, `nx-03.md` |
| `BL-API-001`…`009` | D-003 vs C1 §3.3 | G2 | `evidence/nx-08.md` |
| `BL-BLD-*` | MEI Part 5/8, C1 §7 | G0 | `evidence/nx-11.md` |
| `BL-QA-*` | AGENTS §12, Part 13, C1 §7.4 | all | `evidence/phase0-baseline.md` |
| `BL-PERF-*` | MEI Part 9, C1 §7.4, Location §2.3 | G7 | `evidence/nx-16.md` |
| `BL-SEC-*` | §15, C1 §5/§7.4 | G2/G6/G7 | `evidence/nx-12.md` |
| `BL-REL-*` | C1 §7.5, Part 13/14/15 | G8 | `evidence/nx-04.md` |

### 19.2 P0 blockers (as-built — unchanged)

| ID | Blocker | Consequence | Task |
|---|---|---|---|
| P0-A | Public repo has no source; R1 uncommitted | no external audit | NX-01 |
| P0-B | F-1: device login accepts `device_id` + phone with no proof | account takeover | NX-02 |
| P0-C | ledger `017` unapplied; Stripe/coins UI shipped | financial + store-policy risk | NX-03/NX-04 |
| P0-D | `.env*` on disk; revoked PAT in remote; rotations open | credential exposure | NX-05 |

### 19.3 Open items

| ID | Item | Owner | Close by |
|---|---|---|---|
| `BL-GAP-001` | ~~`C-B02` backend language~~ | Owner + tech lead | **CLOSED 2026-12-14 — Go** (`D-001`, `D-004`) |
| `BL-GAP-002` | ~~`C-B03` dashboard stack~~ | Owner | **CLOSED 2026-12-14 — Flutter Web** (`D-022`) |
| `BL-GAP-003` | `C-B04` planning-system choice per track | PO | Phase 0 |
| `BL-GAP-004` | `C-B05` execution: bridge plan is now defined (**Appendix E**, OTP/SMS-free). Only the **account census** (are there real phone-keyed users?) is outstanding | Owner + backend | Sprint 0 / NX-09 |
| `BL-GAP-005` | D-09 purge periods + backup 35 days (O-1) | Legal + PO | Sprint 0 |
| `BL-GAP-006` | D-11 evidence retention / legal hold (O-2) | Legal | Sprint 7 |
| `BL-GAP-007` | D-12 cooldown scope (O-4) | PO + Security | after 1 month abuse data |
| `BL-GAP-008` | O-3 grace-period revocation | PO | Sprint 1 |
| `BL-GAP-009` | O-5 Drive restricted scope / O-6 CloudKit cost | DevOps | before Sprint 8 |
| `BL-GAP-010` | O-7 Android/iOS market ratio; O-8 Premium pricing & MM payment | PO | before launch |
| `BL-GAP-011` | O-9 opener 3 vs 5, dormancy 7 vs 14 | UX test | before Sprint 6 |
| `BL-GAP-012` | O-10 pepper rotation plan; O-11 team skill verification | Security / tech lead | Sprint 0 |
| `BL-GAP-013` | §10.4 location open decisions (H3, jitter period, background location, band count, P2P claims, transfer history, Radar visibility) | PO + Security | Sprint 7 |
| `BL-GAP-014` | Formal closure of legacy D-021 in `00-INDEX.md` | Owner | documentation pass |
| `BL-GAP-015` | `ops` schema absent though required for remote config/audit | Backend | with §10 reconciliation |
| `BL-GAP-016` | No SLO/alert baseline text (Part 10) for G7 | SRE | Phase 0 |
| `BL-GAP-017` | 3 of 54 requirement rows are `RV`; the rest `IS/P/U/M/V` — "Global Grade" is unproven | QA | Phase 0 → gates |
| `BL-GAP-018` | Approval tracks not unified: C1 documents carry no R2 manifest hash | Owner | governance pass |

### 19.4 Sequencing rule

| ID | Requirement |
|---|---|
| `BL-GOV-060` | Until NX-01, every code session returns `BLOCKED: source not accessible at a stable SHA` — unless the owner explicitly starts a greenfield track under `C-B02` option B, which vacates R1. |

---

## 20. Ratification

### 20.1 Block status

| Block | Status | Blocker |
|---|---|---|
| §1–§3 governance, §4 register, §5 invariants | **FROZEN — ready to sign** | — |
| §6 identity, §8 sessions | **FROZEN (ratified C1)** | implementation is a task, not a gap |
| §7 offline client | **FROZEN (D-14)** | — |
| §9 premium | **FROZEN (D-07)** | O-3, O-8 pending |
| §10 data model | **FROZEN target + AS-BUILT reality** | `BL-GAP-004`, `015` |
| §11 API | **PARTIAL** — needs `C-B02` | `BL-GAP-001` |
| §12 delivery | **FROZEN (rules) + CONTESTED (stack)** | `C-B02`, `C-B03`, `C-B04` |
| §13 gates | **FROZEN — ready to sign** | — |
| §14 performance | **TARGETS sourced, unmeasured** | `BL-PERF-021` |
| §15 security/privacy | **FROZEN** | legal items D-09/D-11 |
| §16 release | **FROZEN** — Android first, iOS second | O-7 (validation only) |

### 20.2 Sign-off

| Role | Name | Decision | Date |
|---|---|---|---|
| Owner / product | | ☐ ratify ☐ ratify with gaps ☐ reject | |
| Engineering lead | | ☐ ratify ☐ ratify with gaps ☐ reject | |
| Security | | ☐ ratify ☐ ratify with gaps ☐ reject | |
| Legal / privacy | | ☐ ratify ☐ ratify with gaps ☐ reject | |
| QA / release | | ☐ ratify ☐ ratify with gaps ☐ reject | |

### 20.3 Revision log

| Rev | Date | Change |
|---|---|---|
| A | 2026-12-14 | Draft from two documents — withdrawn |
| B | 2026-12-14 | Re-grounded in the 18-file engineering corpus — superseded |
| **C** | **2026-12-14** | Design corpus + platform decision integrated; identity ratified; targets sourced; `C-B01` closed; `C-B02`…`C-B05` opened |
| **C.1** | **2026-12-14** | **Appendix E** added: OTP/SMS-free legacy-account bridge (device continuity → provider attach → email magic link → support evidence). `C-B05` closed in design; `BL-GAP-004` narrowed to an account census. No code-based verification is permitted anywhere, migration included |

### 20.4 Rev B → Rev C corrections

| # | Rev B | Rev C | Why |
|---|---|---|---|
| 1 | Platform: iOS out of scope; master-plan line recorded `OPEN` | **Android first, iOS second, both in scope** (`C-B01` closed) | Owner decision this turn + C1 §1.2/§1.4 + D-06 |
| 2 | Identity model `PROPOSED`, phone-anchored model frozen | **Identity v1.2/D-01…D-08 `RATIFIED`**; phone OTP/SMS removed; `users.phone` removed | C1 explicitly replaces the older guides; owner-approved |
| 3 | "Phone ↔ account, 1 migration/30 d" as INV-10 | **Superseded** by device binding + QR + 30-day cooldown; legacy account migration gap logged (`C-B05`) | D-01/D-02/D-05/D-08 |
| 4 | No offline-first baseline | **INV-OFF-01…05 + `BL-OFF-*`** added | D-14 + Abuse/Offline design |
| 5 | "No geo columns" only | **Five-layer location privacy** (band/bearing/jitter/snap/rate + toggle) and storage routing | INV-LOC-A1…A3 + Location §2 |
| 6 | Performance: withdrawn, no numbers | **Sourced targets** (500 ms feed, 300 ms API p95, 2.5 s cold start, 60 FPS, 99.8%, 100 ms chat, 300 ms radar) marked `TARGET` | MEI Part 9, C1 §7.4, Location §2.3 |
| 7 | Release ladder generic | **Play 5% → 20% → 100%**, TestFlight, manual approval, soft launch 1 city | C1 §7.5 |
| 8 | One planning system (NX) | **Three systems mapped** (NX / Phase 0–8 / Sprint 0–8) with a "one active per track" rule | `C-B04` |
| 9 | Backend assumed Go | **Go vs NestJS recorded as `C-B02` OPEN** — no scaffold until decided | C1 §3.2 vs D-001/R1/MEI |
| 10 | Dashboard assumed Flutter Web | **Flutter Web vs React recorded as `C-B03` OPEN** | D-022 vs C1 §3.2/MEI |
| 11 | No media layout rule | **Post media layout frozen** (1 image / 2+ carousel / dots vs counter / tap=detail / crossfade rules) | Post-layout decision |
| 12 | D-021 open | **Closed in substance by D-07**, formal closure pending (`BL-GAP-014`) | C1 §4.9/§14 |

---


---

## 21. Rev D — R2 numbered-corpus reconciliation (2026-12-14)

**Source:** 17 files re-attached 2026-12-14 — `00-INDEX.md` … `16-PERPLEXITY-GUIDE.md` (plus `02-DEVELOPMENT.md`, already in C1). These **supersede the earlier unnumbered R2 mirror** and are now the authority for the decision register: `00-INDEX.md` §4 is the ratified register, and `00-INDEX.md` §3.2 states the rule — *"If a proposal conflicts with the repository, the repository wins and this guide must be amended in the same PR."*

### 21.1 Conflicts closed

| ID | Was | Now |
|---|---|---|
| `C-B02` | Go vs NestJS OPEN | **Closed — Go.** `D-001`, `D-004` (v7 B3 void), Part 04 written entirely in Go, R1 code Go |
| `C-B03` | Flutter Web vs React OPEN | **Closed — Flutter Web.** `D-022`, owner directive 2026-12-05 |
| `C-B05` | Legacy phone accounts | Design closed by Appendix E; see `BL-CONF-003` for the `D-010` wording fix |

`C-B04` (three planning systems) is **still OPEN** — no corpus file chooses between NX-01…NX-16, Phase 0–8, and Sprint 0–8.

### 21.2 Decision register alignment

**Ratified and now binding:** `D-019` (15 min access / 30-day rotating refresh — matches §8), `D-020` (English document set, Myanmar-first product), `D-022`, `D-023`.
**Still `PROPOSED`:** `D-014` (manual voucher settlement at launch), `D-016` (single VPS, blue/green), `D-017` (Cloudflare R2 presigned), `D-018` (hash match + classifier + human queue).
**Open and blocking submission:** `D-021` — Play Billing / StoreKit option A unless counsel approves B/C in writing. Must close before **G8**.

`D-023` adds two runtime providers absent from Rev C:

- `CRYPTO_PROVIDER=gcpkms` — wraps the DEK for the DSR export envelope only (`dsr.go`); no other data path. Service account: `roles/cloudkms.cryptoKeyEncrypterDecrypter` on one key resource, env `GCP_SERVICE_ACCOUNT_JSON`.
- `ATTESTATION_PROVIDER=playintegrity` — gates `GET /api/v1/radar` and `POST /api/v1/dating/swipe` on a fresh single-use nonce. Env `GOOGLE_SERVICE_ACCOUNT_JSON`. The `log` provider is rejected outside development, so **there is no production "attestation off" mode**; a failure is invisible to the user and surfaces as `403`. This makes Play Integrity launch-critical and contradicts 08 §3.3 — see `BL-CONF-001`.

### 21.3 Migration-numbering collision — P0

| Scheme | Files | Applied |
|---|---|---|
| **Repo (executed evidence)** | 17 files `001`…`017`, incl. `015_device_auth`, `016_email_recovery`, `017_ledger_posting` | only `001`–`016` locally; `017` unapplied |
| **Part 03 (schema of record)** | `012_ops_foundation`, `013_identity`, `014_market`, `015_ledger`, `016_social`, `017_dating`, `018_functions_triggers`, `019_rls_grants`; Part 11 adds `021` | none |

Same numbers, different contents, and Part 03 itself says numbering must be reconciled. Consequences:

1. `018_functions_triggers` **occupies the slot** Appendix E.3 reserved for `018_legacy_identity_bridge.sql`. The bridge migration is therefore **unnumbered until a real `ls` of `migrations/`** is taken; do not write `018`.
2. Part 03 must be renumbered in the same PR that adopts it as the schema of record.
3. `identity.schema_version` = **11** today; the corpus's canonical DDL assumes a different lineage.

### 21.4 OTP / SMS — every occurrence in the corpus, with its ruling

| Where | Occurrence | Ruling |
|---|---|---|
| 07 §3 | Cloudflare Access **email OTP** / Google SSO in front of `admin.<domain>` | **Staff plane only.** Keep Google SSO, **drop email OTP**; owner MFA stays TOTP (07 §4.1). No end-user OTP exists. |
| 07 §4.1, 08 §3.4 | Staff **TOTP** + 10 recovery codes | **Keep** — a staff factor, not a user channel |
| 01 §4 | "transactional email/**SMS** (Phase 2)" in the external-dependency list | **Delete SMS.** Email survives only as a magic-link target (Appendix E). |
| 15 §5 | "never ask for a password, OTP or full voucher code in chat" | Keep — support policy, not a system |

Confirmation from Part 05: REST auth is exactly `/auth/google`, `/auth/apple`, `/auth/refresh`, `/auth/logout`, `/auth/jwks.json`, `/auth/device/cancel-migration`. **No `auth/otp` route exists.** Appendix E stands unchanged.

### 21.5 Numeric targets — corpus values supersede §14

| Metric | Rev C §14 | Corpus | Adopted |
|---|---|---|---|
| API availability | — | 99.5% / 30 d (NFR-01, 10 §2) | 99.5% |
| GraphQL p95 (non-media) | ≤300 ms | <400 ms SLO; >600 ms for 10 m = SEV3 | <400 ms |
| Feed server p95 | ≤500 ms | ≤300 ms (NFR-02) | ≤300 ms |
| Auth p95 | — | ≤500 ms (NFR-03) | ≤500 ms |
| Chat delivery | ≤100 ms local echo | ≤800 ms to `sent` (06 §13); ≤2 s in-app (NFR-04); ≤3 s SLO (10 §2) | by layer, all three |
| Cold start | ≤2.5 s | ≤1.5 s first frame; ≤2.5 s cached feed (06 §13) | both |
| Crash-free sessions | ≥99.8% | ≥99.8%, halt floor 99.5% (NFR-05) | ≥99.8% |
| RPO / RTO | — | ≤5 min / ≤60 min (NFR-07/08) | ≤5 min / ≤60 min |
| Upload success | — | ≥99% (NFR-09) | ≥99% |
| Moderation first response | — | P1 ≤4 h, P2 ≤24 h (NFR-10) | P1 ≤4 h |
| Deletion completion | ≤30 d | ≤30 d (NFR-11) | ≤30 d |
| APK size (arm64) | — | ≤30 MB (06 §13) | ≤30 MB |
| Scroll jank | 60 FPS | <1% frames >16 ms | <1% frames |

Any §14 figure not traceable to a corpus file is **withdrawn** rather than carried as folklore.

### 21.6 Facts accepted into the corpus state (§2)

- `identity.schema_version` = **11**; schemas `identity`, `social`, `dating`, `market`, `ledger` (+`ops` as a Part 03 proposal).
- Version matrix: Go **1.27.x** (CI pinned 1.27.1, gcc-14, ubuntu-24.04). **Prod host runs Go 1.22.2 — never build there**; cross-compile `CGO_ENABLED=0 GOOS=linux GOARCH=amd64`. Flutter CI 3.47.x / local 3.50.x. Node 22 LTS tooling only (dashboard is Dart per `D-022`). PostgreSQL 16 + PostGIS 3.4, Redis 7 AOF everysec, Nginx 1.24+, Ubuntu 24.04.
- DB roles `nexus_owner` / `nexus_app` / `nexus_moderator` / `nexus_social` / `nexus_dating` from `deploy/init-roles.sql`; migrations via `cmd/migrate`.
- Local test containers: `nexus-postgis` (`postgis/postgis:16-3.4`, host port 5434); Redis test DB 15.
- Android upload certificate `CN=Golden Goal, O=NEXUS, C=MM`, SHA-256 `76cefa0b…f689a79f`; CI fails closed on mismatch.
- Gates G0–G8 (13 §9) replace §13's outline: Foundations / Identity / Social / Chat / Business+money / Growth / Dating(flag) / Hardening / Launch, each with entry & exit criteria and an approver. Dating may sit behind a flag past G8 only with a written deferral in the G7 evidence file.
- Staged rollout per 13 §10.2: Play 5% → 25% → 100% (24 h observation each); iOS phased 1 d / 2 d / 5 d.

### 21.7 New defects found in the corpus itself

| ID | Sev | Defect |
|---|---|---|
| `BL-SEC-001` | **P0** | `00-INDEX` §3.1 publishes the production host as `root@149.28.136.202` with key `~/.ssh/id_nexus`. Rotate the key, move SSH behind a bastion/Cloudflare, and strip the literal from every copy of the guide. |
| `BL-CONF-001` | P1 | 08 §3.3 says attestation is "a risk signal, not a hard gate at launch"; `D-023` says production rejects the `log` provider and radar/dating return `403`. Resolve toward `D-023` or amend it in writing. |
| `BL-CONF-002` | P1 | `applicationId`: guide placeholder `mm.nexus.app` vs repo `mm.nexushub.nexus_app`. Repository wins; `GOOGLE_PLAY_PACKAGE_NAME` must match the Play Console app. **Irreversible after first upload.** |
| `BL-CONF-003` | P1 | `D-010` "one phone ↔ one account; 1 migration/30 days" presumes phone as an account key, but 08 §5 forbids phone plaintext and no permitted channel verifies a phone. Read as **device-key** binding (08 §3.3) and amend `D-010`'s wording. |
| `BL-CONF-004` | P2 | Part 03 introduces `ops` as a sixth schema via `012_ops_foundation`; the repo has no `ops` schema and `012` already means something else. |

### 21.8 What Rev D does not change

Invariants `INV-*`, identity ladder D-01/D-02 (phone = entry point and device hash; Google/Apple `sub` = owner proof), Appendix E stages M0–M5, and blockers `P0-A`…`P0-D` all stand.

`P0-C` is **reframed**: `D-014` makes manual voucher settlement the launch path, so the blocking unit is ledger `017` + voucher issuance + month-end close — **not** a PSP or coins-purchase UI. The PSP adapter is Phase 2.


## Appendix A — Baseline conformance checklist (PR)

```markdown
### Baseline conformance — NEXUS-BASELINE-v1.0 Rev C
- [ ] No INV (product/system/identity/location/offline) regressed
- [ ] Identity: device hash entry + provider key; no phone column/OTP path
- [ ] Logout vs sign-out-others vs delete vs QR-transfer match §8.3 exactly
- [ ] Cooldown blocks new accounts only; existing provider sign-in unaffected
- [ ] Premium: account-owned, server-verified receipt, UNIQUE(store, txn)
- [ ] Offline: local-first write + outbox + idempotent replay (0 duplicates)
- [ ] Location: no coordinates stored/returned; band + bearing only; toggle works
- [ ] No secret, token, device id, provider sub or PII in logs/evidence
- [ ] Migrations forward-only, tracked, single runner; 017 untouched
- [ ] Evidence file with SHA + real command output + CI run
- [ ] Conflict (C-*) reported, not silently resolved
- [ ] Rollback note for schema / auth / money
```

## Appendix B — Evidence & naming

```
evidence/<task-id>.md            # NX-01…NX-16, phase0-baseline, sprint-N
evidence/logs/<date>-<cmd>.log   # masked raw output
```

## Appendix C — Glossary

| Term | Meaning |
|---|---|
| R1 / R2 / R3 | source repo / spec repo / reports repo — never conflated |
| C1 / C2 | design corpus (2026-12) / production guide (R2) |
| `RV/IS/P/U/M/V` | runtime-verified / implemented-static / partial / unverified / missing / violated |
| G0–G8 | release gates (C2 Part 13) |
| NX-01…16 | remediation backlog for the as-built repo |
| F-1 | device login accepts `device_id` + phone with no proof |
| D-01…D-16 | new ratified design decisions |
| `C-B01`…`C-B05` | Rev C conflicts (platform resolved; legacy accounts planned in Appendix E; backend, dashboard, planning open) |
| Baseline | this document — what implementation is measured against |

## Appendix D — Conflict register detail

| ID | Conflict | Precisely what differs | Why it matters | Needed decision |
|---|---|---|---|---|
| `C-B02` | Backend language/runtime | **CLOSED — Go**: `D-001`, `D-004`, Part 04, R1 code. C1 §3.2 NestJS/TypeScript + Socket.IO + BullMQ superseded. | Blocks nothing now; `NX-03` scaffold targets Go. | Closed 2026-12-14 (§21.1) |
| `C-B03` | Dashboard | **CLOSED — Flutter Web** (`D-022`). React/TS/Vite superseded. | `NX-10` may start. | Closed 2026-12-14 (§21.1) |
| `C-B04` | Planning | NX-01…16 (remediate R1) / Phase 0–8 (program) / Sprint 0–8 (greenfield, 19 weeks) | Reporting and sequencing become incoherent if mixed. | PO selects one per track |
| `C-B05` | Legacy accounts | Old model keys accounts on phone; new model has no phone column and no migration path for existing users, their recovery, or their premium. | Abandoning phone keys without a migration plan would orphan real accounts. **Plan now defined: Appendix E (OTP/SMS-free).** | Owner: confirm the account census (0 vs N) |
| `C-B01` | Platform | **Closed**: Android first, iOS second. | — | — |


## Appendix E — Legacy phone-keyed account bridge (OTP/SMS-free)

**Closes:** `C-B05` / `BL-GAP-004` in design · **Status:** `PROPOSED` (class A) · **Execution:** pending an account census
**Hard constraint (D-02, restated):** no Phone OTP, no SMS, and **no typed one-time code in any channel** — at migration time or after. A one-time code delivered by email is still an OTP and is **prohibited**. Email is used only as the target of a **signed magic link** (possession proven by opening the link, not by typing digits).

### E.1 Why a bridge is needed at all

| Fact | Consequence |
|---|---|
| Old accounts are keyed on `users.phone`; there is **no** `auth_identities` row for them | `resolve_sign_in` case 1 fires → a returning user silently gets a **new guest** |
| Dropping `users.phone` destroys the only claimable key | The old `account_id` becomes **orphaned**, not deleted |
| Premium/store transactions reference the old account | Restore on the new account either duplicates or is rejected (`UNIQUE(store, txn)`) |
| Phone was **never** the real security anchor in R1 — `device_id` was (F-1) | Migration can be **device-anchored**, so phone numbers are not needed as credentials at all |

### E.2 The proof-of-ownership ladder (no codes)

| Rung | Proof | What it establishes | Explicitly not allowed |
|---|---|---|---|
| **P1 — Device continuity** | The device presents the **same device secret** it registered with (post-F-1: proof-of-possession + nonce, not a bare `device_id`) | "This is the phone that owned account X" | Bare `device_id` string (that is F-1); MAC/IMEI collection |
| **P2 — Provider attach** | User completes Google/Apple sign-in | Durable ownership key exists from now on | — |
| **P3 — Email magic link** | Signed, single-use, 15-min link sent to the **email already on file** for X; identity is the *link*, not a code | Mailbox possession | Typed email codes; email as a login key |
| **P4 — Support evidence** | Support verifies with evidence **the user holds**: store receipt / transaction id, a chat partner confirming an open thread, account-creation date + device model | Human adjudication, logged | "Answer your birthday" style weak knowledge questions |

| ID | Requirement |
|---|---|
| `BL-LGC-001` | The migration path MUST NOT create any new OTP/SMS surface: no `/auth/otp/*`, no SMS provider, no typed code anywhere — asserted by a CI/static check, not by inspection. |
| `BL-LGC-002` | A phone number may be used **only** as a server-side lookup hint that returns *masked* candidates; it is never a credential and never echoed back. |
| `BL-LGC-003` | The responses for "no such hint" and "candidate exists" MUST be indistinguishable (no account enumeration). |
| `BL-LGC-004` | P1 requires NX-02 (proof-of-possession) to be live first; a bare device id must never be accepted as migration proof. |
| `BL-LGC-005` | Premium is claimed **inside** this flow, never through Restore Purchases on a fresh account (`BL-PRM-004`). |

### E.3 Decision tree (run first)

| Branch | Condition | Action |
|---|---|---|
| **A — Clean cut** | Census shows **0 real accounts** (only seed/demo data: `009_seed_demo_data`) | No bridge. Contract step drops `users.phone` and demo rows; `C-B05` closes as "N/A — no production accounts". Cheapest and lowest risk. **Default until the census says otherwise.** |
| **B — Bridge** | Census shows **N > 0** real phone-keyed accounts | Execute M0–M5 below; timeline driven by N and by whether those users still hold their original device |

| ID | Requirement |
|---|---|
| `BL-LGC-010` | The census is a single read-only query (count of accounts with a non-empty `phone`, split by "has device binding" / "has email") — no PII leaves the DB; only counts are reported. |
| `BL-LGC-011` | Branch A may not be chosen on assumption; it needs the census output attached to the evidence file. |

### E.4 Branch B — migration stages

| Stage | Action | Guardrail |
|---|---|---|
| **M0 Freeze** | Snapshot `phone` → `legacy_identities (phone_hash, phone_last4, account_id, email_hash, created_at, state)`; **do not drop the column yet** (expand/contract, `BL-DB-021`) | Read-only copy; hashes only; no plaintext phone in the new table |
| **M1 Device bridge** | On first launch after upgrade, the client proves its existing device secret; server maps it to the old account, issues a session under that `account_id`, marks `legacy_unclaimed` | Requires NX-02; one account per device (`BL-DB-001`) |
| **M2 Provider attach** | Prompt (skippable once, repeated at 7 days): attach Google/Apple to make the account durable | Attach must not create a second account (`INV-ID-03`) |
| **M3 Fallback claim** | New-device users: "Restore my account" → phone **hint** → masked candidates → P3 magic link (if email on file) or P4 support evidence | Rate-limited; identical responses; every claim audited |
| **M4 Premium** | Inside the claim flow, rebind the store transaction to the claimed `account_id` | `UNIQUE(store, txn)` respected; if already bound elsewhere, stop and escalate — never merge |
| **M5 Contract** | After a defined window (proposed 6 months, owner-set), drop `users.phone`; retain `legacy_identities` hashed for support disputes (proposed 12 months, then aggregate) | Retention is a legal input (`BL-GAP-005`) |

| ID | Requirement |
|---|---|
| `BL-LGC-020` | Any user reaching `legacy_unclaimed` sees an explicit banner until they attach a provider — never a silent state. |
| `BL-LGC-021` | A claimed account keeps its `account_id`, its data and its entitlement; the claim MUST NOT copy data into a new account. |
| `BL-LGC-022` | Multiple accounts matching one phone hint must be presented **masked** (e.g. display name + creation month), and only P1/P3/P4 may disambiguate. |
| `BL-LGC-023` | Cooldown must not trap a legacy user: if the device's old account is deleted mid-migration, the claim path is still offered. |

### E.5 Acceptance tests (must exist before M5)

| # | Test | Expected |
|---|---|---|
| 1 | Existing device, old account, post-upgrade launch | Same `account_id`, same posts/chats, banner shown |
| 2 | Same user, new device, no email on file | P4 path offered; no data leaked before proof |
| 3 | Phone hint with no matching account | Response identical to test 2 |
| 4 | Phone shared by two accounts (family phone) | Masked candidates; P1 resolves; no disclosure |
| 5 | Attempt to claim with a bare `device_id` | 401 (F-1 closed) |
| 6 | Typed email code attempt | No such endpoint exists (404) |
| 7 | Premium rebind when the txn is already on another account | Rejected + escalated; no merge |
| 8 | Claim replay (same magic link twice) | Second use rejected |
| 9 | Account deleted mid-claim | No binding leak; cooldown applies to new accounts only |
| 10 | Static/CI check | Zero SMS SDK, zero `/auth/otp/*`, zero typed-code screens |

### E.6 What this appendix does **not** decide

| Item | Owner |
|---|---|
| Whether real accounts exist (census) | Owner |
| Claim window before the column is dropped (6 months is a proposal) | Owner + legal |
| Whether P3 (magic link) is enabled at all, or P1 + P4 only | Owner + security |
| Retention of `legacy_identities` after contract | Legal (`BL-GAP-005`) |

---

**Next:** `NEXUS-BASELINE-v1.1` after (a) `C-B04` planning-system choice, (b) the account census for `C-B05`, (c) `D-021` store-billing ruling before G8, (d) §20.2 signatures, (e) NX-06 measured evidence. Rev D is the corpus-complete baseline: no further corpus re-grounding is needed unless a new file set is supplied.
