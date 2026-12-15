# Phase 0 / G0 — ကုဒ်စတင်တည်ဆောက်ရန် လမ်းညွှန်

> **⚠ Canonical alignment notice (2026-12-16):** ဤစာရွက်စာတမ်းသည် **technical guide proposal (precedence အလွှာ ၄ — `rules/RULES.md` §3၊ `RD-026`)** ဖြစ်သည်။ အောက်ပါအချက်များသည် canonical rules (`rules/RULES.md` + `00`–`06`၊ Owner-ratified 2026-12-15) နှင့် `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15) ကို ဦးစားပေးသည် —
>
> - **Precedence:** Owner ဆုံးဖြတ်ချက် (`rules/OWNER-DECISIONS.md`, `[O]-xx`/`RD-xxx`) > Owner corpus (`Baseline/`) > program rules (`rules/RULES.md` + `00`–`06`, `APPROVED`) > guide proposals (ဤစာရွက်စာတမ်း အပါအဝင်) > repository code (သက်သေသာ၊ authority မဟုတ်)။
> - **States (`RULES.md` §4):** `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`။ `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ်။ Agent ကိုယ်တိုင် `PROPOSED` → `APPROVED` မမြှင့်နိုင် (`GOV-04`)။ `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`)။
> - **Unrecorded 2026-12-16 claims:** "C-01..C-16 အားလုံး ပိတ်ပြီး"၊ `[RATIFIED]`/`[CLOSED]` အဆိုများနှင့် `D-021 = B` ကို `rules/OWNER-DECISIONS.md` (`RD-043` အထိ) တွင် မတွေ့ရပါ — **`PROPOSED` — owner decision not recorded** သာ။ Store payments သည် `[O]-07`/`RD-021` အရ **`OPEN`** — G8/store submission ပိတ်ထားပြီး ဝယ်ယူမှု UI မရ။
> - **Scope (`RD-027`, 2026-12-15):** ledger/points/vouchers/boosts/business posts/marketplace များသည် v1 မှ ချန်လှပ်ထားသည်။
> - **Gate names (`RD-037`, 2026-12-15):** Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout။ `G0`–`G8`/`Phase 0` သည် guide-local working label များသာ။
> - **Repo state:** `docs/production-guide/` တွင် `README.md` သာ ရှိပြီး guide set သည် `project-building/` တွင် ရှိသည်။ `rules/` ကို owner အမိန့်အရ `b08a5cb` commit တွင် working tree မှ ဖယ်ထားပြီး git history (`b08a5cb^`) တွင်သာ ရှိသည် (`REPO-14` — archive ထိန်းသိမ်း)။
> - **ID namespaces:** canonical `O-xx`/`RD-xx`/`[O]-xx` နှင့် guide-local `C-xx`/`D-xxx`/`G0`–`G8`/`Phase N` များကို မရောရ။ ဥပမာ canonical `O-11` = `applicationId` `PENDING` (`APK-02` — Play Console app ဖန်တီးခြင်း/APK-AAB upload ပိတ်)။

ဤစာရွက်စာတမ်းသည် "စာရွက်စာတမ်းတွေ ပြီးပြီ" နှင့် "ကုဒ် အလုပ်လုပ်နေပြီ" အကြား ကွက်လပ်ကို ဖြည့်ရန် ဖြစ်သည်။
ရည်မှန်းချက်တစ်ခုတည်းသာ ရှိသည် — **G0 ဂိတ်ကို အထောက်အထားနှင့်အတူ ပိတ်နိုင်ရန်**။
G0 ပိတ်ပြီးမှသာ Phase 1 (identity) ကို စတင်သင့်သည်။

အကိုးအကား: `EXECUTION-PLAN.md` (Phase 0 — ဤ repo snapshot တွင် tracked/မတွေ့ရပါ)၊ `project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md` §9.1 (G0 exit)၊
`project-building/00-foundations/02-DEVELOPMENT.md` (layout, ports)၊ `project-building/09-infrastructure-cicd/09-INFRASTRUCTURE-CICD.md` §8.2 (CI)။
*(မှတ်ချက် — မူရင်း `docs/production-guide/13-…`၊ `02-…`၊ `09-…` လမ်းကြောင်းများသည် ယခု tracked မဟုတ်တော့ပါ; အထက်ပါ `project-building/` လမ်းကြောင်းများကို သုံးပါ။)*

## 1. လက်ရှိအခြေအနေ (တိတိကျကျ)

