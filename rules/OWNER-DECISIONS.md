# NEXUS — Owner Decisions Register (non-archived)

**Document ID:** `NEXUS-OWNER-DECISIONS-v1` · **Date opened:** 2026-12-15 · **Status:** `APPROVED` — opened on owner instruction 2026-12-15; each row carries its own state
**Authority:** owner written decisions are the highest precedence layer (`rules/OWNER-DECISIONS.md` RD-026; `rules/RULES.md` §3).
**Maintenance:** append-only. A decision is never silently edited or deleted; a superseded decision is recorded as superseded (`REPO-14`). Archived files under `Baseline/[H]/` remain `[H]` and are cited for provenance only. Decision states use the canonical vocabulary of `RULES.md` §4 (`APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`).

---

## 1. Decision register

| ID | Statement | State | Owner | Date | Rationale | Source |
|---|---|---|---|---|---|---|
| `RD-025` | Owner confirms the archived RevC.2 §1A owner decisions `[O]-01`…`[O]-11` as in force and orders them copied forward into this non-archived register; the archived file remains `[H]`. | `APPROVED` | KOMAW / Owner | 2026-12-15 | `GOV-04`: quoting an archived `[H]` file is not a live decision record; `GOV-02` requires ID, statement, state, owner, date, rationale and source in a non-archived register. | Owner instruction 2026-12-15 (chat); `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:61–86` |
| `[O]-01` | Stack (`C-01`): **Go + GraphQL BFF + Flutter Web dashboard + GCP KMS**. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Closes `C-01`; selected over the competing stack candidates. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:65` (copied forward by RD-025) |
| `[O]-02` | Personal Profile Location (`C-02` part): **township-only** — persistent precise coordinates are not stored. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Personal profile location remains township-only; separate from Nearby Discovery (`[O]-08`, `RevC.2:79`). | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:66,79` (copied forward by RD-025) |
| `[O]-03` | Platform (`C-03`): **Android + iOS, Global**; Android ships first. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Closes `C-03`; both platforms in scope. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:67` (copied forward by RD-025) |
| `[O]-04` | Attestation (`C-06`): **risk signal** — not a hard gate. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Closes `C-06`; only the automatic account-creation hard gate is removed; GCP KMS and Play Integrity continue (`RevC.2:81`). App Attest as provider remains `[Q]` (`O-16`, `RevC.2:85`). | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:68,81,85–86` (copied forward by RD-025) |
| `[O]-05` | `RD-023` hard-gate clause: **superseded** as clarified in `RevC.2:81`. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Only the clause that automatically blocks new account creation on attestation failure is superseded; Play Integrity and GCP KMS are retained; the superseded decision is recorded, not deleted (`REPO-14`, `RevC.2:86`). | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:69,81,86` (copied forward by RD-025) |
| `[O]-06` | ID namespace (`C-08`): **`RD-` prefix**. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Closes `C-08`; legacy `D-0xx` IDs are aliases as recorded. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:70` (copied forward by RD-025) |
| `[O]-07` | Store payments (`RD-021`): remains **`OPEN`**. | `APPROVED` | KOMAW / Owner | 2026-12-15 | `RD-021` stays `OPEN`; blocks G8 and store submissions; no decision is silently closed. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:71` (copied forward by RD-025) |
| `[O]-08` | Nearby Discovery (`O-12`, `C-02`): **retained** — A1–A3 (`INV-18…25`) binding. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Nearby Discovery is a separate module: geohash-7 (153 m) + jitter 200–500 m + `ST_SnapToGrid` + band/bearing only to client; raw GPS is memory-only and never reaches the DB; personal profile remains township-only (`[O]-02`) (`RevC.2:79`). | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:72,79` (copied forward by RD-025) |
| `[O]-09` | Session policy (`O-13`): access **15 min** / refresh **30 days** / idle **30 days** / absolute cap **90 days**; single-use rotation; reuse → family revoke + user notified; sign-out-others → session revoke + `resume_allowed=false`. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Detailed session table at `RevC.2:194–202`; `[P]` items (JWT EdDSA, opaque 32-byte refresh store, `sid` denylist) are explicitly **not** approved (`RevC.2:204`). Answers `O-13`. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:73,194–204` (copied forward by RD-025) |
| `[O]-10` | NFR + RTO/RPO (`O-14`, `C-04`): §10A table — GraphQL p95 ≤ 300 ms, auth p95 ≤ 500 ms, availability 99.5 %, feed p95 ≤ 300 ms, cold start ≤ 1.5 / 2.5 s, 60 FPS jank < 1 %, crash-free ≥ 99.8 % (halt floor 99.5 %), APK ≤ 30 MB, RPO ≤ 5 min, RTO ≤ 60 min, etc. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Targets, not measurements: a PASS requires an artifact (`PERF-15`, `RevC.2:320`); answers `O-14`/`C-04`. `CONSOLIDATED-BUILD.md:403` (RTO ≤ 4 h / RPO ≤ 1 h) is superseded. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:74,318–342` (copied forward by RD-025) |
| `[O]-11` | Host region (`O-9`): **Singapore (`asia-southeast1`)**; Bangkok (`asia-southeast3`) may be evaluated later as a latency option. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Not a data-residency promise; recheck under Myanmar Cybersecurity Law if requirements change (`LEG-02`, `RevC.2:83`). Answers `O-9`. | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:75,83` (copied forward by RD-025) |
| `RD-026` | Precedence confirmed as the owner-stated five-layer order: **Owner written decision > Owner corpus > program rules 00–06 (`PROPOSED`) > R2 technical proposals > repository code (evidence only)**. `00` and `RULES.md` §3 are corrected to this order; the `NEXUS baseline v2.0` layer is removed (no live layer-3 file, `BL-GAP-021`). | `APPROVED` | KOMAW / Owner | 2026-12-15 | Owner-stated order (2026-12-15) settles `BL-GAP-022`: corpus outranks program rules and code is evidence only; the former six-layer text placed program rules above the corpus. | Owner instruction 2026-12-15 (chat); `rules/NEXUS-RULES-APPENDIX-MAP.md` §7.3; `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md:14` |
| `RD-027` | Scope ruling: ledger, points, vouchers, boosts, business posts and marketplace (Rev 4 §6 and the `market` domain) are **held — excluded from v1** and are not carried into the corrected Rev 5. | `APPROVED` | KOMAW / Owner | 2026-12-15 | These domains are not in the tracked owner corpus; corpus `CONSOLIDATED-BUILD.md:67` lists Marketplace and in-app payment wallet under **Won't have (v1)**. Premium (corpus entitlement, `IDENTITY-TECH-SUMMARY.md:361–439`) is unaffected. | Owner answer 2026-12-15 (scope ruling); `Baseline/CONSOLIDATED-BUILD.md:67`; `rules/REV5-RE-DERIVATION-DRAFT.md` §A4–§A5 |
| `RD-028` | Email-OTP recovery is **excluded entirely (REMOVED)**, together with phone OTP/SMS; no OTP fallback; removed endpoints return not-found. | `APPROVED` | KOMAW / Owner | 2026-12-15 | Owner ruling 2026-12-15 removes email-OTP recovery entirely; phone OTP/SMS removal is corpus-grounded (`IDENTITY-DESIGN-GUIDE-v1.2.md:3,65–78`); canonical `SEC-02` stands. Closes the prior `OPEN-RECORD`. | Owner instruction 2026-12-15 (chat + ruling); `rules/04-security-privacy.md` `SEC-02`; `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:3,65–78,151` |
| `RD-029` | O-5 Location residual: band count **5** and jitter **200–500 m** are taken from corpus `LOCATION-NEARBY.md:76–78`; jitter period is decided as **1 week** (deterministic weekly jitter per user). | `APPROVED` | KOMAW / Owner | 2026-12-15 | Corpus §2.5 states deterministic weekly jitter (`:78`); resolves the line 231 question (1 week vs 1 day). Remaining Location §8 items stay open below. | Owner answer 2026-12-15 (jitter ruling); `Baseline/LOCATION-NEARBY.md:76–78,231`; `[O]-08` (`RevC.2:72,79`) |

---

## 2. Remaining open items (no decision yet — recorded, not decided)

| Item | Source-qualified reference | State | Note / next |
|---|---|---|---|
| `O-13` refresh TTL | `RevC.2 §12:374` | **Resolved by `[O]-09`** | Refresh TTL = 30 days (`RevC.2:73,198`); no longer open once `[O]-09` is copied forward. |
| App Attest provider | `RevC.2 §12:377` (`O-16`); `RevC.2:85` | `PENDING` (`[Q]`) | `[O]-04` approves risk-signal policy only; provider not confirmed. |
| Gate names / numeric thresholds | `rules/00-program-index.md:112` (`O-6`, rules 00) | `PENDING` | Gate names remain `O-6`; numeric NFR targets are `[O]-10` (targets, not measurements). |
| Store payments | `RevC.2 §12:367` (`O-6`, RevC.2 §12); legacy `RD-021` | `OPEN` (`[O]-07`) | Blocks G8 and store submissions; no purchase UI. |
| Tests T-21…T-35 | `RevC.2 §12:368,376` (`O-7`, `O-15`); `IDENTITY-TECH-SUMMARY.md:533` | `[GAP]` | Content absent from tracked `IDENTITY-DESIGN-GUIDE-v1.2.md:128–153` (T-1…T-20 only); do not invent (`REL-14`). |
| "Max 10 sessions" | `Baseline/LOCATION-NEARBY.md:140` | `PROPOSED` (`[P]`) | Not in any owner decision; remains a technical proposal, not an approved requirement. |
| O-5 residual: H3 migration trigger | `Baseline/LOCATION-NEARBY.md:230` | `PENDING` | Owner; Phase 1 geohash stated in corpus. |
| O-5 residual: background location | `Baseline/LOCATION-NEARBY.md:232` | `PENDING` | Owner; corpus recommends not using background location at launch. |
| O-5 residual: P2P throughput claim | `Baseline/LOCATION-NEARBY.md:234` | `PENDING` | Owner / marketing wording. |
| O-5 residual: transfer history | `Baseline/LOCATION-NEARBY.md:235` | `PENDING` | Owner; storage tradeoff (metadata exposure). |
| O-5 residual: Radar visibility for Social users | `Baseline/LOCATION-NEARBY.md:236` | `PENDING` | Owner; placement under Profile only vs Discover. |
| `O-1` Premium restore ↔ phone transfer | `RevC.2 §12:362` | `PENDING` (`[Q]`) | Product; corpus restore flow `IDENTITY-TECH-SUMMARY.md:417–439`. |
| `O-2` / `O-4` purge periods, evidence retention, `D-09`/`D-11` | `RevC.2 §12:363,365`; `CONSOLIDATED-BUILD.md:21,23,244–254` | `PENDING` (`[Q]`) Legal | Purge/retention numbers remain proposed, not approved. |
| `O-3` cooldown on provider identity (`D-12`) | `RevC.2 §12:364` | `OPEN` / `PENDING` | Owner; after ~1 month abuse data. |
| `O-10` iOS sequencing | `RevC.2 §12:371` | `PENDING` (`[Q]`) | Scope fixed by `[O]-03`; timing/plan open. |
| `O-11` `applicationId` ↔ Play Console | `RevC.2 §12:372`; `RevC.2 §12A` `APK-02` | `PENDING` (`[Q]`) | Before first Play upload; Play Console app creation / APK-AAB upload prohibited until decided. |
| `O-17` / `LEG-01`–`LEG-03` | `RevC.2 §12:378`; `RevC.2 §9A` | `PENDING` (`[Q]`) counsel | Cybersecurity Law registration and localisation watch; `LEG-02` recheck. |
| Consolidated `O-3`, `O-5`, `O-6`, `O-7`…`O-11` | `CONSOLIDATED-BUILD.md:423–431` | `PENDING` (`[Q]`) | Grace period, Drive scope cost, CloudKit cost, Android/iOS ratio, Premium pricing, dating opener/dormant, pepper rotation, skill confirmation. |
| `D-1…D-3` (Rev 4 §19.2) | `NEXUS-BASELINE-v1.0.md` §19.2; §4.2 F-1 | `OPEN` | F-1 device-login design; code-level remediation. |
| `BL-GAP-021` | no live layer-3 file | `[GAP]` | Owner to name the file or declare the layer empty; removed from precedence by `RD-026`. |
| `BL-GAP-022` / `MAP-C17` | `rules/00-program-index.md:6`; `rules/RULES.md` §3; preflight formats | **Precedence part resolved by `RD-026`** | Precedence fix committed with `RD-026`; preflight-block format difference (`MAP-C17`) still a program item. |
| Other draft A4 items | `rules/REV5-RE-DERIVATION-DRAFT.md` §A4 | as listed there | Full source-qualified list retained in the draft. |

---

## 3. Change log

| Version | Date | Change |
|---|---|---|
| `v1` | 2026-12-15 | Register opened on owner instruction; `[O]-01`…`[O]-11` confirmed and copied forward from archived RevC.2 §1A under `RD-025`; added `RD-026` precedence, `RD-027` scope hold, `RD-028` email-OTP removal, `RD-029` jitter period; remaining `[Q]`/`[GAP]` recorded as open. |
