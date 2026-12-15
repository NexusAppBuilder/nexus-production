# 04 — Security & Privacy

**Rule ID:** `SEC` · **Version:** 0.3 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15 · **Accountable roles:** security lead + product owner

---

## 1. Purpose

Protect users, accounts, business data and the platform itself — by design, not by patches — and keep the privacy promises the product has already made to its users.

## 2. Scope

Authentication and authorization, user data handling, privacy defaults, API and database security, encryption and key management, device attestation, location privacy, payments and ledger integrity, secrets and credentials, security testing, monitoring and incident response.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | Security controls are designed to be cheap on the hot path (local verification, short-lived tokens, cached decisions) — never skipped for speed |
| Android + iOS | Platform-native secure storage, attestation and sign-in requirements are honored on both |
| Global Grade | Data classification, minimization and auditability that survive a compliance review |
| Staged Production | Rollout can pause on a security signal without a code change |
| Feature preservation | A security fix must not silently remove an approved capability; it is fixed or the trade-off is decided |

## 4. Core Principles

1. **Secure by design.** Controls exist in the design, not in a later hardening sprint.
2. **Least privilege everywhere** — tokens, roles, service accounts, database roles, file access.
3. **Minimize at write time.** Data that is never stored cannot leak.
4. **Server decides.** No security decision is trusted to the client.
5. **Verify identity, not claims.** Ownership requires proof from a verified provider, not a device identifier.
6. **Keys are the crown jewels.** Rotation and separation are designed before launch.
7. **Deny by default**, allow by enumeration.
8. **Privacy is a product promise**, and promises are enforced in code, not in copy.

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `SEC-01` | Authentication **MUST** rely on verified provider identities; a device identifier **MUST NOT** be accepted as ownership proof. |
| `SEC-02` | Removed authentication channels **MUST** stay removed: no OTP or SMS authentication path, no typed-code fallback, and the removed endpoints **MUST** return not-found. |
| `SEC-03` | Tokens **MUST** be short-lived with rotation; refresh reuse **MUST** revoke the whole token family. |
| `SEC-04` | Authorization **MUST** be enforced server-side per resource and per operation; ownership checks are part of the query, not a post-fetch comparison. |
| `SEC-05` | Sensitive values **MUST** be stored as keyed hashes or encrypted at rest, with the pepper/key outside the repository. |
| `SEC-06` | Plaintext personal identifiers that the product does not need (phone numbers, raw coordinates, raw device IDs) **MUST NOT** be stored. |
| `SEC-07` | Every API **MUST** have: authentication, rate limiting, input validation, output minimization, and a defined error shape. |
| `SEC-08` | Database access **MUST** use per-service roles with least privilege; migrations and money operations **MUST** use separate, narrower credentials. |
| `SEC-09` | Money **MUST** move only through balanced, server-side, idempotent postings; no client-supplied amount or balance is trusted. |
| `SEC-10` | Entitlements (premium, verification, boosts) **MUST** be tied to the account and verified server-side against a store receipt. |
| `SEC-11` | Encryption keys **MUST** be inventoried (purpose, owner, rotation, storage) before launch, and **MUST NOT** appear in code, env files committed to the repository, logs, or chat. |
| `SEC-12` | Device attestation **MUST** be handled as an explicit, recorded risk decision: whether it is a signal or a gate, its blast radius, and its failure behavior. A gate with no off-switch is a product decision, not an engineering default. |
| `SEC-13` | Location **MUST** follow the approved privacy model: raw device coordinates stay in memory, only coarse cells/bands/bearings are persisted or returned, and the location module **MUST** be isolated so disabling discovery stops all location collection. |
| `SEC-14` | Logs **MUST NOT** contain tokens, keys, raw device identifiers, provider subjects, message content, raw IPs, or coordinates. |
| `SEC-15` | Abuse and moderation records **MUST** be pseudonymous, time-bounded, and separated from account data as decided. |
| `SEC-16` | Secrets **MUST** live in a secret manager or a local untracked file with restrictive permissions; a leak triggers rotation, not deletion of evidence. |
| `SEC-17` | Security testing **MUST** exist before release: authz matrix tests, injection/upload abuse tests, dependency and secret scanning, and an independent assessment for the first public release. |
| `SEC-18` | Monitoring **MUST** detect authentication anomalies, money anomalies, and ledger imbalance; any imbalance is a top-severity incident. |
| `SEC-19` | An incident **MUST** have a written path: detect → contain → rotate → notify → postmortem → regression test. |
| `SEC-20` | Privacy behavior described to users **MUST** match implemented behavior; a mismatch blocks release. |