> **Canonical မှတ်ချက်:** အောက်ပါ ဇယားသည် guide ရေးစဉ်က sandbox/repo အခြေအနေကို ဖော်ပြထားခြင်းဖြစ်သည်။ ဤ repo snapshot (`HEAD b08a5cb`, 2026-12-16) တွင် tracked ဖိုင်များမှာ `Baseline/`၊ `project-building/`၊ `references/`၊ `README.md`၊ `docs/production-guide/README.md`၊ `evidence/.gitkeep` သာ ဖြစ်သည် — `backend/`၊ `apps/`၊ `contracts/`၊ `scripts/`၊ `deploy/`၊ `.github/workflows/`၊ `docker-compose.dev.yml`၊ `Makefile`၊ `.gitleaks.toml`၊ `docs/production-guide/evidence/G0.md`၊ `EXECUTION-PLAN.md`/`SESSION-STATE.md`/`CHANGELOG.md` များကို မတွေ့ရပါ။ ထို့ကြောင့် "အသစ် ထည့်ပြီး" ဆိုသော အချက်များကို verified အဖြစ် မမှတ်ရပါ — owner အတည်ပြုချက်/artifact လိုသည်။
> *(Update 2026-12-16: `origin/main` သည် `7128610` — PR #4 (`9ff8e45`, ဤ guide နှင့် Master Guide v1.3.1) နှင့် PR #5 (`7128610`, G0 evidence record) merge ပြီးဖြစ်သည်။ Tracked tree တွင် code/CI ဖိုင်များ (`backend/`, `.github/workflows/`, `docker-compose.dev.yml`, `Makefile`, `.gitleaks.toml` စသည်) မရောက်သေးပါ။)*

| အရာ | အခြေအနေ | မှတ်ချက် |
|---|---|---|
| စည်းမျဉ်း + လမ်းညွှန် စာရွက်စာတမ်း | Canonical rules: `RULES.md` v0.5 + `00`–`06` + `OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15) — `rules/` သည် `b08a5cb` တွင် git history သာ; Master Guide v1.3.1 (canonical-aligned, 2026-12-16) | guide-local "C-01..C-16 အားလုံး ပိတ်ပြီး" သည် canonical record မရှိ — `PROPOSED` သာ; `[O]-07`/`RD-021` store payments `OPEN`; `O-11` `applicationId` `PENDING`; `RD-027` scope; `RD-043` retention |
| `backend/`, `apps/mobile/`, `apps/dashboard/`, `contracts/`, `scripts/`, `deploy/` | ဤ repo snapshot တွင် မတွေ့ရ (guide ရေးစဉ် sandbox တွင် folder သာ ရှိ၊ ကုဒ် မရှိ — ဟုဆို) | `go.mod` မရှိသေးပါ — မစစ်ဆေးနိုင်ပါ (`[H]` unverified) |
| CI | guide ဆို `verify.yml` အသစ် ထည့်ပြီး | ဤ repo snapshot တွင် `.github/workflows/` မရှိပါ — unverified; job များ guard ဖြင့် ခေတ္တပိတ်ထားဆိုသည်မှာ `PROPOSED` |
| Local DB | guide ဆို `docker-compose.dev.yml` အသစ် ထည့်ပြီး | ဤ repo snapshot တွင် မတွေ့ရပါ — unverified; Postgres 5434 / Redis 6380 သည် `PROPOSED` |
| Env template | guide ဆို `.env.example` အသစ် ထည့်ပြီး | ဤ repo snapshot တွင် မတွေ့ရပါ — unverified; တန်ဖိုးအမှန် မပါဝင်ရ (secret masking) |
| Gate evidence | guide ဆို `docs/production-guide/evidence/G0.md` | ဤ repo snapshot တွင် `docs/production-guide/` ၌ `README.md` သာ ရှိသည် — မတွေ့ရပါ; အလွတ် template/row အားလုံး TODO ဖြစ်ကြောင်း မစစ်ဆေးနိုင်ပါ |
| `go` / `docker` | ဒီ sandbox မှာ မရှိ | အောက်ပါ command များကို သင့်စက်တွင် run ရမည် (သင့်စက်တွင် Go 1.27.4 / Docker ရှိကြောင်း သီးခြားစစ်ဆေးပါ) |

> အရေးကြီး — ဒီ sandbox တွင် Go နှင့် Docker မရှိပါ။ ထို့ကြောင့် ဤနေရာမှ "compile အောင်ပြီ" သို့မဟုတ်
> "DB မြှင့်တင်အောင်ပြီ" ဟု ဘယ်တော့မှ မဆိုနိုင်ပါ။ စစ်ဆေးနိုင်သည်မှာ YAML/Markdown သဒ္ဒါသာ ဖြစ်သည်။
> "local green is not evidence" — အထောက်အထားဆိုသည်မှာ commit SHA + CI run + artifact သုံးခုတွဲသာ။
>
> **Canonical မှတ်ချက်:** `G0` နှင့် `G1`–`G8` သည် guide-local working label များသာဖြစ်သည်။ Owner-ratified gate အမည်များမှာ `RD-037` — Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout။ Row တစ်ခုကို artifact မရှိဘဲ PASS မရေးရ (`GOV-09`); `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`)။

### 1.1 G0 evidence record — verified findings (2026-12-16)

> **မှတ်ချက်:** အောက်ပါအချက်များသည် `docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md` (guide-local evidence record; PR #5 ဖြင့် `7128610` တွင် tracked) ကို ဤ repo (`NexusAppBuilder/nexus-production`) နှင့် gh/git ဖြင့် တိုက်စစ်ထားသည့် ရလဒ်များဖြစ်သည် — guide-local `PROPOSED`၊ canonical decision မဟုတ်။

| အချက် | Verify ရလဒ် (2026-12-16) |
|---|---|
| Candidate SHA `aacdcce34ae59b5f6f327d41b882f88f24645cfc` | ဤ repo ၏ history တွင် **မရှိပါ** (`git cat-file` → not found; commits 43 at `7128610`) — အခြား repo snapshot ၏ SHA ဖြစ်သည် |
| CI run `49642488140` | repo `cmasoftwarecom-cell/Nexus` တွင် ရှိသည် — workflow `verify`, conclusion `success`, headSha `aacdcce…` (gh verified); ဤ repo ၏ Actions တွင် HTTP 404 |
| "PR #1 draft — `docs/rules-v1`" | ဤ repo ၏ PR #1 သည် `ci/g0-supply-chain` (`MERGED`) — မကိုက်ညီပါ |
| Evidence row 1/2/4/5 (`PASS`) | အခြား repo snapshot အတွက် **provenance သာ** — ဤ repo ၏ tracked tree တွင် `backend/`, `scripts/backup-restore-drill.sh`, `.github/workflows/verify.yml`, `.gitleaks.toml` မရှိသဖြင့် ဤ repo ၏ ဂိတ်အထောက်အထားအဖြစ် မမှတ်ရ (`GOV-09`) |
| Evidence row 3, 6 | evidence record အရ `OPEN` (Docker host / staging host မရှိသေးဟု ဆို) — ဤ repo တွင် `docker-compose.dev.yml`/staging artifact မရှိသဖြင့် ဤ repo ၌ သီးခြား စစ်ဆေးထားခြင်း မရှိပါ (`[H]` unverified) |
| Evidence row 7 | `OPEN`/unverified — ဤ repo ၌ protection/rulesets API သည် HTTP 403 (plan limitation: "Upgrade to GitHub Pro or make this repository public") ပြန်သည်; ဖိုင်ပါ `404 Branch not protected`/`[]` နှင့် မတူပါ |
| Local secret scan "23 commits" | ထို snapshot အတွက်သာ — ဤ repo တွင် commits 43 at `7128610` (41 at `9ff8e45`; 2026-12-16); ဤ repo အတွက် gitleaks output မှတ်ထားခြင်း မရှိပါ |
| ဂိတ်အခြေအနေ | **G0 မပိတ်သေးပါ။** Row တစ်ခု ပိတ်မည်ဆိုလျှင် ဤ repo ၏ လက်ရှိ SHA ပေါ်တွင် ပြန်လည် run ပြီး commit SHA + CI run URL + artifact ကို ဤ repo အတွင်း မှတ်ရမည်; sign-off ကို Engineering/Product/Owner ကိုယ်တိုင် ဖြည့်ရမည် (`GOV-04`) |

## 2. ကြိုတင်လိုအပ်ချက်

```bash
go version        # go1.27.1 linux/amd64 ဖြစ်ရမည်
docker version    # engine 20.10+ နှင့် compose v2
psql --version    # client 16.x
gh --version
```

မရှိသေးလျှင် Go 1.27.1 ကို တရားဝင် tarball ဖြင့် တပ်ဆင်ပါ။ Docker မရှိလျှင် G0 ကို မစတင်ပါနှင့် —
compose boot နှင့် migrate-fresh သည် ဂိတ်၏ တစ်ဝက်ဖြစ်သည်။

> **Canonical မှတ်ချက်:** toolchain version များ (Go 1.27.1, Docker 20.10+/compose v2, psql 16.x) သည် guide-local လိုအပ်ချက်များ (`PROPOSED`) ဖြစ်ပြီး canonical decision မဟုတ်ပါ။ Stack သည် `[O]-01` (`APPROVED`) — Go + GraphQL BFF + Flutter Web dashboard + GCP KMS — ကို လိုက်နာရမည်။ သင့်စက်တွင် ရှိသည့် version ကို `go version` ဖြင့် စစ်ပြီး ရလဒ်ကို မှတ်ပါ — ခန့်မှန်း၍ မရေးပါ (`GOV-09`)။

## 3. အဆင့် ၁ — branch နှင့် environment

```bash
git switch -c feat/phase0-bootstrap
cp .env.example .env          # .env ကို commit မလုပ်ပါ
openssl rand -base64 48       # NEXUS_JWT_SECRET
openssl rand -base64 48       # NEXUS_REFRESH_PEPPER
openssl rand -base64 48       # NEXUS_DEVICE_AUTH_SECRET
```

တန်ဖိုးသုံးခုကို `.env` ထဲသာ ထည့်ပါ။ commit မလုပ်ပါ၊ chat မှာ မကူးပါ၊ screenshot မရိုက်ပါ။

> **Canonical မှတ်ချက်:** အထက်ပါ variable နာမည်များ (`NEXUS_JWT_SECRET`, `NEXUS_REFRESH_PEPPER`, `NEXUS_DEVICE_AUTH_SECRET`) နှင့် `.env.example` သည် guide-local `PROPOSED` ဖြစ်ပြီး canonical record မရှိပါ။ ဤ repo snapshot တွင် `.env.example` မရှိပါ။ Guide set ၏ env စာရင်း (`project-building/00-foundations/02-DEVELOPMENT.md` — ဥပမာ `NEXUS_JWT_PRIVATE_KEY_FILE`, `NEXUS_DB_DSN`, `NEXUS_DB_MIGRATE_DSN`) နှင့် နာမည်များ မကိုက်ညီပါ — naming/storage ကို `[O]-01` (GCP KMS) နှင့် `[O]-09` (session policy — access 15 min / refresh 30 days / idle 30 days / absolute cap 90 days; single-use rotation; reuse → family revoke + user notified) အောက်တွင် ပြန်ညှိရမည်။ `[O]-09` က token internals ဖြစ်သော JWT EdDSA၊ opaque 32-byte refresh store၊ `sid` denylist ကို `[P]` `PROPOSED` အဖြစ်သာ ထားသည် — approved မဟုတ်။ Secret တန်ဖိုးများကို commit/chat/log/screenshot တွင် မဖော်ပြရ (secret masking)။

## 4. အဆင့် ၂ — local stack ကို မြှောက်ပါ

```bash
make up        # docker compose -f docker-compose.dev.yml up -d
make status    # postgres နှင့် redis နှစ်ခုလုံး healthy ဖြစ်ရမည်
```

မျှော်မှန်းရလဒ်: `nexus-dev-postgres` နှင့် `nexus-dev-redis` သည် `healthy`။
မဖြစ်လျှင် `docker compose -f docker-compose.dev.yml logs postgres` ကို ကြည့်ပါ။ Port ထပ်နေလျှင်
(`5434`/`6380` အသုံးပြုနေလျှင်) compose ဖိုင်၏ port ကို မပြောင်းဘဲ ရှေ့တွင် run နေသော process ကို ပိတ်ပါ။

> **Canonical မှတ်ချက်:** `docker-compose.dev.yml` နှင့် `Makefile` သည် ဤ repo snapshot တွင် မတွေ့ရပါ — "အသစ် ထည့်ပြီး" ဆိုသောအချက်ကို artifact မရှိဘဲ verified မမှတ်ရ (`[H]` unverified)။ Port `5434`/`6380` နှင့် dev stack ဖော်ပြချက်သည် `project-building/00-foundations/02-DEVELOPMENT.md` ၏ dev setup နှင့် ကိုက်ညီသော်လည်း ဖိုင်တည်ရှိမှုကို commit SHA ဖြင့် သက်သေပြရမည်။ PostGIS image သည် `PROPOSED` — canonical location-privacy က တိကျသော GPS coordinate/`geometry` column များကို မသိမ်းရဟု ဆိုသည် (`[O]-08`/`RD-032`; `03-DATABASE.md` §1.4, `08-SECURITY-PRIVACY.md` §5)။

## 5. အဆင့် ၃ — DB role များ

`backend/deploy/init-roles.sql` ကို `project-building/01-database/03-DATABASE.md` ပါ role စာရင်းအတိုင်း ရေးပါ။
Guide set ၏ စာရင်းမှာ **`nexus_owner`** (migration/DDL သာ၊ service မသုံး)၊ **`nexus_app`** (runtime DML, `NOBYPASSRLS` — RLS enforced)၊
**`nexus_moderator`** (Super Dashboard admin API — ဖတ်ရှုခြင်း + moderation functions သာ, `BYPASSRLS`)၊ **`nexus_social`** နှင့် **`nexus_dating`**
(integration tests / service test harness — test env သာ) ဟူ၍ ငါးမျိုးဖြစ်သည် (guide set အလွှာ ၄ — `PROPOSED`)။
*(မူရင်းစာတန်းပါ "owner / app / readonly သုံးမျိုး" သည် guide set နှင့် မကိုက်ညီပါ — guide set ၏ ငါးမျိုးစာရင်းကို လိုက်နာပါ;
`backend/deploy/init-roles.sql` သည် ဤ repo snapshot တွင် မတွေ့ရပါ။)* Production service များသည် `nexus_owner` ဖြင့် ဘယ်တော့မှ မချိတ်ရ။ ထို့နောက်:

```bash
make roles
make psql   # \du ဖြင့် role များ စစ်ပါ
```

`make roles` သည် ဖိုင်မရှိသေးလျှင် ရပ်ပြီး လိုအပ်သည်ကို ပြောပါလိမ့်မည် — သို့သော် `Makefile` ကိုယ်တိုင်လည်း ဤ repo snapshot တွင် မရှိပါ (`[H]` unverified)။

## 6. အဆင့် ၄ — module အရိုးစု

`project-building/00-foundations/02-DEVELOPMENT.md` §1 ပါ layout အတိုင်း (နာမည်များ မပြောင်းပါ):

```bash
go work init
cd backend && go mod init nexus
mkdir -p cmd/bff cmd/social cmd/dating cmd/worker cmd/migrate cmd/seed \
         internal deploy tests/integration
```

`go.work` တွင် `./backend` (နှင့် `02-DEVELOPMENT.md` §1 အရ `./tools`) ကို ထည့်ပါ။ `backend/go.mod` ရောက်သည်နှင့် CI ၏ `backend` job သည်
အလိုအလျောက် အသက်ဝင်လာမည် (guard ကို ဖျက်ရန် မလိုပါ)။

> **Canonical မှတ်ချက်:** guide set (`02-DEVELOPMENT.md` §1) ၏ `backend/go.mod` သည် `module nexus` ဖြစ်သည်။ မူရင်းစာတန်းပါ `github.com/cmasoftwarecom-cell/Nexus/backend` သည် guide set နှင့် မကိုက်ညီသဖြင့် `module nexus` သို့ ပြောင်းထားသည် — repository URL/path ကို owner မဆုံးဖြတ်ရသေးသဖြင့် `PROPOSED` သာ (`GOV-09`)။ `go.work`၊ `backend/go.mod`၊ `cmd/…` folder များသည် ဤ repo snapshot တွင် မရှိသေးပါ။

## 7. အဆင့် ၅ — migration အလွှာ အစ

ပထမဆုံး migration သည် `012_ops_foundation.sql` (`ops`/`app` schemas — townships, audit, reports, moderation, config, outbox, idempotency, job_runs;
`project-building/01-database/03-DATABASE.md` §4)။ မူရင်းစာတန်းပါ "C-16 ဆုံးဖြတ်ချက်" သည် canonical decision record မရှိပါ — `PROPOSED` (guide-local) သာ။
`cmd/migrate` ကို အရင်ရေးပြီး အောက်ပါအတိုင်း သက်သေပြပါ:

```bash
make migrate-fresh
```

မျှော်မှန်းရလဒ်: `nexus_fresh` database အသစ်တွင် 012 အထိ error မရှိ တက်သည်၊ version သည် `12` ဖြစ်သည်။
ဤသည်မှာ G0 row 2 ၏ အထောက်အထား ဖြစ်သည် — သို့သော် run log သို့မဟုတ် CI step output ကို commit SHA နှင့်တွဲ၍ မှတ်ထားမှသာ အထောက်အထား ဖြစ်သည် (`GOV-09`)။
`Makefile` နှင့် `cmd/migrate` သည် ဤ repo snapshot တွင် မတွေ့ရပါ — `[H]` unverified။

## 8. အဆင့် ၆ — CI ကို အသက်သွင်းပါ

`.github/workflows/verify.yml` တွင် job နှစ်မျိုး ရှိသည်:

- **အမြဲ run**: `docs` (merge marker၊ ဖိုင်တည်ရှိမှု၊ canonical state မပါသော row မရှိမှု၊ secret ပုံစံ) နှင့် `security`။
  *(မူရင်းစာတန်းပါ "`[OPEN]` C row မရှိမှု" သည် guide-local C-row များအတွက်သာ; canonical state များမှာ `RULES.md` §4 — `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`; `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ်။)*
