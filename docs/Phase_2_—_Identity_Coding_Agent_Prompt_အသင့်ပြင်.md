# Phase 2 — Identity: coding agent အတွက် အသင့်ပြင် prompt

> **⚠ Canonical alignment notice (2026-12-16):** ဤစာရွက်စာတမ်းသည် **technical guide proposal (precedence အလွှာ ၄ — `rules/RULES.md` §3၊ `RD-026`)** ဖြစ်သည်။ `PROMPT` အကွက်သည် guide set (`project-building/`) ကို အခြေခံထားပြီး canonical rules / owner decisions ကို ဦးစားပေးသည် —
>
> - **Precedence:** Owner ဆုံးဖြတ်ချက် (`rules/OWNER-DECISIONS.md`, `[O]-xx`/`RD-xxx`) > Owner corpus (`Baseline/`) > program rules (`rules/RULES.md` + `00`–`06`, `APPROVED`) > guide proposals (guide set + ဤစာရွက်စာတမ်း) > repository code (သက်သေသာ)။ *(rules program ကို `b08a5cb` တွင် working tree မှ ဖယ်ထားပြီး git history `b08a5cb^`/`aec8c9c` တွင်သာ ရှိသည် — `REPO-14`။)*
> - **States (`RULES.md` §4):** `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`။ Agent ကိုယ်တိုင် `PROPOSED` → `APPROVED` မမြှင့်နိုင် (`GOV-04`); artifact မရှိဘဲ PASS မရေးရ (`GOV-09`); `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`); ကွဲလွဲမှုတွေ့လျှင် record လုပ်ပြီး owner ကို မေးရ (`GOV-05`, `GOV-07`)။ `PASS`/`PARTIAL`/`OPEN` (evidence row) သည် guide-local evidence label သာ။
> - **Repo:** repository of record သည် `github.com/NexusAppBuilder/nexus-production` ဖြစ်သည် (မူရင်းစာတန်းပါ `github.com/cmasoftwarecom-cell/Nexus` သည် ဤ repo မဟုတ်ပါ — `docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md` တွင် မှတ်ထားသော provenance findings ကို ကြည့်ပါ)။
> - **Guide paths:** ဤ repo တွင် guide set သည် `project-building/` ၌ ရှိသည် (`docs/production-guide/` ၌ `README.md` သာ)။ `docs/production-guide/03-DATABASE.md` → `project-building/01-database/03-DATABASE.md`; `04-BACKEND.md` → `project-building/02-backend/04-BACKEND.md`; `05-API-CONTRACT.md` → `project-building/03-api-contract/05-API-CONTRACT.md`; `08-SECURITY-PRIVACY.md` → `project-building/04-security-privacy/08-SECURITY-PRIVACY.md`; `13-QA-RELEASE-GATES.md` → `project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md`; `AGENTS.md` → `project-building/AGENTS.md` (guide set အလွှာ ၄)။ Root `README.md` အရ `docs/production-guide/...` ရှိ evidence လမ်းကြောင်းများကို root `evidence/` ဟု ဖတ်ရသည် (ယခု `evidence/.gitkeep` သာ ရှိသည်)။
> - **Repo snapshot တွင် မတွေ့ရသည်များ (`[H]` unverified):** `scripts/preflight-phase2.sh`, `scripts/preflight.sh`, `docs/build-kit/CODING-AGENT-PLAYBOOK.md`, `docs/build-kit/PHASE-1-GUIDE.md`, `Makefile`, `backend/`, `.github/workflows/` — tracked tree တွင် မရှိပါ။ ထို script/လမ်းညွှန်များကို run ပြီး/ဖတ်ပြီးဟု မမှတ်ရ။
> - **Canonical session/token rules:** `[O]-09` (`APPROVED`) — access **15 min** / refresh **30 days** / idle **30 days** / absolute cap **90 days**; refresh single-use rotation; reuse → family revoke + user notified; sign-out-others → session revoke + `resume_allowed=false`။ Token internals (JWT EdDSA, opaque 32-byte refresh store, `sid` denylist) သည် `[P]` `PROPOSED` — approved မဟုတ်။ `RD-036` — active session အများဆုံး **10** ခု။ `SEC-02`/`RD-028` — phone OTP/SMS/email-OTP လုံးဝမရ; removed endpoints သည် not-found ပြန်ရမည်။
> - **Retention (`RD-043`, `APPROVED`):** personal-data purge T0 + 30 days, backup purge ≤ T0 + 35 days, `FIN-01` financial records 5 years (pseudonymous ID), `LEG-06` legal-hold suspension; **3-year tier မတည်ဆောက်ရ** (`O-17`/`LEG-01`–`LEG-03` counsel `PENDING`)။
> - **Gate/phase labels:** `G1` သည် guide-local working label ဖြစ်ပြီး `RD-037` ratified gate အမည်များ (Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout) နှင့် မရောရ။ "Phase 2 — Identity" လည်း guide-local label ဖြစ်သည် — `project-building/AGENTS.md` §14 တွင် identity သည် စာရင်း item 2 ဖြစ်ပြီး `docs/Phase_0_G0_—_ကုဒ်စတင်တည်ဆောက်ရန်_လမ်းညွှန်.md` က "Phase 1 (identity)" ဟု ခေါ်သည် — ကွာဟမှုကို record လုပ်ထားပြီး owner ဆုံးဖြတ်ချက် လိုသည် (`GOV-05`/`GOV-07`)။
> - **Recorded conflicts (မဖြေရှင်းရသေးပါ — owner decision လိုသည်):**
>   1. **Guest account / `POST /auth/guest`:** corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:33–45,72,86,118–124`) က `accounts`/`auth_identities`/`device_bindings`/`device_cooldowns` ဇယားများ၊ guest အကောင့်၊ guest ကန့်သတ်ချက်နှင့် `POST /auth/guest` ကို သတ်မှတ်သည်; guide set `project-building/AGENTS.md` §1 က "Google/Apple only (no guest)" ဟုဆိုသည်; `project-building/03-api-contract/05-API-CONTRACT.md` §4.1–4.6 တွင် `/auth/guest` endpoint မရှိပါ; `project-building/02-backend/04-BACKEND.md` §5 သည် OAuth → `status='pending'` onboarding ဖြစ်သည်။ ဤ prompt ၏ STEP 5 (GUEST ONBOARDING) သည် corpus အဘက်ကို ယူထားသည် — ဘယ်ဘက်ကို လိုက်နာမည်ကို owner မဆုံးဖြတ်ရပါ။
>   2. **Table names:** STEP 2 သည် guide set Part 03 §5 ၏ ဇယား ၉ ခု (`identity.users`, `oauth_identities`, `devices`, `device_migrations`, `sessions`, `user_settings`, `reserved_ids`, `staff`, `account_deletions`) ကို သုံးသည်; corpus က `accounts`, `auth_identities`, `device_bindings`, `sessions`, `device_cooldowns` ဇယားများကို သတ်မှတ်သည်။
>   3. **RLS/grants location:** Part 03 §5 `013` DDL တွင် RLS မပါ; RLS/policies/grants သည် §11 `019_rls_grants.sql` တွင် ရှိပြီး identity ဇယား ၅ ခု (`users`, `devices`, `sessions`, `user_settings`, `account_deletions`) ကိုသာ ဖုံးသည်။ STEP 2 ၏ "every table gets RLS ... in 013" နှင့် မတိုက်ဆိုင်ပါ။
>   4. **Tests:** ဤ prompt ၏ test ၁၄ ခုအမည်များသည် guide-local `PROPOSED` ဖြစ်သည်; corpus ၏ authoritative test matrix မှာ `T-1`…`T-20` (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:126–153`) ဖြစ်ပြီး `T-21`…`T-35` သည် `[GAP]` — မဖန်တီးရ (`REL-14`)။
>   5. **Rate limits:** Part 05 §10 = `auth/*` 10/min per IP hash, 429 + body `retryAfter` (`RATE_LIMITED`); Part 08 §3.4 = 10/min/IP, 60/h/IP; "per-device" နှင့် `Retry-After` header ကို guide set တွင် မသတ်မှတ်ပါ — STEP 8 သည် guide-local ထပ်တိုးချက် `PROPOSED`။
>   6. **Error codes:** Part 05 §4.1 (`DEVICE_BOUND`, `DEVICE_MIGRATION_LIMIT`) နှင့် §4.3 (`REFRESH_REUSE`) ကို ဖော်ပြသည်; §7 ဇယားတွင် `DEVICE_MIGRATION_LIMIT`, `RATE_LIMITED`, `UNAUTHENTICATED` စသည်သာ ပါပြီး `DEVICE_BOUND`/`REFRESH_REUSE` မပါ — "error code သုံးခုအတိအကျ" သည် guide-local ကျဉ်းမြောင်းချက် `PROPOSED`။

