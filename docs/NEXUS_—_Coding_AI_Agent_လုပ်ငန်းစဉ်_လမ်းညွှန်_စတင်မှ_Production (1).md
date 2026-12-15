# NEXUS — Coding AI Agent လုပ်ငန်းစဉ် လမ်းညွှန် (စတင်မှ Production အထိ)

ဤစာရွက်သည် Coding AI agent တစ်ခုကို Nexus ကို **အစမှ Production အထိ** တိကျစွာ အကောင်အထည်ဖော်စေရန်
ပေးရမည့် ညွှန်ကြားချက်၊ လိုက်နာရမည့် စည်းမျဉ်းနှင့် တစ်ဆင့်ချင်း အလုပ်စဉ်များ ဖြစ်သည်။
Agent သည် ဤစာရွက်နှင့် `docs/production-guide/` (Part 01–15) ကို အတူတွဲသုံးသည်။

လိုက်နာရမည့် အခြေခံသဘောတရား သုံးချက်:

1. **ဂိတ်မပိတ်ဘဲ နောက် phase မစ** — phase တစ်ခုသည် ဂိတ်တစ်ခု (G0–G8) တွင် ဆုံးသည်။
2. **အထောက်အထား = commit SHA + CI run + artifact** — "local မှာ အောင်တယ်" သည် အထောက်အထား မဟုတ်။
3. **ပြောင်းလဲမှု အနည်းဆုံး၊ စမ်းသပ်မှု အရင်** — မအောင်သော test အရင်ရေး၊ ပြီးမှ ကုဒ်ရေး။

---

## 1. စတင်အသုံးပြုပုံ (operator အတွက်)

| အဆင့် | လုပ်ရမည် |
|---|---|
| 1 | `docs/build-kit/PHASE-0-GUIDE.md` အတိုင်း G0 ကို ပိတ် |
| 2 | အောက်ပါ "agent စည်းမျဉ်း ၁၂ ချက်" ကို agent ၏ system instruction အဖြစ် ကူးထည့် |
| 3 | Phase တစ်ခုစီအတွက် §4 ပါ prompt ကို ကူးထည့်ပြီး အလုပ်ခိုင်း |
| 4 | ရလာသော PR ကို §6 checklist ဖြင့် စစ်၊ ဂိတ်အထောက်အထား ပြည့်မှ ပိတ် |
| 5 | ဂိတ်ပိတ်ပြီးမှ နောက် phase ကို ခိုင်း |

Agent တစ်ခုကို phase တစ်ခုထက် ပိုမခိုင်းပါနှင့်။ Phase တစ်ခုအတွင်း PR များစွာ ရှိနိုင်သည်၊
သို့သော် PR တစ်ခုတွင် ရည်ရွယ်ချက် တစ်ခုသာ ပါရမည်။

---

## 2. Agent လိုက်နာရမည့် စည်းမျဉ်း ၁၂ ချက်

| # | စည်းမျဉ်း | ချိုးဖောက်လျှင် |
|---|---|---|
| 1 | သတ်မှတ်ထားသော phase နှင့် ဂိတ်အတွင်းသာ လုပ်သည်။ နောက် phase ကို မစ | PR ပယ် |
| 2 | `main` သို့ တိုက်ရိုက် push မလုပ်။ branch → draft PR → review | PR ပယ် |
| 3 | PR တစ်ခုလျှင် ရည်ရွယ်ချက် တစ်ခု။ `feat/feed-*`, `fix/auth-*`, `perf/android-*`, `docs/<task>` | ခွဲရန် ပြန်ပို့ |
| 4 | schema ပြောင်းလျှင် migration + fresh-migrate output + rollback note တွဲရမည် | merge မရ |
| 5 | auth / money / infra ပြောင်းလျှင် rollback note မဖြစ်မနေ | merge မရ |
| 6 | မျက်နှာပြင် စာသားအားလုံး i18n key ဖြင့်။ hardcode မလုပ်။ မြန်မာ = default | review ပယ် |
| 7 | ငွေကြေးကို integer minor unit (MMK) ဖြင့်သာ။ float/double မသုံး | review ပယ် |
| 8 | မည်သည့် new table/topic တွင်မဆို RLS နှင့် access test ပါရမည် | review ပယ် |
| 9 | test မပါသော ကုဒ် မတင်ပါ။ ပထမ မအောင်သော test (RED) → ပြီးမှ အောင် (GREEN) | merge မရ |
| 10 | လျှို့ဝှက်ချက် (key/token/password) ကို ကုဒ်၊ log၊ screenshot၊ chat တွင် မထည့် | PR ပယ် + key လဲ |
| 11 | ဂိတ်အတွက် အတု (stub/mock) backend ဖြင့် မဖြေပါ | ဂိတ် မပိတ် |
| 12 | behavior/contract ပြောင်းလျှင် သက်ဆိုင်ရာ Part ကို တူညီသော PR တွင် ပြင်ရမည် | merge မရ |