- **ကုဒ်ရှိမှ run**: `backend` (`gofmt`/`go vet`/staticcheck/govulncheck/migrate-fresh/`-race` tests)၊
  `mobile`၊ `dashboard`။ `detect` job က ဖိုင်ရှိမှ `true` ပေးသည်။

ပထမ PR တွင် `docs` job အစိမ်းရမည်။ ကုဒ် မရှိသေးသော job များ "skipped" ဖြစ်နေခြင်းသည် မှန်ကန်သည်။
branch protection တွင် required check အဖြစ် `docs` နှင့် `security` ကို သတ်မှတ်ပါ၊ ကုဒ် job များကို
ကုဒ်ရောက်ပြီးမှ required ပြုလုပ်ပါ။

> **Canonical မှတ်ချက်:** `.github/workflows/verify.yml` သည် ဤ repo snapshot တွင် မတွေ့ရပါ — "အသစ် ထည့်ပြီး" ဆိုသောအချက်ကို artifact (commit SHA + CI run URL) မရှိဘဲ verified မမှတ်ရ (`[H]` unverified)။ CI run မရှိသေးသမှ် "local green" သည် ဂိတ်အထောက်အထား မဟုတ်ပါ။

## 9. အဆင့် ၇ — G0 အထောက်အထား ဖြည့်ပါ