ဤဖိုင်သည် `CODING-AGENT-PLAYBOOK.md` ပါ Phase 2 ကို coding agent တစ်ခုအား တိုက်ရိုက် ခိုင်းနိုင်ရန်
အသင့်ပြင်ထားသော အစုံ ဖြစ်သည်။ အောက်ပါ "PROMPT" အကွက်ကို အတိအကျ ကူးထည့်ပါ။

> *(မှတ်ချက် — `CODING-AGENT-PLAYBOOK.md` / `docs/build-kit/` သည် ဤ repo snapshot တွင် tracked မဟုတ်ပါ — `[H]` unverified။)*

## ၁. မခိုင်းခင် စစ်ရန်

```bash
bash scripts/preflight-phase2.sh
```

`PREFLIGHT OK` မထွက်လျှင် Phase 2 ကို မစပါနှင့်။ လက်ရှိ repo တွင် `FAIL` ထွက်နေသည် —
G0 မပိတ်သေးသဖြင့် ဖြစ်သည်။ **ဤအခြေအနေတွင် agent ကို ခိုင်းလျှင် ကုဒ်မရေးဘဲ ရပ်ပြီး အစီရင်ခံရမည်** —
ထိုသို့ ရပ်ခြင်းသည် မှန်ကန်သော အပြုအမူ ဖြစ်သည်။