နောက်ထပ် ခိုင်မာသော သတ်မှတ်ချက်များ:

- ဂိတ်အသစ် (G9 စသည်) မတီထွင်ပါ။ ဂိတ်စာရင်း ပုံသေ ရှိပြီး။
- dependency အသစ် ထည့်လျှင် အကြောင်းပြချက် + အပတ်စဉ် အစားထိုးနိုင်မှု ရှင်းလင်းချက် ပါရမည်။
- မြန်မာစာ UI တွင် font fallback နှင့် line-height ကို golden test ဖြင့် ကာကွယ်ပါ။
- log တွင် PII (ဖုန်း၊ အီးမေးလ်၊ တည်နေရာ အတိအကျ၊ token) မထည့်ပါ။
- အမှား တူတူ သုံးကြိမ် မကြိုးစားပါ။ နှစ်ကြိမ် မအောင်လျှင် ရပ်ပြီး အစီရင်ခံပါ။

---

## 3. လုပ်ငန်းစဉ် မြေပုံ (Phase → Gate)

| Phase | အနှစ်ချုပ် | ဂိတ် | အဓိက ထွက်ကုန် |
|---|---|---|---|
| 0 | repo အခြေခံ၊ CI၊ dev stack၊ အထောက်အထား စနစ် | G0 | `verify.yml`, compose, evidence/G0 |
| 1 | flavor၊ client၊ token၊ router/theme/l10n၊ health | G0/G1 | app → BFF ချိတ်ဆက်၊ `/healthz` `/readyz` |
| 2 | identity၊ Google/Apple၊ refresh rotation၊ device binding | G1 | `013_identity.sql`, auth tests |
| 3 | social core၊ feed၊ media၊ report/block | G2 | `014`–`018` အစိတ်၊ feed SLO |
| 4 | messaging၊ outbox၊ idempotency၊ push | G3 | chat tests၊ 1,000 socket load |
| 5 | business + money၊ ledger၊ boost၊ reconciliation | G4 | `021`, ledger invariants |
| 6 | dating (flag off)၊ 18+၊ moderation | G5/G6 | dating isolation tests |
| 7 | growth + performance | G5/G7 | referral၊ groups၊ startup ≤ 2.5 s |
| 8 | production readiness၊ load 2×၊ DR၊ store | G7/G8 | signed AAB၊ staged rollout |

Phase အစဉ်သည် dependency အရ ပုံသေဖြစ်သည်။ Dating ကို moderation အဖွဲ့ အသင့်မဖြစ်မချင်း
flag off ထားနိုင်သည် (G6 ကို စမ်းသပ်ပြီးသားဖြစ်ရမည်၊ G7 တွင် စာဖြင့် defer မှတ်တမ်းတင်ရမည်)။

---

## 4. Phase တစ်ခုချင်း — အလုပ်စဉ်နှင့် prompt

### Phase 0 — အခြေခံ (G0)

**ရည်မှန်းချက်**: repo၊ CI၊ dev stack နှင့် အထောက်အထား စနစ် အလုပ်လုပ်သည်။