`docs/production-guide/evidence/G0.md` ရှိ row တစ်ခုချင်းစီအတွက် **command နှင့် output** ကို ကူးထည့်ပါ။
ဖတ်ကြည့်ပြီး PASS ဟု မရေးပါနှင့်။ Row တစ်ခုတွင် artifact မရှိလျှင် ထို row သည် မပိတ်သေးပါ။

> **Canonical မှတ်ချက်:** `13-QA-RELEASE-GATES.md:471` က evidence လမ်းကြောင်းကို `docs/production-guide/evidence/G0.md … G8.md` ဟု ဖော်ပြသည် (guide set အလွှာ ၄ — `PROPOSED`)။ ဤ repo snapshot တွင် `docs/production-guide/` ၌ `README.md` သာ ရှိပြီး evidence folder တွင် `evidence/.gitkeep` သာ ရှိသည် — `G0.md` မတွေ့ရပါ။
> အထောက်အထားတစ်ခုစီသည် **commit SHA + CI run URL + artifact** တွဲရမည်; row တစ်ခုကို artifact မရှိဘဲ PASS မရေးရ (`GOV-09`); `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`)။ Evidence ဖိုင်ကို commit လုပ်ပြီးမှသာ ဂိတ်အထောက်အထား ဖြစ်သည် — chat မှာ ရေးသားခြင်းသည် evidence မဟုတ်ပါ။