> **Canonical မှတ်ချက်:** `scripts/preflight-phase2.sh` သည် ဤ repo snapshot တွင် tracked မရှိပါ (`[H]` unverified) — guide set တွင် `scripts/preflight.sh` သာ ဖော်ပြသည် (`project-building/AGENTS.md` §6.6, `02-DEVELOPMENT.md` §9.6)။ "လက်ရှိ repo တွင် FAIL ထွက်နေသည်" ဆိုသောအချက်ကို ဤ repo ၌ run ပြီး မစစ်ဆေးနိုင်ပါ; G0 မပိတ်သေးခြင်းမှာ evidence record အရ သာ (`docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md`: row 1/2/4/5 provenance သာ; row 3/6 `OPEN`; row 7 `OPEN`/unverified; ဂိတ်မပိတ်)။ `evidence/G0.md` လမ်းကြောင်းသည် root `evidence/` (`README.md` အရ) ဖြစ်ပြီး ယခု `evidence/.gitkeep` သာ ရှိသည်။

| လိုအပ်ချက် | အခြေအနေ |
|---|---|
| G0 ပိတ်ပြီး (`evidence/G0.md` တွင် TODO မရှိ) | မဖြစ်သေး |
| `backend/go.mod`, `cmd/migrate`, migration 012 အလုပ် | မရှိသေး |
| `init-roles.sql`, dev stack healthy | မရှိသေး |
| branch `feat/auth-identity` | မဖန်တီးရသေး |

## ၂. ခိုင်းပုံ (အဆင့် ၅ ဆင့်)

