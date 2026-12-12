# NEXUS — SECURITY AND COMPLIANCE

- **Date:** 2026-12-12 · **Code baseline:** `79d6808` (112 tracked files); this document describes
  that code only. The v4 document set is committed at `d23dd8f` (parent `79d6808`; current local
  `main` HEAD; not pushed); the v6 edits to this document are **uncommitted**. · **Scope:** controls
  that exist, gaps, and the standards to be assessed against. This is not a penetration test and not
  a certification.
- **Status legend:** VERIFIED · PARTIALLY VERIFIED · NOT VERIFIED · BLOCKED · PROPOSED.

## 0. Audit scope and operating constraints

- The review was **read-only** and used **no production access**. This is a constraint on the audit,
  not a security control of the repository, so it is not counted in §1.
- No credentials, tokens, DSNs, or PII are reproduced in this document.

## 1. Verified controls (evidence at `79d6808`)

| Control | Status | Evidence |
|---|---|---|
| Secrets only from environment; missing/placeholder aborts boot | VERIFIED | `internal/config/config.go`; Phase 1 boot-failure output |
| JWT secret minimum 32 characters | VERIFIED | `config.go:82-83` |
| `CHANGE_ME` placeholders rejected (DSN, JWT) | VERIFIED | `config.go:72-84` |
| No high-signal secrets in history (gitleaks full history) | VERIFIED | CI run 48992174636, security job |
| Only `INTERNET` permission on Android | VERIFIED | `AndroidManifest.xml:4` |
| Token storage behind an abstraction; Keystore implementation | PARTIALLY VERIFIED | code present; not device-tested |
| Migration files checksummed and forward-only | PARTIALLY VERIFIED | `cmd/migrate`; no concurrent lock (B-01) |
| DB roles separate app/dating/social/moderator | VERIFIED (definition) | `deploy/init-roles.sql`; passwords are `CHANGE_ME` placeholders |
| Server-authoritative intent documented | PARTIALLY VERIFIED | comment in `env.dart`; no server auth code yet |

## 2. Missing or unverified controls

| Area | Status | Gap |
|---|---|---|
| Authentication / session issuance | NOT VERIFIED | no identity code; refresh endpoint is a stub |
| Authorization (object-level, IDOR) | NOT VERIFIED | no policy layer, no RLS |
| TLS termination / HTTPS enforcement | NOT VERIFIED | no edge config; prod `API_BASE` accepts `http://` (A-02) |
| Rate limiting / abuse controls | NOT VERIFIED | none |
| Request validation / payload limits | NOT VERIFIED | probes only |
| Security headers / CORS | NOT VERIFIED | none |
| Certificate pinning | NOT VERIFIED | none |
| Root/jailbreak or tamper detection | NOT VERIFIED | Play Integrity / App Attest absent |
| PII in logs | PARTIALLY VERIFIED | current logs carry env/addr only; no request logging yet |
| Data retention / deletion / export (DSAR) | NOT VERIFIED | no schema, no endpoints |
| Backup / restore verification | NOT VERIFIED | no drill |
| Monitoring / alerts / on-call | NOT VERIFIED | none |
| Incident response runbook | NOT VERIFIED | none |
| Dependency vulnerability policy | PARTIALLY VERIFIED | govulncheck + dependency-review; no Dart audit gate, no SBOM |
| Supply-chain pinning | NOT VERIFIED | actions by tag; gitleaks archive no checksum (C-01/C-02) |
| Mobile release signing | NOT VERIFIED | debug key on Android; no iOS signing |

## 3. Platform security mapping