| Row | လိုအပ်သော artifact |
|---|---|
| 1 CI checks | `verify` run URL + commit SHA |
| 2 migrate-fresh | run log သို့မဟုတ် CI step output |
| 3 compose boot | `make status` output (healthy နှစ်ခု) |
| 4 backup/restore drill | drill script + နှစ်ကြိမ် row count နှိုင်းယှဉ်ချက် |
| 5 secrets scan | gitleaks output (`no leaks found`) — `.gitleaks.toml` ပါ allowlist နှစ်ကြောင်းသာ ကင်းလွတ်သည် |
| 6 staging health | `curl -fsS $STAGING/healthz` output |
| 7 branch protection | settings screenshot (Dependency graph ကိုလည်း ဖွင့်ထားရမည်) |

> **Canonical မှတ်ချက်:** အထက်ပါ row များ၏ artifact သတ်မှတ်ချက်သည် guide-local `PROPOSED` ဖြစ်သည်။ `.gitleaks.toml` (allowlist နှစ်ကြောင်း) နှင့် `verify.yml` သည် ဤ repo snapshot တွင် မတွေ့ရပါ — `[H]` unverified။ ဂိတ်အမည် `G0`/`G8` သည် guide-local working label ဖြစ်ပြီး `RD-037` ၏ ratified gate အမည်များနှင့် ရောမရ။ Store payments (`[O]-07`/`RD-021` `OPEN`) နှင့် canonical `O-11` `applicationId` (`PENDING`, `APK-02`) သည် ဤဂိတ်၏ row များတွင် မပါဝင်သော်လည်း သက်ဆိုင်ရာ store/G8 အလုပ်များကို ပိတ်ထားသည်။