လုပ်ရန် — `docs/build-kit/PHASE-0-GUIDE.md` ပါ အဆင့် ၁–၈ အတိုင်း။ အနှစ်ချုပ်:

1. `go version` 1.27.1၊ `docker version` စစ်
2. `cp .env.example .env` + secret သုံးခု generate
3. `make up && make status` → container နှစ်ခု healthy
4. `backend/deploy/init-roles.sql` → `make roles`
5. `go.work`, `backend/go.mod`, `cmd/*` အရိုးစု
6. `cmd/migrate` + `012_ops_foundation.sql` → `make migrate-fresh` အောင်
7. `verify.yml` ၏ `backend` job အစိမ်းရ
8. `evidence/G0.md` ဖြည့်၊ `EXECUTION-PLAN.md`/`SESSION-STATE.md` ပြင်

**Prompt (ကူးထည့်ရန်)**

```text
Role: implement Phase 0 of NEXUS (docs/build-kit/PHASE-0-GUIDE.md).
Repo: github.com/cmasoftwarecom-cell/Nexus, branch feat/phase0-<topic>.
Do: follow the guide's steps 1-8 in order; stop after each step and show the
command and its real output. Create backend/go.work, backend/go.mod
(module .../backend), cmd/{bff,social,dating,worker,migrate,seed}, and the
migration runner plus 012_ops_foundation.sql per Part 03.
Do not: patch main, invent gate IDs, add dependencies beyond the guide,
write gate evidence before the command has run.
Done when: make migrate-fresh prints version 12 on a fresh database and the
verify workflow's backend job is green on the PR head SHA.
Report: files changed, commands + outputs, evidence rows filled, blockers.
```

### Phase 1 — Foundation (G0/G1)

**ရည်မှန်းချက်**: app သည် Go BFF နှင့် ချိတ်ဆက်ပြီး အခြေခံ အလွှာများ အသင့်ဖြစ်သည်။

အလုပ်စဉ်:

1. Flutter project `apps/mobile` (package `mm.nexus.app`)，flavor ၃ ခု (dev/staging/prod)
2. config အလွှာ: `--dart-define` မှ env ဖတ်၊ flavor အလိုက် base URL
3. GraphQL client (HTTP + 401 handling) နှင့် WS client (reconnect + backoff)
4. token သိမ်းဆည်းမှု: `flutter_secure_storage`၊ မည်သည့် token ကိုမျှ shared prefs/log မထည့်
5. router (auth guard)၊ theme token၊ l10n (မြန်မာ default + en)၊ error boundary
6. BFF: `cmd/bff` HTTP server၊ `/healthz` (liveness) နှင့် `/readyz` (Postgres + Redis)
7. golden test: မြန်မာ font rendering + theme

**စစ်ဆေးနည်း**: emulator/စက်တွင် app ဖွင့် → `/healthz` 200၊ `/readyz` 200၊ token ကို encrypted storage တွင်သာ၊
theme toggle၊ မြန်မာ/English switch၊ လေယာဉ်မုဒ်တွင် error boundary က မပြိုပဲ ပြန်ချိတ်။

**ဂိတ်**: G1 ၏ entry ဖြစ်; app boot + health green ကို evidence တွင် မှတ်。

### Phase 2 — Identity နှင့် လုံခြုံရေး (G1)

**ရည်မှန်းချက်**: မည်သူ ဖြစ်သည်ကို စက်နှင့် ချိတ်ဆက်ပြီး လုံခြုံစွာ သက်သေပြသည်။

အလုပ်စဉ်:

1. `013_identity.sql`: `users`, `devices`, `sessions`, `refresh_tokens`, `auth_events` + RLS
2. guest account: device-bound (device id + secret)၊ အီးမေးလ် မလိုအပ်
3. Gmail linking: server-side ID token verification (aud/iss/exp/nonce)၊ client ယုံကြည်ချက် မယူ
4. refresh rotation: တစ်ခါသုံး၊ ပြန်သုံးလျှင် family တစ်ခုလုံး burn + session revoke
5. device binding: ၃၀ ရက်လျှင် ၁ ကြိမ်၊ ၂၄ နာရီအတွင်း cancel လုပ်နိုင်
6. auth endpoint များတွင် rate limit + audit event
7. account deletion endpoint (soft → hard)၊ Part 08 ပါ သတ်မှတ်ချက်အတိုင်း