1. `git switch -c feat/auth-identity` (main မှ)
2. `bash scripts/preflight-phase2.sh` → `PREFLIGHT OK`
3. agent ကို အောက်ပါ PROMPT ကူးထည့်
4. agent ၏ ပထမ output ("STEP 1 — plan") ကို လူက စစ်၊ မှန်မှ ဆက်ခိုင်း
5. ရလာသော PR ကို `CODING-AGENT-PLAYBOOK.md` §6 DoD ဖြင့် စစ်၊ `evidence/G1.md` ဖြည့်

## ၃. PROMPT (ကူးထည့်ရန်)

```text
ROLE
You are the implementation agent for NEXUS Phase 2 (identity and security).
Repository: github.com/NexusAppBuilder/nexus-production
Branch: feat/auth-identity (never commit to main)

AUTHORITY — read before writing anything
- project-building/01-database/03-DATABASE.md §5 (013_identity.sql is canonical: copy the DDL, do not redesign it)
- project-building/02-backend/04-BACKEND.md (auth service boundaries)
- project-building/03-api-contract/05-API-CONTRACT.md §4.1–4.6 (request/response/error shapes are frozen)
- project-building/04-security-privacy/08-SECURITY-PRIVACY.md (token handling, logging, deletion)
- project-building/AGENTS.md (guide-set operating rules; the cited docs/build-kit/CODING-AGENT-PLAYBOOK.md §2 "twelve rules" is not in this repo snapshot)
- project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md §9.1 row G1 (what "done" means)

STEP 0 — PREFLIGHT (blocking)
Run: bash scripts/preflight-phase2.sh
If it exits non-zero: STOP. Do not write code. Report the FAIL lines verbatim and
propose the smallest set of actions that would make them pass.

STEP 1 — PLAN (no code in this step)
Before editing, output:
  (a) one sentence: the goal of this phase;
  (b) the files you will create or change, grouped as migration / domain / transport / tests;
  (c) the tables, endpoints and error codes you will touch;
  (d) the list of tests you will write, by name.
Wait for approval before continuing.

STEP 2 — MIGRATION 013
Create backend/migrations/013_identity.sql from Part 03 §5 verbatim in structure:
identity.users, identity.oauth_identities, identity.devices, identity.device_migrations,
identity.sessions, identity.user_settings, identity.reserved_ids, identity.staff,
identity.account_deletions — plus the schema_version bump the runner expects.
Requirements:
- forward-only; no edits to 012;
- every table gets RLS enabled with explicit policies for the app role; the app role
  must never have BYPASSRLS;
- no SELECT * in policies or queries;
- prove it with: make migrate-fresh (version 12 -> 13, zero errors).

STEP 3 — TOKENS
- Access token: Ed25519 (EdDSA), 900 s, claims include sub, sid, tier, iat, exp, kid.
- Refresh token: opaque, 43 chars, stored only as a peppered hash; the raw value never
  touches the database or the logs.
- Rotation: single use. Reuse of an already-used token revokes the entire token family,
  adds the access `sid` to the Redis denylist, and emits an audit row.
- Keys are loaded from env/config; never generated at boot in production mode.

STEP 4 — ENDPOINTS (contract is frozen, match Part 05 §4.1–4.6)
POST /auth/google, POST /auth/apple, POST /auth/refresh, POST /auth/logout,
GET /auth/jwks.json, POST /auth/device/cancel-migration.
Verify Google and Apple tokens SERVER-SIDE: signature, iss, aud, exp, and nonce where
the provider supplies one. Never accept a client-supplied user id, email, role or age.
Error codes must be exactly: DEVICE_BOUND, DEVICE_MIGRATION_LIMIT, REFRESH_REUSE.

STEP 5 — GUEST ONBOARDING
A device creates an account with no email. Two concurrent onboarding requests for the
same device key must produce exactly one user (unique constraint + retry on conflict),
never two. Add the test that proves it.

STEP 6 — DEVICE BINDING
A device key binds to one account. Moving it to another account is allowed once per
30 days; the old device has a 24 h cancel window via
POST /auth/device/cancel-migration; cancelling revokes the new device and its sessions.
Enforce the 30-day limit in SQL, not in application memory.

STEP 7 — SESSION REVOCATION AND LOGOUT
Logout revokes the session (or all sessions when allDevices=true) and denies the access
sid until it expires. Support suspension: a suspended user's refresh fails closed.

STEP 8 — RATE LIMITS
Per-IP and per-device limits on every auth endpoint. Exceeded = 429 with Retry-After.
Limits live in configuration, not in code constants.

STEP 9 — AUDIT
Every login, refresh reuse, migration start, migration cancel, logout and deletion
writes an ops.audit_log row (actor, action, target, ip hash, user agent hash, ts).
No tokens, no email addresses, no raw IPs in that row.

STEP 10 — ACCOUNT DELETION
Per Part 08: soft delete, session revocation, scheduled hard delete, and the
documented retention window. The endpoint is reachable when authenticated and
idempotent when repeated.

STEP 11 — TESTS (write them before the code they cover; name them exactly)
1.  TestGoogleVerify_Valid            — real-shaped token, accepted
2.  TestGoogleVerify_WrongAudience    — rejected, no user created
3.  TestGoogleVerify_Expired          — rejected
4.  TestAppleVerify_ValidAndNegative  — both directions
5.  TestRefresh_Rotates               — new token differs, old one dies
6.  TestRefresh_ReuseBurnsFamily      — replay revokes every sibling + denylists sid
7.  TestOnboarding_IdRace             — 20 concurrent, exactly 1 user
8.  TestDeviceBind_SecondAccount_409  — DEVICE_BOUND with migrationId + deadline
9.  TestDeviceMigration_Limit30Days   — second move inside 30 days = DEVICE_MIGRATION_LIMIT
10. TestDeviceMigration_CancelWithin24h — new device and sessions revoked
11. TestLogout_RevokesSession         — access token rejected afterwards
12. TestRateLimit_Auth_429            — Retry-After present
13. TestDeletion_Idempotent           — second call is a no-op, sessions revoked
14. TestRLS_CrossUserReadDenied       — user A cannot read user B's rows
Integration tests run against the real Postgres from docker-compose; no mocks for SQL.

CONSTRAINTS
- Do not modify 012_ops_foundation.sql, the rules files, or any Part outside Phase 2.
- Do not add a dependency without stating why in the PR body.
- Do not log tokens, raw IPs, emails or device keys.
- Do not weaken RLS to make a test pass.
- Do not start Phase 3 work.
- If the same command fails twice, stop and report instead of retrying.

DONE WHEN
- go test -race ./... is green (unit + integration);
- make migrate-fresh prints version 13 with zero errors;
- the fourteen tests above exist by those names and pass;
- docs/production-guide/evidence/G1.md rows for identity are filled with the commit SHA
  and the CI run URL;
- the PR body has: goal, change list, test evidence (command + output), rollback note.

REPORT BACK
1. files created/changed
2. commands run with their real output (trimmed)
3. tests: name -> pass/fail
4. evidence rows filled
5. deviations from this prompt and why
6. the single next command the operator should run
```