> **လက်ရှိ evidence record (2026-12-16): `docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md` (`7128610` တွင် tracked) သည် row 1/2/4/5 ကို PASS ဟု မှတ်ထားသော်လည်း ၎င်း၏ candidate SHA `aacdcce…` နှင့် CI run `49642488140` သည် အခြား repo (`cmasoftwarecom-cell/Nexus`) ၏ snapshot ဖြစ်သည် — ဤ repo တွင် ထို SHA မရှိသဖြင့် provenance သာ။ Row 3 နှင့် 6 သည် `OPEN`; row 7 သည် ဤ repo ၌ protection/rulesets API HTTP 403 (plan limitation) ကြောင့် unverified။ အသေးစိတ်ကို §1.1 တွင် ကြည့်ပါ။**

## 10. အဆင့် ၈ — အခြေအနေ စာရွက်များ ပြင်ပါ

G0 ပိတ်သောအခါ `EXECUTION-PLAN.md` နှင့် `SESSION-STATE.md` ရှိ Phase 0 status ကို
`Blocked` မှ `Done — evidence: <G0 link>` သို့ ပြောင်းပါ။ `CHANGELOG.md` တွင် တစ်ကြောင်း ထည့်ပါ။
ဤသုံးခုမပြင်ဘဲ ဂိတ်ပိတ်သည်ဟု မဆိုပါနှင့်။