**စစ်ဆေးနည်း**: positive/negative token tests၊ reuse-burn test၊ migration-limit test (31 ရက်/2 ကြိမ်)၊
revocation test၊ rate limit test (429)၊ စက် ၂ လုံးတွင် onboarding journey။

**ဂိတ် G1**: ထို test အားလုံး + စက် ၂ လုံး journey အထောက်အထား။

**Prompt**

```text
Role: implement Phase 2 (identity) of NEXUS to close gate G1.
Read: Part 03 (identity tables, RLS), Part 04 (auth), Part 08 (security).
Work in this order: migration 013 -> domain/service -> GraphQL -> tests.
Every auth endpoint gets: a positive test, a negative test, and a rate-limit test.
Refresh reuse MUST burn the whole token family; prove it with a test that
replays a used token and asserts every sibling is revoked.
Do not trust any client-supplied user id, email, or age.
Done when: `go test -race ./internal/auth/...` is green, reuse-burn and
device-migration-limit tests exist and pass, and evidence/G1.md rows are filled
with the CI run URL.
```

### Phase 3 — Social core (G2)

**ရည်မှန်းချက်**: feed၊ post၊ media၊ interaction၊ report/block အလုပ်လုပ်သည်။

အလုပ်စဉ်:

1. migration `014`–`018` အစိတ်အပိုင်း (posts, media, follows, reactions, comments, reports, blocks)
2. post ၃ မျိုး (text, photo, business)၊ business post သည် For You တွင် မပါဝင်ရ
3. media: presigned upload၊ အမျိုးအစား/အရွယ်အစား စစ်၊ **EXIF strip** မဖြစ်မနေ
4. feed: cursor pagination (offset မသုံး)၊ For You (rank) နှင့် Nearby (township)
5. like/comment/follow + counter consistency (transaction သို့မဟုတ် outbox)
6. report intake + auto quarantine (P1 ≤ 30 မိနစ်)၊ block/mute enforcement
7. IDOR test: တခြားသူ၏ post/media/report ကို id ဖြင့် ရယူ၍ မရ

**စစ်ဆေးနည်း**: feed load test (NFR-02 p95 ≤ 300 ms server time၊ alert 400 ms)၊
business-post exclusion test၊ EXIF test (GPS မပါ)၊ upload abuse test (အရွယ်အစား/အမျိုးအစား)၊ IDOR suite။

**ဂိတ် G2**: အထက်ပါ + report intake အထောက်အထား။

**Prompt**

```text
Role: implement Phase 3 (social core) of NEXUS to close gate G2.
Read: Part 03 (posts/media/feed tables), Part 04 (feed rank), Part 05 (cursor contract).
Rules: cursor pagination only; business posts excluded from For You (test it);
strip EXIF/GPS on every upload (test it); every read path must be RLS-safe and
proven with an IDOR test that expects 404/403, never 200.
Done when: feed p95 <= 300 ms on the load test, exclusion + EXIF + IDOR suites
pass, and evidence/G2.md is filled.
```

### Phase 4 — Messaging (G3)

**ရည်မှန်းချက်**: chat သည် ဆက်တိုက် မပြတ်ဘဲ၊ ထပ်မကွဲဘဲ ရောက်သည်။

အလုပ်စဉ်:

1. `messages`, `outbox`, `receipts` + partitioning အစီအစဉ်
2. WS lifecycle: auth handshake (token)၊ resume၊ heartbeat
3. idempotency: client message id → server unique constraint (ထပ်ပို့လျှင် တစ်စောင်)
4. ACK / delivered / read state machine
5. offline queue + reconnect exactly-once (client နှင့် server နှစ်ဖက် test)
6. retry with backoff၊ poison message ကို dead-letter
7. FCM push (Android + iOS)၊ dormancy job
8. block enforcement (block ထားလျှင် ပို့/လက်ခံ မရ)