| Concern | Android | iOS |
|---|---|---|
| Secret storage | Keystore via `flutter_secure_storage` v11 (code) | Keychain — **not implemented**; `IOSOptions` accessibility undecided |
| Integrity | Play Integrity — **not implemented** (D-023) | App Attest — **proposed** |
| Push | FCM — **not implemented** | APNs — **not implemented** |
| Transport | cleartext blocked by targetSdk 35, no dev config yet (A-01); prod HTTPS not enforced (A-02) | ATS; no `Info.plist` policy; dev `http://` needs an explicit local exception |
| Backup | `allowBackup` not declared (A-04) | iCloud backup of Keychain items needs a decision |
| Store rules | Play data safety, account deletion | App Store 5.1.1(v) account deletion, 4.8 Sign in with Apple when third-party sign-in is offered, 3.1.1 IAP for digital goods, privacy manifest |

## 4. Standards to assess against

| Standard | Applies to | Status |
|---|---|---|
| OWASP MASVS (8 categories) | Mobile, both platforms | **PROPOSED** — no assessment started |
| OWASP ASVS | Go backend | **PROPOSED** |
| OWASP API Security Top 10 | GraphQL/REST surface | **PROPOSED** |
| GDPR / regional privacy law | Global markets | **BLOCKED** until market list and legal input |
| PCI-DSS scope minimization | Payments | **BLOCKED** (D-021 open); use a PSP to avoid card data |
| Store payment policy | Android + iOS | **BLOCKED** (D-021) |
| Age assurance for dating | Both stores | **PROPOSED**; G6 staffing gate |

### MASVS mapping (proposal)

| Category | Current position |
|---|---|
| MASVS-STORAGE | token abstraction exists; Keystore unverified; Keychain absent |
| MASVS-CRYPTO | no app-level crypto beyond the storage plugin; JWT integrity is server-side |
| MASVS-AUTH | no authentication implemented |
| MASVS-NETWORK | cleartext dev issue; no pinning; no HTTPS enforcement |
| MASVS-PLATFORM | IPC/deep links not implemented; no exposure yet |
| MASVS-CODE | analyzer clean; no SAST/SBOM gate |
| MASVS-RESILIENCE | no integrity or tamper detection |
| MASVS-PRIVACY | no retention/deletion/telemetry policy |

## 5. Payments and tax (per-country rule)

- Do **not** implement one global payment/tax rule. Launch-country providers, currency (ISO 4217),
  tax, refunds, subscriptions, and compliance are configured per market, as the owner brief states.
- Digital goods on mobile must use the platform billing system where store rules require it; physical
  goods/services may use a PSP. The split is a product decision (D-021).
- Card data must not enter NEXUS servers; a PSP tokenizes it. PCI scope stays minimal.
- Tax calculation and invoicing need local counsel before the first paid market.

## 6. Privacy and data protection

- Data inventory, retention schedule, deletion/export paths, and lawful-basis mapping do not exist.
- Township-level privacy (INV-08) is a Myanmar-first product rule; global markets need their own
  privacy copy and data-residency decision.
- Dating data is sensitive: 18+ attestation, isolation from social reports, and moderation coverage
  are prerequisites (G6), not afterthoughts.
- Telemetry must be opt-in where law requires it; no ad IDs are requested today (verified).

## 7. Top risks

| # | Risk | Severity | Mitigation |
|---|---|---|---|
| 1 | Prod build accepts `http://` API base | High | enforce `https://` in `AppEnv`; test |
| 2 | No authentication yet but BFF is deployable | High | keep probes-only deployment; land auth before exposure |
| 3 | Debug signing / no iOS signing | High | provisioning plan (I3) |
| 4 | D-021 payments unresolved | High (release) | decide before store submission |
| 5 | No backup/restore evidence | High (G0) | drill with row counts |
| 6 | Supply chain (tags, unchecked binary) | Medium | pin SHAs; checksum download |
| 7 | Cleartext dev traffic on Android blocked at runtime | Medium | debug-only network-security config |
| 8 | Dating review risk | Medium | age gate, moderation, reporting before exposure |

**Verdict:** the repository has a clean secret baseline and a sensible fail-fast config, but there
is **no security certification** and no authentication. Any "secure" claim today would be
unsupported.