> **Canonical မှတ်ချက် (PROMPT အတွင်း အချက်များ):**
>
> - **အထက်ပါ PROMPT အတွင်း ပြင်ထားသည့်အချက်:** repository URL ကို `github.com/NexusAppBuilder/nexus-production` သို့ ပြောင်းထားသည်; guide လမ်းကြောင်းများကို tracked guide set လမ်းကြောင်း (`project-building/...`) သို့ ပြောင်းထားသည်; `docs/build-kit/CODING-AGENT-PLAYBOOK.md` ကို `project-building/AGENTS.md` ဖြင့် အစားထိုးပြီး မူရင်းဖိုင် tracked မဟုတ်ကြောင်း မှတ်ထားသည်။
> - **STEP 0:** `scripts/preflight-phase2.sh` သည် tracked မရှိပါ (`[H]` unverified)။
> - **STEP 2 (013):** ဇယား ၉ ခုစာရင်းနှင့် `schema_version` 12 → 13 bump သည် `project-building/01-database/03-DATABASE.md` §5 (`UPDATE identity.schema_version SET version = 13 ... WHERE version = 12`) နှင့် ကိုက်ညီသည်။ RLS/policies/grants သည် §5 `013` တွင် မပါဘဲ §11 `019_rls_grants.sql` တွင် ရှိသည် (identity ဇယား ၅ ခုသာ) — အပေါ် recorded conflict 3 ကို ကြည့်ပါ။ `make migrate-fresh` သည် `Makefile` မရှိသဖြင့် `[H]` unverified; guide set command များမှာ `go run ./cmd/migrate up` / `go test -tags=integration` နှင့် fresh check (`project-building/00-foundations/02-DEVELOPMENT.md` §7.1, `project-building/AGENTS.md` §6.3) ဖြစ်သည်။
> - **STEP 3 (tokens):** 900 s = 15 min (`[O]-09` `APPROVED` နှင့် `04-BACKEND.md` §4.3, `08-SECURITY-PRIVACY.md` §3.1 ကိုက်ညီ)။ Refresh 32 random bytes base64url = 43 chars (`04-BACKEND.md` §4.3, `08-SECURITY-PRIVACY.md` §3.1); EdDSA JWT / opaque 32-byte refresh store / `sid` denylist သည် `[P]` `PROPOSED` (approved မဟုတ်)။ `[O]-09` ၏ idle 30 days, absolute cap 90 days နှင့် `RD-036` အရ active session အများဆုံး 10 ခုကို prompt က မဖော်ပြပါ — လိုက်နာရမည်။ Claims ပုံစံ: `04-BACKEND.md` §4.3 `AccessClaims` = `sub`, `sid`, `did`, `tier` + registered claims (`iat`, `exp`) — prompt စာရင်းတွင် `did` မပါဘဲ `kid` ပါသည် — ကွာဟမှု `PROPOSED`။ Keys သည် env/config မှဖတ်ရမည်; guide set env နာမည် `NEXUS_JWT_PRIVATE_KEY_FILE` (`02-DEVELOPMENT.md` §5), `[O]-01` GCP KMS, `S-07` (secrets fail boot, no defaults) ကို လိုက်နာရမည်။
> - **STEP 4 (endpoints):** endpoint ၆ ခုသည် `05-API-CONTRACT.md` §4.1–4.6 နှင့် ကိုက်ညီသည်; Google/Apple verification rules သည် `04-BACKEND.md` §4.1–4.2 နှင့် `08-SECURITY-PRIVACY.md` §3.2။ `/auth/guest` ကွဲလွဲမှုကို recorded conflict 1 တွင် ကြည့်ပါ; error code "သုံးခုအတိအကျ" ကို conflict 6 တွင် ကြည့်ပါ။
> - **STEP 5 (guest onboarding):** recorded conflict 1 (corpus guest model vs guide set "no guest" + endpoint မရှိ); guide set onboarding flow မှာ `04-BACKEND.md` §5 — OAuth → `users.status='pending'` → display name + custom ID → `active`။ 20-concurrent race test သည် guide-local `PROPOSED`; corpus တွင် ဆင်တူ concurrency case `T-18` ရှိသည် (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:148`).
> - **STEP 6 (device binding):** 1 migration / 30 days / 24 h cancel window သည် `project-building/AGENTS.md` INV-10 နှင့် `08-SECURITY-PRIVACY.md` §3.3, `05-API-CONTRACT.md` §4.1, §4.6, `04-BACKEND.md` §4.4 နှင့် ကိုက်ညီသည်။ "Enforce the 30-day limit in SQL" သည် guide set (`04-BACKEND.md` §4.4: service က last 30 days count လုပ်ပြီး `DEVICE_MIGRATION_LIMIT`) ထက် ပိုမိုတင်းကျပ်သော guide-local `PROPOSED`; INV-10 က "Device binding service + DB constraints" ဟုဆိုသည်။
> - **STEP 7 (revocation/logout):** `05-API-CONTRACT.md` §4.4 (`allDevices`) နှင့် ကိုက်ညီသည်; corpus က logout (session သာ) နှင့် "အခြား device မှ ထွက်" (`resume_allowed=false`) ကို ခွဲသည် — `[O]-09` က sign-out-others → session revoke + `resume_allowed=false` ဟု ဆိုသည် (`APPROVED`)။ `RD-036` session cap 10။
> - **STEP 8 (rate limits):** Part 05 §10 (`auth/*` 10/min per IP hash, 429 + body `retryAfter`, code `RATE_LIMITED`) နှင့် Part 08 §3.4 (10/min/IP, 60/h/IP); "per-device" နှင့် `Retry-After` header သည် guide set တွင် မသတ်မှတ်ပါ — conflict 5 ကို ကြည့်ပါ။ "Limits live in configuration" သည် Part 05 §10 ("Limits are server config") နှင့် ကိုက်ညီသည်။
> - **STEP 9 (audit):** `ops.audit_log` သည် `project-building/01-database/03-DATABASE.md` §4 (`012_ops_foundation.sql`, line 128) တွင် ရှိသည် — columns: `id, actor_type, actor_id, action, target_type, target_id, before, after, reason, request_id, ip_hash, created_at`။ Prompt ပါ "user agent hash" column သည် `ops.audit_log` တွင် မရှိပါ (`ua_hash` သည် `identity.sessions` တွင်သာ) — ထပ်တိုးမည်ဆိုလျှင် schema ပြောင်းလဲမှု ဖြစ်သဖြင့် owner/guide ဆုံးဖြတ်ချက် လိုသည် (`GOV-05`)။
> - **STEP 10 (deletion):** `08-SECURITY-PRIVACY.md` §10.1 — 30-day grace, completion anonymizes, financial records 5 years, legal holds; `RD-043` (`APPROVED`) — T0+30 purge, backup ≤ T0+35, `FIN-01` 5 y, `LEG-06`, no 3-year tier (`O-17`/`LEG-01`–`LEG-03` `PENDING`)။ Corpus က device cooldown 30 days (ထိုဖုန်းတွင် အကောင့်အသစ် ဖွင့်၍မရ) ကို သတ်မှတ်သည်; guide set `013` တွင် `device_cooldowns` မပါ — conflict 1/2 ကို ကြည့်ပါ။
> - **STEP 11 (tests):** test ၁၄ ခုအမည်များသည် guide-local `PROPOSED`; corpus authoritative `T-1`…`T-20` (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:126–153`) ကို အစားထိုးခြင်း မဟုတ်ပါ; `T-21`…`T-35` သည် `[GAP]` — မဖန်တီးရ (`REL-14`)။ `T-20` (`/auth/otp/*` 404, SMS call 0) သည် `SEC-02`/`RD-028` ကို တိုက်ရိုက် စစ်သည်။
> - **CONSTRAINTS:** "Do not modify ... the rules files" — `rules/` သည် ယခု working tree တွင် မရှိပါ (git history သာ)။ "Do not weaken RLS" သည် `project-building/AGENTS.md` §9 hard stop နှင့် ကိုက်ညီသည်။
> - **DONE WHEN:** evidence ဖိုင်၏ အိမ်သည် root `evidence/` (`README.md` အရ `docs/production-guide/...` evidence လမ်းကြောင်းများကို root `evidence/` ဟု ဖတ်ရသည်); ဂိတ်အထောက်အထားသည် commit SHA + CI run URL + artifact တွဲရမည် (`GOV-09`); sign-off ကို owner/approver ကိုယ်တိုင် ဖြည့်ရမည် (`GOV-04`)။ `G1` သည် guide-local label (`RD-037` ratified gate အမည်များနှင့် မရောရ)။

## ၄. ပထမ output ကို စစ်ရန် (STEP 1 plan)

Agent ၏ plan တွင် အောက်ပါအချက် မပါလျှင် ဆက်မခိုင်းပါနှင့်:

- migration / domain / transport / tests လေးပိုင်း ခွဲထားခြင်း
- `ops.audit_log` ကို သုံးခြင်း (အသစ် `auth_events` မတီထွင်ခြင်း)
- error code သုံးခု အတိအကျ
- test ၁၄ ခု၏ အမည်စာရင်း
- 012 ကို မထိကြောင်း ကတိပြုချက်

Plan တွင် endpoint အသစ်၊ table အသစ် သို့မဟုတ် dependency အသစ် ပါလာလျှင် ငြင်းပါ —
၎င်းသည် ဂိတ်စည်းမျဉ်း ချိုးဖောက်မှု ဖြစ်သည်။

> **Canonical မှတ်ချက်:** `ops.audit_log` သည် `project-building/01-database/03-DATABASE.md` §4 (`012_ops_foundation.sql`) တွင် တကယ်ရှိသော ဇယားဖြစ်သည် (verified)။ "error code သုံးခု" နှင့် "test ၁၄ ခု" တို့သည် guide-local `PROPOSED` — recorded conflicts 4 နှင့် 6 ကို ကြည့်ပါ။ (`012` ကို မထိရခြင်းသည် `S-06` — applied migration မပြင်ရ — နှင့် ကိုက်ညီသည်။)

## ၅. ရပ်ခိုင်းရမည့် အခြေအနေများ

| အခြေအနေ | လုပ်ရမည် |
|---|---|
| preflight `FAIL` | ကုဒ် မရေး၊ row များကို အစီရင်ခံ |
| migration 013 တွင် Part 03 နှင့် ကွဲလွဲမှု | ရပ်၊ ဘယ်ကွက်လဲ ပြ |
| RLS ဖျက်မှ test အောင် | ရပ်၊ အစီရင်ခံ (ဂိတ် မပိတ်) |
| Google/Apple sandbox credential မရှိ | ရပ်၊ credential လိုကြောင်း ပြ (ကိုယ်တိုင် မဖန်တီး) |
| တူညီသော အမှား နှစ်ကြိမ် | ရပ်၊ command + output နှင့် ရွေးချယ်စရာ A/B တင်ပြ |

## ၆. ဤ phase ၏ ဂိတ် (G1)

`evidence/G1.md` တွင် အောက်ပါ row များ artifact နှင့် ပြည့်ရမည်:

| Row | အထောက်အထား |
|---|---|
| Google + Apple verification | positive/negative test output |
| Onboarding + ID race | 20-concurrent test output |
| Refresh rotation + reuse burn | replay test output |
| Device bind + 30-day limit + 24 h cancel | သုံးခုလုံး test output |
| Session revocation | logout test output |
| Rate limits on auth | 429 + Retry-After output |
| Mobile onboarding journey | စက် ၂ လုံး ဗီဒီယို/screenshot (Phase 1 app လိုအပ်) |

> **Canonical မှတ်ချက်:** Row ခေါင်းစဉ်များသည် `project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md` §9.1 G1 exit criteria (guide set အလွှာ ၄ — `PROPOSED`) ကို အခြေခံသည်။ `G1` သည် guide-local working label ဖြစ်ပြီး `RD-037` ratified gate အမည်များနှင့် မရောရ; `evidence/G1.md` လမ်းကြောင်းသည် root `evidence/` (`README.md` အရ) ဖြစ်ပြီး ယခု tracked tree တွင် မရှိပါ (`evidence/.gitkeep` သာ)။ ထို row များကို artifact (commit SHA + CI run URL + output) မရှိဘဲ PASS မရေးရ (`GOV-09`); sign-off ကို approver (Eng lead + Product — guide-local) ကိုယ်တိုင် ဖြည့်ရမည် (`GOV-04`)။ "Phase 1 app" ဟူသော label သည် `project-building/AGENTS.md` §14 ၏ စာရင်း item 1 (Foundation) ကို ရည်ညွှန်းသည် — phase label ကွာဟမှုကို အပေါ် alignment notice တွင် မှတ်ထားသည်။