**စစ်ဆေးနည်း**: duplicate-after-retry = 0၊ WS auth test (token မပါလျှင် ငြင်း)၊
1,000 socket load test (NFR-04 p95 ≤ 3 s)၊ စက် ၂ လုံး push delivery။

**Prompt**

```text
Role: implement Phase 4 (messaging) of NEXUS to close gate G3.
Non-negotiable: exactly-once display under retry. Enforce a unique
(client_id, client_msg_id) constraint; a retry returns the existing row.
Prove with: a test that sends the same message 5x concurrently and asserts
1 row, plus an offline-queue test that reconnects and asserts no duplicates.
Load: 1,000 concurrent sockets, delivery p95 <= 3 s.
Done when: duplicate count is 0 in the load test and evidence/G3.md is filled.
```

### Phase 5 — Business နှင့် ငွေကြေး (G4)

**ရည်မှန်းချက်**: ငွေစာရင်း မှန်ကန်ပြီး ထပ်မကွဲသည်။

အလုပ်စဉ်:

1. business profile + verification (တစ်ခါ 10,000 MMK)၊ tier gating
2. `021_monetization.sql`: ledger (double-entry, integer MMK)၊ vouchers၊ boosts၊ receipts
3. boost = 50 PTS / 24 နာရီ၊ reach = 4/8/15 PTS (0.4/0.8/1.5 km)
4. idempotency key မပါဘဲ ငွေမရွှေ့ရ
5. reconciliation job (day-1 empty)၊ receipt နံပါတ် အစဉ်လိုက်
6. dashboard money screens + RBAC + audit
7. **D-021 = B**: app နှစ်ခုလုံးတွင် ဝယ်ယူ CTA/link မထည့်

**စစ်ဆေးနည်း**: double-spend test (`-count=50`)，ledger invariants (sum = 0)၊
idempotency replay၊ reconciliation duplicate flag၊ month-end dry run။

**Prompt**

```text
Role: implement Phase 5 (business + money) of NEXUS to close gate G4.
Hard rules: money is int64 minor units; every mutation needs an idempotency
key; every ledger transaction balances to zero (assert in a DB constraint AND
a test); no purchase CTA or link anywhere in the apps (decision D-021 = B).
Prove with: a double-spend test run 50x, a replay test, and a reconciliation
job that flags a duplicate rather than silently merging it.
Done when: ledger invariant suite is green and evidence/G4.md is filled.
```

### Phase 6 — Dating နှင့် ဘေးကင်းရေး (G5/G6)

**ရည်မှန်းချက်**: 18+ အတည်ပြုပြီး၊ moderation အသင့်ဖြစ်မှသာ ဖွင့်သည်။

အလုပ်စဉ်:

1. 18+ attestation (server-side သိမ်း၊ ပြန်လည် စစ်ဆေးနိုင်)
2. dating profile/photos (သီးခြား visibility)၊ like/match canonical
3. opener rule: ၇ ရက်အတွင်း ၃ စောင် (config-driven)
4. social report နှင့် dating report ကို သီးခြား ခွဲ (isolation test)
5. moderation workflow + P1 SLA အထောက်အထား
6. flag default **off**; ဖွင့်ရန် staffing အထောက်အထား လိုအပ်

**ဂိတ်**: G6 ကို flag off အခြေအနေတွင် စမ်းသပ်; G7 တွင် defer လုပ်လျှင် စာဖြင့် မှတ်။

### Phase 7 — Growth နှင့် စွမ်းဆောင်ရည် (G5/G7)

**ရည်မှန်းချက်**: တိုးတက်မှု အင်္ဂါရပ်များ + တိုင်းတာနိုင်သော အမြန်နှုန်း။

အလုပ်စဉ်:

1. referral attribution (server-side၊ client ပြောသည်ကို မယုံ)
2. group create၊ event interest
3. analytics event: PII မပါ၊ k ≥ 20 suppression
4. image cache (memory + disk)၊ thumbnail ladder
5. cold start ≤ 2.5 s (NFR-06) mid-range Android တွင် macrobenchmark
6. scroll jank ကို frame timing ဖြင့် တိုင်း၊ မြန်မာ font QA

