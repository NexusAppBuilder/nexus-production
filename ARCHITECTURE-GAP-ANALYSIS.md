# ARCHITECTURE GAP ANALYSIS — NEXUS (Phase 0)

**Date:** 2026-12-12 · **Source:** `nexus-production` @ `c23120fae144921ec840603b4bcee31305e497f0`
**Method:** prototype screen sections counted from `nexus-social-shell-v16.html`; implementation
presence checked against the repository (`0` `.dart` files, `0` `.go` files). Severity reflects
build priority, not product value.

**Measured screen sections: 21.** `PROJECT-CONTEXT.md` says "22 screens" (**document claim,
unverified**). The 21 counted elements are `<section class="screen …">`; modal sheets
(`ageSheet`, `confirmSheet`, `cmSheet`) are overlays, not screens.

---

## 1. Prototype screen → implementation

| # | Screen (prototype id) | Implemented | Severity | Notes |
|---|---|---|---|---|
| 1 | `auth` (login) | none | P0 | Identity gate; Google/Apple only (no guest) |
| 2 | `register` | none | P0 | Onboarding incl. unique custom ID |
| 3 | `device-blocked` | none | P0 | One-device rule (INV-10) |
| 4 | `home` (feed) | none | P0 | For You / Nearby tabs (INV-04) |
| 5 | `chats` | none | P0 | Thread list |
| 6 | `chat` | none | P0 | Idempotent send, offline queue |
| 7 | `profile` | none | P0 | Own profile + settings entry |
| 8 | `discover` | none | P0 | Search/discovery |
| 9 | `settings` | none | P1 | Account, device, logout |
| 10 | `privacy` | none | P1 | Township-only privacy copy (INV-08) |
| 11 | `discover-nearby` | none | P1 | Nearby feed (business posts only here) |
| 12 | `business` | none | P1 | Business composer / points wallet (Tier 2) |
| 13 | `business-page` | none | P1 | Public business page |
| 14 | `business-claim` | none | P1 | Verification 10,000 MMK (INV-07) |
| 15 | `group` | none | P1 | Growth feature, free for both tiers (INV-09) |
| 16 | `device-migration` | none | P1 | 1/30 days + 24 h cancel (INV-10) |
| 17 | `localization` | none | P1 | Myanmar-first ARB (D-013) |
| 18 | `dating` | none | P2 | 18+; may stay behind flag past G8 (G6) |
| 19 | `dating-config` | none | P2 | 3 openers / 7-day dormancy, remote config (INV-11) |
| 20 | `moderation` | none | P2 | T&S surface; server-side intake is P1 at G2 |
| 21 | `infra-panel` | none | P2 | Owner diagnostics |

**Result: 0 / 21 implemented.** No Flutter project exists (`mobile/` and `apps/dashboard/` are empty).

---

## 2. Target architecture → present

| Component (approved target) | Present | Evidence |
|---|---|---|
| Flutter Android app (`apps/mobile`) | no | 0 `.dart`; no `pubspec.yaml` |
| Flutter Web dashboard (`apps/dashboard`, D-022) | no | empty dir |
| GraphQL BFF (`cmd/bff`) | no | `cmd/bff/` empty |
| Social service (`cmd/social`) | no | empty |
| Dating service (`cmd/dating`) | no | empty |
| Worker (`cmd/worker`) | no | empty |
| Migration runner (`cmd/migrate`) | no | empty |
| Seeds (`cmd/seed`) | no | empty |
| `contracts/` SDL | no | absent |
| Postgres schemas + migrations | no | 0 SQL files; `init-roles.sql` only (roles/grants) |
| Redis usage | no | no code |
| R2 presign/media pipeline | no | no code |
| Nginx + systemd deploy units | no | empty dirs |
| CI (G0 prerequisite) | no | no `.github/` |
| Evidence trail | no prior evidence | `evidence/` was empty |

---

## 3. Invariant coverage today

All twelve product invariants (INV-01…INV-12) and S-01…S-08 are **untestable** in this repository:
there is no code path, schema, or client to assert against. None is marked as covered. This is a
coverage gap, not a violation.

---

## 4. Gap summary

- Screens: **21/21 missing (100 % gap).**
- Services/binaries: **7/7 missing.**
- Clients: **2/2 missing** (mobile, dashboard).
- Data layer: **1 SQL file** (roles/grants), **0 migrations**, **0 tables.**
- Delivery: **0 CI workflows**, **0 compose files**, **0 scripts.**

The gap is total; Phase 1 must start from an empty implementation, not from a partial one.