> **Canonical မှတ်ချက်:** `EXECUTION-PLAN.md`၊ `SESSION-STATE.md`၊ `CHANGELOG.md` များသည် ဤ repo snapshot တွင် tracked/မတွေ့ရပါ — အထက်ပါ "ပြင်ပါ" အဆင့်ကို ဤ repo ပေါ်တွင် တိုက်ရိုက် မလုပ်နိုင်ပါ။ ဂိတ်အခြေအနေ ပြောင်းလဲမှုကို owner decision record (`GOV-02` အကွက်များ — decision ID, owner, date, state, source) နှင့် evidence link တွဲ၍ မှတ်ရမည်; agent ကိုယ်တိုင် `PROPOSED` → `APPROVED` မမြှင့်နိုင် (`GOV-04`)။ Evidence/record မရှိဘဲ "Done" မရေးရ (`GOV-09`, `GOV-10`)။

## 11. ဘယ်ဖိုင်က ဘာအတွက်

| ဖိုင် | တာဝန် | Repo snapshot (`origin/main` `7128610`, 2026-12-16) |
|---|---|---|
| `docker-compose.dev.yml` | Postgres 16-3.4 (PostGIS — `PROPOSED`) + Redis 7၊ port 5434/6380၊ healthcheck | မတွေ့ရ — `[H]` unverified |
| `.env.example` | BFF ဖတ်မည့် variable အားလုံး၊ တန်ဖိုးအလွတ် (`PROPOSED`; guide set env စာရင်းနှင့် နာမည်များ ပြန်ညှိရမည်) | မတွေ့ရ — `[H]` unverified |
| `Makefile` | `up/down/status/psql/roles/migrate/migrate-fresh/test/open-items` (`PROPOSED`) | မတွေ့ရ — `[H]` unverified |
| `.github/workflows/verify.yml` | `docs`+`security` အမြဲ၊ ကုဒ် job များ guard ဖြင့် (`PROPOSED`) | မတွေ့ရ — `[H]` unverified |
| `docs/production-guide/evidence/G0.md` | ဂိတ်အထောက်အထား ဇယား (`PROPOSED`; `13-QA-RELEASE-GATES.md:471` က ဤလမ်းကြောင်းကို ဖော်ပြသည်) | မတွေ့ရ (`docs/production-guide/` ၌ `README.md` သာ) |
| `.gitleaks.toml` | default rule များ + API ဥပမာ string နှစ်ခုအတွက် ကျဉ်းမြောင်းသော allowlist (`PROPOSED`) | မတွေ့ရ — `[H]` unverified |
| `docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md` | guide-local evidence record (canonical-aligned 2026-12-16; `PROPOSED`) — §1.1 verified findings ပါ | tracked (PR #5, `7128610`); row 1/2/4/5 သည် အခြား repo snapshot ၏ provenance သာ |

## 12. မလုပ်ရမည့်အရာများ

- `main` သို့ တိုက်ရိုက် push မလုပ်ပါ။ PR ဖြင့်သာ။
- `.env`, key, token, password ကို commit/chat/screenshot မလုပ်ပါ (secret masking)။
- artifact မရှိဘဲ ဂိတ် row ကို PASS မလုပ်ပါ (`GOV-09`)။
- ဂိတ်အသစ် (G9 စသည်) ကို ကိုယ့်သဘောဖြင့် မထည့်ပါ၊ ratified gate အမည်များ (`RD-037` — Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout) ကိုလည်း မပြောင်းရ။ ကွဲလွဲမှုတွေ့လျှင် record လုပ်ပြီး owner ကို မေးပါ (`GOV-05`, `GOV-07`)။
- Phase 1 ကို G0 မပိတ်ဘဲ မစပါ။
- `PROPOSED` ကို `APPROVED` သို့ agent ကိုယ်တိုင် မမြှင့်ရ (`GOV-04`); owner decision ID မပါသော `[O]` သည် `PROPOSED` သာ (`RULES.md` §4.1)။ ဆုံးဖြတ်ချက်/ID/တန်ဖိုး/စမ်းသပ်မှုရလဒ် မဖန်တီးရ (`GOV-09`)။
- `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`) — store payments `[O]-07`/`RD-021` `OPEN` (G8/store submission ပိတ်၊ ဝယ်ယူမှု UI မရ); canonical `O-11` `applicationId` `PENDING` (`APK-02` — Play Console app ဖန်တီးခြင်း/APK-AAB upload မရ); `O-17`/`LEG-01`–`LEG-03` counsel `PENDING`။
- `RD-027` scope — ledger/points/vouchers/boosts/business posts/marketplace ကို v1 တွင် မတည်ဆောက်ရ။
- `[GAP]` ဖြစ်သော test case များ (`T-21`…`T-35`) ကို မဖန်တီးရ (`REL-14`); `T-1`…`T-20` သာ authoritative။
- Archive ကို ထိန်းသိမ်းရ (`REPO-14`) — `rules/` ကို git history မှ မဖျက်ရ၊ working tree သို့ ပြန်ထည့်လိုပါက owner ဆုံးဖြတ်ချက် လိုသည်။