**စစ်ဆေးနည်း**: စက်အမည် တိကျသော reference device တွင် နံပါတ်များ မှတ်; PII scan; suppression test။

### Phase 8 — Production readiness (G7/G8)

**ရည်မှန်းချက်**: ထုတ်လွှတ်နိုင်၊ ပြန်ရုပ်နိုင်၊ ထိန်းသိမ်းနိုင်။

အလုပ်စဉ်:

1. regression အပြည့် + exploratory charter
2. load 2× peak (NFR-01 99.5% availability ကို ထိန်း)
3. DR drill: RPO ≤ 5 မိနစ် (WAL 5 မိနစ်)၊ RTO ≤ 120 မိနစ်
4. accessibility + localization pass
5. signed AAB (signer `CN=Golden Goal, O=NEXUS, C=MM`，SHA-256 `76cefa0b…a79f`)，Play/App Store listing
6. staged rollout 5% → 25% → 50% → 100%
7. runbook + on-call + status page + support macro
8. go/no-go လက်မှတ်; **O-11 counsel letter** ဖိုင် တင်ထားရမည်

**စစ်ဆေးနည်း**: `evidence/G7.md`, `G8.md` row အားလုံး artifact နှင့်; prod-like ပတ်ဝန်းကျင်တွင် rollback လေ့ကျင့်။

---

## 5. တစ်နေ့တာ အလုပ်စဉ် (agent loop)

```text
1. ဖတ်: သက်ဆိုင်ရာ Part + လက်ရှိ ကုဒ် + ဂိတ် exit criteria
2. ပြော: ရည်မှန်းချက် တစ်ကြောင်း + ထိမည့်ဖိုင် စာရင်း (မပြင်ခင်)
3. ရေး: မအောင်သော test (RED) → run → မအောင်ကြောင်း ပြ
4. ပြင်: အနည်းဆုံး ပြောင်းလဲမှု → test GREEN → run အပြည့်
5. မှတ်: evidence row + SESSION-STATE + CHANGELOG
6. တင်: branch → draft PR (body တွင် ရည်ရွယ်ချက်၊ စမ်းသပ်မှု၊ rollback note)
7. ရပ်: ဂိတ်တစ်ခုစီတွင် ရပ်၍ လူ စစ်ဆေးရန် တင်ပြ
```

PR body တွင် ပါရမည့် အပိုင်း ၅ ခု: ရည်ရွယ်ချက်၊ ပြောင်းလဲမှု စာရင်း၊ စမ်းသပ်မှု အထောက်အထား
(command + output)၊ rollback နည်း၊ သက်ဆိုင်ရာ ဂိတ် row များ။

---

## 6. Merge မလုပ်မီ စစ်ဆေးရန် (Definition of Done)

- [ ] ရည်ရွယ်ချက် တစ်ခုသာ; diff သည် ဖတ်နိုင်သော အရွယ်
- [ ] RED → GREEN အထောက်အထား (test အမည်နှင့် output)
- [ ] `gofmt`/`go vet`/staticcheck/govulncheck အောင်
- [ ] schema ပြောင်းလျှင် fresh-migrate output + rollback note
- [ ] RLS policy + access test အသစ်ရှိ
- [ ] i18n key သုံး; hardcoded string မရှိ
- [ ] PII/secret မပါ (log၊ test fixture ပါ)
- [ ] သက်ဆိုင်ရာ Part ပြင်ပြီး
- [ ] evidence row ဖြည့်ပြီး (SHA + CI run + artifact)
- [ ] `SESSION-STATE.md` နှင့် `CHANGELOG.md` ပြင်

---

## 7. ပိတ်ဆို့မှု အစီရင်ခံပုံ