## 6. Implementation Guidance

- Write a one-page **threat model** per surface (auth, media, chat, location, money, admin) using STRIDE, with the control and the test for each threat.
- Keep a **data classification table**: secret / sensitive / content / financial / operational / analytics — with storage, access, retention, and deletion path for each class.
- Treat the identity model as three separate layers (device binding, provider identity, account) and never collapse them.
- Attestation: define nonce handling, single-use semantics, failure UX, and whether failure blocks a feature — and record it as a decision.
- Location: define the cell size, jitter, coarsening, retention, and the exact fields returned to clients; verify no precise field can be reconstructed by repeated queries.
- Money: separate the write path from the read path; every posting has an idempotency key and a request ID; reconciliation runs daily.
- Keys: one key per purpose, documented rotation, and a rehearsed rotation drill before launch.
- Secrets: scanning in CI; a finding fails the build; history that contains a secret is rotated, not rewritten silently.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| Threat model per surface | table: threat → control → test |
| Authorization matrix tests | pass/fail per actor × operation |
| Auth negative tests | replay, expired, revoked, wrong-audience, tampered |
| Data classification | table with retention + deletion path |
| Key inventory | purpose, storage, rotation, owner |
| Secret scan | CI output, clean |
| Money invariants | balanced postings, idempotency, double-spend test |
| Location privacy test | repeated queries cannot resolve position |
| Attestation decision record | signal vs gate, blast radius, failure behavior |
| Incident drill | record of the drill and findings |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `SEC-P1` | Reintroducing a removed authentication channel (OTP, SMS, typed codes) in any form |
| `SEC-P2` | Trusting a client-provided identity, tier, amount, balance, or coordinate |
| `SEC-P3` | Storing raw coordinates, raw device identifiers, or plaintext phone/email where not required |
| `SEC-P4` | Committing secrets, keys, tokens, or environment files |
| `SEC-P5` | Adding an attestation gate without a written blast-radius decision |
| `SEC-P6` | Widening a database role to make a query work |
| `SEC-P7` | Logging request bodies that may contain content or credentials |
| `SEC-P8` | Disabling a security test to make a release |

## 9. Source References

Owner corpus: Identity v1.2 (identity, sessions, cooldown, abuse logging, no OTP/SMS); Identity Detailed Technical Summary (QR transfer, premium entitlement, guest limits); Location / Nearby (A1–A3 privacy model); Abuse & Offline-First (pseudonymous logging, retention); Building Documents v1.0 (`D-09`–`D-12` lifecycle). Program corpus: R2 numbered guide part 08, and `NEXUS-BASELINE-v2.0` Rev A `C-06` (attestation conflict — closed by `[O]-04`/`[O]-05`; `rules/OWNER-DECISIONS.md`); App Attest approved as iOS attestation provider alongside Play Integrity (risk-signal policy only, not a hard gate — `RD-030`).

## 10. Approval & Change Control

Weakening any `SEC` rule requires a written owner decision naming the risk accepted. Key inventory and threat model are reviewed at every gate that touches auth, money, or location.

Change log: `0.2` — §9 source reference updated: `C-06` closed by `[O]-04`/`[O]-05`; App Attest provider `PENDING` (`O-16`) (`rules/OWNER-DECISIONS.md`, 2026-12-15). `0.3` — §9: App Attest approved as iOS provider alongside Play Integrity (`RD-030`).