## 13. နောက်တစ်ဆင့်

G0 ပိတ်ပြီးနောက် Phase 1 (identity) — `013_identity.sql` (`identity` schema: users, oauth identities, devices, migrations, sessions, settings, staff, deletions — `project-building/01-database/03-DATABASE.md` §5), device-bound guest account,
refresh rotation, RLS policy များ။ ထို phase အတွက် လမ်းညွှန်ကို `docs/build-kit/PHASE-1-GUIDE.md` အဖြစ်
ဆက်ရေးနိုင်သည် (ဤ repo snapshot တွင် `docs/build-kit/` မတွေ့ရပါ)။ ယခု ဦးစားပေးမှာ G0 ကို အထောက်အထားနှင့် ပိတ်ခြင်း ဖြစ်သည်။

> **Canonical မှတ်ချက် (Phase 1 အတွက်):**
>
> - **Identity corpus (အခြေခံမူ — `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`):** အလွှာသုံးခု — Device Binding / Provider Identity / Nexus Account။ Welcome screen: Android = Google + Guest; iOS = Google + Apple + Guest (Sign in with Apple မဖြစ်မနေ)။ Phone column မရှိ (`users.phone` ဖျက်ပြီး); OTP/SMS/typed-code လမ်းကြောင်း လုံးဝမရ — `SEC-02`/`RD-028` (removed endpoints သည် not-found ပြန်ရမည်)။ `device_bindings` PK = "ဖုန်း ၁ = binding ၁"; `auth_identities` PK = "Google/Apple ၁ = အကောင့် ၁"။ Apple "Hide My Email" relay သည် identity မဟုတ်; email ကို notification အတွက်လိုမှသာ သိမ်းသည်။ Account transfer QR token = 120 s single-use (server-side verification)။
> - **Session policy — `[O]-09` (`APPROVED`):** access 15 min / refresh 30 days / idle 30 days / absolute cap 90 days; refresh single-use rotation; reuse → family revoke + user notified; sign-out-others → session revoke + `resume_allowed=false`။ Token internals (JWT EdDSA, opaque 32-byte refresh store, `sid` denylist) သည် `[P]` `PROPOSED` — approved မဟုတ်။ **`RD-036`:** အသုံးပြုသူတစ်ဦးလျှင် active session အများဆုံး ၁၀ ခု။
> - **Attestation (`[O]-04`/`[O]-05`, `RD-030`):** Play Integrity (Android) + App Attest (iOS) သည် risk signal သာ — hard gate မဟုတ်။
> - **Tests:** `T-1`…`T-20` သာ authoritative (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md:128–153`); `T-21`…`T-35` သည် `[GAP]` — မဖန်တီးရ (`REL-14`)။