Agent ရပ်ရမည့် အခြေအနေ: (၁) လိုအပ်သော ဆုံးဖြတ်ချက် မရှိ၊ (၂) ပတ်ဝန်းကျင် (Go/Docker/credential)
မရှိ၊ (၃) တူညီသော အမှား နှစ်ကြိမ် ရှုံး၊ (၄) ဂိတ်စည်းမျဉ်းနှင့် တောင်းဆိုချက် ကွဲလွဲ။

အစီရင်ခံပုံ (အတိုဆုံး):

```text
BLOCKED: <တစ်ကြောင်း>
လုပ်ပြီး: <ဖိုင်/commit>
မအောင်မြင်သည့် အချက်: <command + output တိုတို>
လိုအပ်သည်: <ဆုံးဖြတ်ချက် သို့မဟုတ် access တစ်ခု>
ရွေးချယ်စရာ: <A/B, အနည်းဆုံး ၂ ခု>
```

ခွင့်ပြုချက်မရဘဲ ဆုံးဖြတ်ချက် ကိုယ်တိုင် မချပါနှင့် — အထူးသဖြင့် ငွေကြေး၊ ကိုယ်ရေးအချက်အလက်၊
ဂိတ်စည်းမျဉ်း ကိစ္စများတွင်။

---

## 8. တားမြစ်ချက်များ (anti-pattern)

| မလုပ်ရ | ဘာကြောင့် |
|---|---|
| ဂိတ်အတွက် stub backend ဖန်တီး | ထုတ်ကုန် မဟုတ်၊ နောက်ပိုင်း audit အားလုံး ပျက် |
| offset pagination | feed သည် ဒေတာ ပြောင်းလျှင် ထပ်ကျ/လွတ် |
| client ပြောသည့် role/age/user_id ယုံ | IDOR နှင့် privilege escalation |
| float ဖြင့် ငွေတွက် | ပြန်လည်မကိုက်ညီနိုင်သော လက်ကျန် |
| `SELECT *` + RLS မစစ် | data leak |
| log တွင် token/PII | လုံခြုံရေး ဖောက်ထွင်း |
| "နောက်မှ ပြင်မယ်" ဆိုသော TODO ဖြင့် ဂိတ်ပိတ် | ဂိတ်၏ အဓိပ္ပာယ် ပျက် |
| ဂိတ်တစ်ခုတွင် phase နှစ်ခု ရော | ပြန်လည် စစ်ဆေးရန် မဖြစ်နိုင် |

---

## 9. အကိုးအကား

| လိုအပ်ချက် | ဖိုင် |
|---|---|
| ဂိတ် သတ်မှတ်ချက် | `docs/production-guide/13-QA-RELEASE-GATES.md` §9 |
| အထောက်အထား ပုံစံ | တူညီဖိုင် §10.1, `docs/production-guide/evidence/` |
| ဗိသုကာ၊ NFR | `01-PRODUCT-ARCHITECTURE.md` |
| layout၊ port၊ command | `02-DEVELOPMENT.md` |
| schema၊ RLS၊ migration အစဉ် 012–022 | `03-DATABASE.md` |
| feed rank၊ ledger၊ chat | `04-BACKEND.md`, `05-API-CONTRACT.md` |
| app အလွှာ | `06-FLUTTER-APP.md` |
| dashboard | `07-SUPER-DASHBOARD.md` |
| လုံခြုံရေး/ကိုယ်ရေး | `08-SECURITY-PRIVACY.md` |
| CI/CD၊ ပတ်ဝန်းကျင် | `09-INFRASTRUCTURE-CICD.md` |
| runbook၊ DR | `10-OPERATIONS-RUNBOOKS.md` |
| ငွေစာရင်း | `11-MONETIZATION-LEDGER.md` |
| analytics/growth | `12-ANALYTICS-GROWTH.md` |
| store ထုတ်လွှတ်မှု | `14-APP-STORE-LAUNCH.md` |
| ထုတ်ပြီးနောက် | `15-LAUNCH-POSTLAUNCH.md` |
| စည်းမျဉ်း (C/R/S rows) | `rules/NEXUS-RULES-v1.0.md` |
| Phase 0 လက်တွေ့ လမ်းညွှန် | `docs/build-kit/PHASE-0-GUIDE.md` |
