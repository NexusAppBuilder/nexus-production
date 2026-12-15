# Nexus Project Master Guide

**မြန်မာဘာသာ စုစည်းလမ်းညွှန် — v1.3.1 (canonical-aligned, 2026-12-16)**

> v1.3.1 — **canonical rules alignment**: ratified program rules (`rules/RULES.md` + `00`–`06`, Owner-ratified 2026-12-15) နှင့် `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15) အတိုင်း ပြန်ညှိထားသည် — precedence, state vocabulary, change control, ID namespaces, stack (`[O]-01`), identity/session (`[O]-09`, `RD-036`, `RD-028`), attestation (`RD-030`), Nearby (`[O]-08`, `RD-029`, `RD-031`–`RD-035`), retention (`RD-043`), gate names (`RD-037`), targets (`[O]-10`), scope (`RD-027`)။ 2026-12-16 `[RATIFIED]`/`[CLOSED]` အဆိုများကို `PROPOSED` (owner decision not recorded) အဖြစ် ပြန်သတ်မှတ်ထားသည်။
> v1.3 — **D-021 = B** (app အပြင်တွင် ရောင်း၊ app တွင် buy CTA မရှိ)၊ R-20 အသစ်၊ O-11 (counsel စာဖြင့် အတည်ပြုချက်) ထည့်ပြီး။ — **D-021=B နှင့် O-11 အမည်များသည် canonical register တွင် မမှတ်တမ်းတင်ရသေးပါ** (အောက်ပါ Notice ကြည့်)။
> v1.2 — C-01..C-16 အားလုံး ပိတ်ပြီး။ v1.1 တွင် migration ladder ကို 012–022 သို့ ပြင်၊ restore drill ကို လစဉ် ဟု ပြင်။ v1.2 တွင် C-15 (staged rollout လေးဆင့်) နှင့် C-16 (`012_ops_foundation.sql`) ကို owner ဆုံးဖြတ်ချက်ဖြင့် `[RATIFIED]`။ — **2026-12-16 `[RATIFIED]` အဆိုများကို canonical register နှင့် မတွေ့ရသေးပါ**။

> ဤစာတမ်းသည် `docs/production-guide/` တွင် သတ်မှတ်ထားသည့် Part 00–15 အားလုံးကို တစ်အုပ်တည်းသော လမ်းညွှန်အဖြစ် စုစည်းထားသည်။ မူရင်းစာတမ်းများကို အစားထိုးခြင်းမဟုတ်၊ ဖတ်ရလွယ်ကူပြီး ဆုံးဖြတ်ချက်ယူရလွယ်ကူသော အခြေအနေတစ်ခုအဖြစ် ပြန်လည်စီစဉ်ထားခြင်းဖြစ်သည်။ **ကွဲလွဲမှုရှိပါက canonical အစဉ် (အောက်ပါ Notice) က ဆုံးဖြတ်သည် — မူရင်း Part နှင့် `AGENTS.md` သည် layer 4 သာ ဖြစ်သည်။**

> **⚠ Canonical alignment notice (2026-12-16).** ဤစာတမ်းသည် **technical guide proposal** (precedence layer 4) ဖြစ်ပြီး authority မဟုတ်ပါ။ ကွဲလွဲမှုရှိပါက **`rules/OWNER-DECISIONS.md` (owner written decision) > owner corpus (`Baseline/`) > `rules/RULES.md` + `rules/00`–`06` (`APPROVED`, Owner-ratified 2026-12-15) > ဤစာတမ်း/`AGENTS.md`/guide > repository code (evidence only)** အစဉ်အတိုင်း ဆုံးဖြတ်သည် (`rules/RULES.md` §3; `RD-026`; layer 3 ကို `RD-041` ဖြင့် အလွတ်ထားသည်)။
>
> - **States (`RULES.md` §4):** `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`။ `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ် — named owner decision ID ရှိမှသာ `APPROVED` ဖြစ်သည်။ Named ID မရှိသော `[O]`/`[RATIFIED]`/`[CLOSED]` သည် `PROPOSED` သာ (`GOV-04`; မိမိကိုယ်တိုင် promote မလုပ်ရ)။
> - **Unrecorded 2026-12-16 claims:** `D-021 = B`, `C-01`/`C-06`/`C-07`/`C-09`/`C-10`/`C-11`/`C-12`/`C-14`/`C-15`/`C-16` `[RATIFIED] — 2026-12-16` ဆိုသည့် အဆိုများကို `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15 အထိ) တွင် မတွေ့ရပါ။ ထို့ကြောင့် ၎င်းတို့ကို **`PROPOSED` — owner decision not recorded** အဖြစ်သာ ဖော်ပြထားသည်။ Owner က `GOV-02` record အသစ်ဖြင့် မှတ်တမ်းတင်မှသာ authority ရမည်။
> - **Store payments:** `[O]-07` / `RD-021` (2026-12-15) အရ store payments သည် **`OPEN`** — G8 နှင့် store submissions ကို block လုပ်ပြီး purchase UI မရှိရ။ ဤစာတမ်းရှိ payment option များသည် `PROPOSED` technical proposal သာ။
> - **Scope (`RD-027`, 2026-12-15):** ledger, points, vouchers, boosts, business posts, marketplace ကို **v1 မှ ချန်လှပ်ထားသည်**။ ဤစာတမ်းရှိ ထိုအပိုင်းများသည် v1 အတွက် out-of-scope `PROPOSED` design သာ — v1 တွင် မတည်ဆောက်ရ။
> - **ID namespaces:** ဤစာတမ်း၏ `D-001…D-021`, `C-01…C-16`, `R-01…R-20`, `O-01…O-11`, `G-Oxx`, `INV-xx`, `NFR-xx`, `S-xx`, `G0–G8` သည် **compilation-local labels** ဖြစ်ပြီး canonical IDs မဟုတ်ပါ။ Canonical IDs မှာ `rules/OWNER-DECISIONS.md` (`RD-xx`, `[O]-xx`) နှင့် rules `00`–`06` (`GOV-xx`, `ARC-xx`, `PERF-xx`, `SEC-xx`, `REL-xx`, `REPO-xx`) ဖြစ်သည်။ ထပ်နေသော ID (ဥပမာ canonical `O-11` = `applicationId` ↔ Play Console `PENDING`, `APK-02`) ကို canonical အဓိပ္ပာယ်ဖြင့်သာ သုံးရမည်။
> - **Source files:** ဤစာတမ်းကိုးကားသည့် `docs/production-guide/` Part 00–15 သည် လက်ရှိ repo tree တွင် `README.md` တစ်ခုသာ ရှိသည်; guide set သည် `project-building/` တွင် ရှိသည်။ canonical rules များ (`RULES.md`, `00`–`06`, `OWNER-DECISIONS.md`, `SHA256SUMS`) သည် `rules/` မှ `b08a5cb` (owner instruction) တွင် working tree မှ ဖယ်ပြီး git history တွင်သာ ထားသည်။

---

## 0.1 ဤစာအုပ်ကို ဘယ်လိုအသုံးပြုမလဲ

| ဖတ်သူ | စတင်ဖတ်ရန် | ရည်ရွယ်ချက် |
|---|---|---|
| Owner / ဆုံးဖြတ်ချက်ချသူ | အပိုင်း ၁၊ ၂၊ ၃၊ ၁၈ | ဘာကို ဘာကြောင့် ဆုံးဖြတ်ထားသည်၊ ဘယ်အရာက မဖြစ်မနေ လိုက်နာရမည် |
| Backend engineer | အပိုင်း ၅–၈၊ ၁၁–၁၃ | ဘယ်လို service၊ ဘယ် schema၊ ဘယ် transaction ပုံစံ |
| Mobile engineer | အပိုင်း ၉၊ ၁၅၊ ၁၆ | Tier gating၊ privacy၊ offline၊ signing၊ store |
| Ops / on-call | အပိုင်း ၁၂၊ ၁၉ | Host၊ deploy၊ rollback၊ SLO၊ runbook |
| QA | အပိုင်း ၁၅ | Gate တစ်ခုကို ဘယ်လို ပိတ်မလဲ၊ ဘယ် evidence လိုမလဲ |
| AI agent | အပိုင်း ၂၊ ၃၊ ၁၈ + `rules/` | ဘယ်အလုပ်ကို ဘယ်အခြေအနေအထိ လုပ်ခွင့်ရှိသည် |

ဖတ်ပုံအဆင့်။ ပထမအကြိမ်တွင် အပိုင်း ၁ → ၂ → ၃ → ၅ → ၁၅ → ၁၈ ကို အစဉ်လိုက်ဖတ်ပါ။ ထို့နောက် မိမိတာဝန်နှင့် သက်ဆိုင်ရာ အပိုင်းကို ပြန်ဖတ်ပါ။ အပိုင်း ၂၀ (source map) က မူရင်း Part သို့ ပြန်ညွှန်းပေးသည်။

---

## 0.2 စာတမ်းအခြေအနေ (Document status)

| အချက် | တန်ဖိုး |
|---|---|
| မူရင်းစာတမ်း | `docs/production-guide/` Part 00–15 (သမိုင်းမှတ်တမ်း; လက်ရှိ tree တွင် `README.md` သာ ရှိ) နှင့် `project-building/` guide set |
| မူရင်း version | 1.0 |
| မူရင်းရက်စွဲ | 2026-12-05 |
| ဤစုစည်းမှု version | 1.3.1 (canonical-aligned; မြန်မာဘာသာ) |
| ဤစုစည်းမှု ရက်စွဲ | 2026-12-16 |
| ဘာသာစကား | မြန်မာ (product UI လည်း မြန်မာဦးစားပေး) |
| အတည်ပြုချက် | **PROPOSED** — technical guide proposal (precedence layer 4); authority မဟုတ်ပါ။ ဆုံးဖြတ်ချက်အသစ် မချပါ။ Canonical authority = `rules/OWNER-DECISIONS.md` + owner corpus (`Baseline/`) + ratified `rules/RULES.md` `00`–`06` |
| ပြောင်းလဲမှု ထိန်းချုပ် | `rules/RULES.md` §8 (owner approval + version bump + changelog + `SHA256SUMS`) နှင့် `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`); `rules/NEXUS-RULES-v1.0.md` သည် non-normative appendix သာ (archive `[H]` အကြံပြု) |

**အရေးကြီး (canonical state vocabulary — `RULES.md` §4).** States မှာ `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]` ဖြစ်သည်။ `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ်ဘဲ named owner decision ID ရှိမှသာ `APPROVED` ဖြစ်သည်; named ID မရှိသော `[O]`/`[RATIFIED]`/`[CLOSED]` သည် `PROPOSED` သာ (`RULES.md` §4; `GOV-04`)။ `[PROPOSED]`/`[RATIFIED]`/`[CLOSED]` ဟု ဤစာအုပ်တွင် မှတ်ထားသည့် အကြောင်းအရာများအနက် 2026-12-16 ရက်စွဲပါ ဆုံးဖြတ်ချက်များကို `rules/OWNER-DECISIONS.md` တွင် မတွေ့ရသေးပါ — ထို့ကြောင့် ၎င်းတို့ကို `PROPOSED — owner decision not recorded` အဖြစ် ဖတ်ရမည်။ `[OPEN]`/`PENDING` ဆုံးဖြတ်ချက်သည် gate ကို မပိတ်နိုင်ပါ (`GOV-10`)။

---

## 0.3 စာလုံးသတ်မှတ်ချက်

| ဝေါဟာရ | အဓိပ္ပာယ် |
|---|---|
| **Tier 1 / free** | သာမန်အသုံးပြုသူ။ Points မမြင်ရ၊ ပိုက်ဆံမကုန်၊ wallet မရှိ |
| **Tier 2 / business** | စီးပွားရေးအကောင့်။ `tier=business` **နှင့်** `business.status=active` နှစ်ခုလုံးရှိမှ business surface ပေါ်သည် |
| **township** | မြို့နယ်။ တစ်ခုတည်းသော location တန်ဖိုး။ လောင်ဂျီတွဒ်/လတ္တီတွဒ် လုံးဝမရှိ |
| **reach** | စီးပွားရေးရှင်က ရွေးချယ်သည့် ကြော်ငြာအကွာအဝေး (0.4 / 0.8 / 1.5 km)။ တိုင်းတာထားသည့် အကွာအဝေး မဟုတ် |
| **Points (PTS)** | ကြိုတင်ဝယ်ထားသော service credit။ ငွေကြေးမဟုတ်၊ လွှဲမရ၊ ပြန်ထုတ်မရ |
| **boost** | ပို့စ်တစ်ခုကို Nearby တွင် ၂၄ နာရီ ထိပ်ပိုင်းကပ်ထားခြင်း။ 50 PTS (C-01) |
| **verification** | စီးပွားရေးစာမျက်နှာ အတည်ပြုခြင်း။ 10,000 MMK တစ်ကြိမ် |
| **Super Dashboard** | အော်ပရေတာအတွက် သီးခြား console။ `admin.<domain>` |
| **gate** | အဆင့်တစ်ခု ကူးရန် evidence ဖြင့် ပိတ်ရသော checkpoint။ Canonical gate names (`RD-037`, 2026-12-15): **Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout**။ G0–G8 သည် ဤစာတမ်း၏ legacy working label များသာ |
| **evidence** | commit SHA + CI run + command output + screenshot + timestamp ပါသော ဖိုင် |
| **expand/contract** | Schema ပြောင်းလဲမှုကို နှစ်ကြိမ်ခွဲခြင်း။ အရင်ထည့်၊ နောက်မှ ဖျက် |
| **outbox** | Transaction ထဲတွင် event ရေးပြီး နောက်မှ ပို့ခြင်း။ Ghost message မဖြစ်စေရန် |
| **RLS** | Row Level Security။ ဒုတိယအလွှာ ကာကွယ်မှု၊ အဓိက authZ မဟုတ် |
| **idempotency key** | တူညီ request ကို ထပ်ပို့လျှင် ရလဒ်တူရစေသော key |

**Scope note (`RD-027`, 2026-12-15).** ledger, points, vouchers, boosts, business posts နှင့် marketplace ကို **v1 မှ ချန်လှပ်ထားသည်**။ ဤစာတမ်းတွင် ထိုအကြောင်းအရာများပါသော အပိုင်းများ (ဥပမာ §6.4.3–6.4.4, §8.7, §9.5, §13, §16.1) သည် **v1 out-of-scope `PROPOSED` design** သာ ဖြစ်ပြီး v1 တွင် မတည်ဆောက်ရ။ Premium (corpus entitlement) ကို ဤ scope hold မထိပါ။

---

## 0.4 မူရင်း Part များ၏ ဖွဲ့စည်းပုံ

| Part | ခေါင်းစဉ် | ဤစာအုပ်တွင် |
|---|---|---|
| 00 | Index, decisions, invariants, glossary | အပိုင်း ၁–၄ |
| 01 | Product & architecture | အပိုင်း ၁၊ ၅၊ ၆ |
| 02 | Project building / local env / workflow | အပိုင်း ၁၈ |
| 03 | Database schema, roles, RLS, retention | အပိုင်း ၆ |
| 04 | Backend services (Go) | အပိုင်း ၈ |
| 05 | API contract (GraphQL/REST/realtime) | အပိုင်း ၇ |
| 06 | Flutter application | အပိုင်း ၉ |
| 07 | Super Dashboard | အပိုင်း ၁၀ |
| 08 | Security, privacy, trust & safety | အပိုင်း ၁၁ |
| 09 | Infrastructure & CI/CD | အပိုင်း ၁၂ |
| 10 | Operations & runbooks | အပိုင်း ၁၉ |
| 11 | Monetization & ledger | အပိုင်း ၁၃ |
| 12 | Analytics & growth | အပိုင်း ၁၄ |
| 13 | QA & release gates | အပိုင်း ၁၅ |
| 14 | App store launch | အပိုင်း ၁၆ |
| 15 | Launch & post-launch | အပိုင်း ၁၇ |

အသေးစိတ် တစ်ကြောင်းချင်း mapping ကို အပိုင်း ၂၀ တွင် ကြည့်ပါ။

---

## 0.5 အရေးကြီးဆုံး စာကြောင်း ၁၀ ကြောင်း

1. Server က truth။ Tier၊ ဈေးနှုန်း၊ balance၊ permission ကို client က မဆုံးဖြတ်ပါ။
2. ငွေကြေးတိုင်းသည် double-entry posting ဖြစ်ပြီး ပေါင်းလဒ်သည် သုည ဖြစ်ရမည်။
3. GPS coordinate သည် schema၊ log၊ analytics၊ push payload အားလုံးတွင် မရှိရ။
4. Business post သည် For You တွင် ဘယ်တော့မှ မပေါ်ရ။ View အဆင့်တွင် ပိတ်ထားသည်။
5. Dating သည် 18+ သီးခြား service၊ သီးခြား schema၊ သီးခြား DB role။
6. Staff ရေးသမျှသည် audit row တစ်ခု တိတိကျကျ ရေးရမည်။ Audit row ကို ပြင်ခွင့်/ဖျက်ခွင့် မရှိ။
7. Migration သည် forward-only။ Destructive change ကို နှစ် release ခွဲရမည်။
8. Backup မရှိဘဲ production တွင် destructive action မလုပ်ရ။
9. Local green သည် gate မဟုတ်။ SHA + CI run + artifact လိုသည်။
10. မသေချာလျှင် ရပ်ပြီး မေးပါ။ ခန့်မှန်းပြီး ဆက်မလုပ်ပါ။

> **Canonical မှတ်ချက်:** အမှတ် 2 (ledger/points)၊ 4 (business post) နှင့် ထို ဆက်စပ်အကြောင်းအရာများ (points/boost/verification) သည် `RD-027` အရ **v1 out of scope** `PROPOSED` design သာ။ အမှတ် 3 (GPS coordinate) — Nearby Discovery `[O]-08` အတွက် raw GPS ကို memory-only သုံးပြီး geohash-7 + jitter 200–500 m + `ST_SnapToGrid` သာ သိမ်းသည်; `RD-032` explicit consent။ တိကျသော GPS coordinate ကို table/log/analytics/push တွင် မသိမ်းခြင်းတော့ မပြောင်းလဲ။
---

# အပိုင်း ၁ — ထုတ်ကုန်၏ အနှစ်သာရ

## 1.1 Nexus ဆိုတာ ဘာလဲ

Nexus သည် မြန်မာနိုင်ငံအတွက် ဦးစားပေးတည်ဆောက်ထားသော လူမှုကွန်ရက်နှင့် ဒေသတွင်းစီးပွားရေး ပလက်ဖောင်းဖြစ်သည်။ အသုံးပြုသူသည် စိတ်ခံစားချက်၊ ဓာတ်ပုံ သို့မဟုတ် ဒေသဆိုင်ရာ အကြောင်းအရာကို မိမိ၏ **မြို့နယ်** အတွင်း မျှဝေသည်။ စီးပွားရေးရှင်များသည် Points ဝယ်ယူပြီး မိမိရွေးချယ်ထားသော အကွာအဝေးအတွင်း ကြော်ငြာပို့စ် ပို့နိုင်သည်။ 18+ အတွက် သီးခြား dating လုပ်ဆောင်ချက်ကို ရွေးချယ်စွာ ဖွင့်နိုင်သည်။

ထုတ်ကုန်၏ ကတိကဝတ်မှာ ရိုးရှင်းသည် — **"နေရာအထိ မခြေရာခံဘဲ ဒေသတွင်း မျှဝေနိုင်သည်"**။ ဤကတိကဝတ်ကို architecture က အာမခံရမည်။ ဒေတာဘေ့စ် တစ်ခုလုံး ခိုးခံရသည့်တိုင် တိကျသော တည်နေရာ မပေါက်ကြားရ။

## 1.2 အသုံးပြုသူ ပုံစံများ

| Persona | အခြေအနေ | လိုအပ်ချက် | ဒီဇိုင်း သက်ရောက်မှု |
|---|---|---|---|
| သီရိ (24၊ ရန်ကုန်) | ကျောင်းသား/ဝန်ထမ်း | ဒေသတွင်း လူမှုဆက်ဆံရေး၊ မြန်မြန်ပို့ | Feed မြန်မှု၊ မြန်မာစာ line-height၊ data သက်သာ |
| ကိုအောင် (31၊ ကော်ဖီဆိုင်) | အသေးစားစီးပွားရေးရှင် | အနီးအနား ဖောက်သည်ရှာခြင်း | Points၊ reach၊ boost၊ ရိုးရှင်းသော ငွေရှင်းလမ်း |
| နန်း (27) | Privacy ကို ဂရုစိုက်သူ | မည်သူက ဘယ်လိုခြေရာခံသည်ကို မလိုလား | GPS မရှိ၊ township သာ၊ ရှင်းလင်းသော စာသား |
| ဦးမြင့် (45) | Digital literacy နည်း | ရှုပ်ထွေးမှု မလိုလား | စာသားတို၊ ခလုတ်ကြီး၊ error ရှင်း |
| ဆု (22) | Dating အသုံးပြုသူ | လုံခြုံမှု၊ နှောင့်ယှက်မှု ကာကွယ် | 18+ gate၊ opener limit၊ block/report ၂ ချက် |
| Owner / operator | ပလက်ဖောင်း ပိုင်ရှင် | တစ်နေရာတည်းက အားလုံးကို ကြည့် | Super Dashboard၊ audit၊ reconciliation |

## 1.3 ထုတ်ကုန်၏ "production grade" အဓိပ္ပာယ်

မူရင်း Part 01 က production grade ကို စာကြောင်း ၈ ကြောင်းဖြင့် သတ်မှတ်သည်။ ၎င်းတို့သည် နည်းပညာဆိုင်ရာ အလှဆင်ခြင်း မဟုတ်၊ စစ်ဆေးနိုင်သော ဂုဏ်သတ္တိများ ဖြစ်သည်။

1. မမှန်ကန်သော state ကို ဖန်တီးလို့မရအောင် constraint က ပိတ်ထားသည်။
2. Auth ကို ရုပ်သိမ်းနိုင်ပြီး device နှင့် ချိတ်ထားသည်။
3. ငွေကြေးသည် ညစဉ် သုညအထိ ကိုက်ညီသည်။
4. Privacy သည် DB dump ခိုးခံရသည့်တိုင် ရှင်သန်သည်။
5. Deploy ကို ၁ မိနစ်အတွင်း ပြန်လှန်နိုင်သည်။
6. Backup ကို drill တွင် အမှန်တကယ် restore လုပ်ပြီးသည်။
7. Moderation သည် SLA အတွင်း ဆောင်ရွက်သည်။
8. Gate တစ်ခုစီတွင် evidence ရှိသည်။

---

# အပိုင်း ၂ — ဆုံးဖြတ်ချက် မှတ်တမ်း

## 2.1 Decision register (D-001 → D-021)

> **Canonical notice.** ဤ `D-001…D-021` သည် ဤစုစည်းမှု၏ ဒေသခံ (compilation-local) register ဖြစ်ပြီး canonical ID scheme (`01` §6: `D-xx` = owner identity decisions, `RD-xx` = prior recorded decisions) နှင့် ID space မတူပါ။ Canonical authority သည် `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15) နှင့် owner corpus (`Baseline/`) ဖြစ်သည်။ ဇယားရှိ `Ratified`/`Proposed` ဟူသည် local label သာ — canonical state မဟုတ်ပါ; canonical record မရှိသော row များသည် `PROPOSED` သာ (`RULES.md` §4; `GOV-04`)။

| ID | ဆုံးဖြတ်ချက် | အခြေအနေ | အကြောင်းရင်း |
|---|---|---|---|
| D-001 | Backend ကို Go + PostgreSQL ဖြင့် တည်ဆောက်၊ Firebase/Firestore မသုံး | Ratified | SQL moderation/reporting၊ ကုန်ကျစရိတ် ခန့်မှန်းနိုင်၊ ledger integrity၊ vendor lock-in မရှိ |
| D-002 | PostgreSQL 16 + PostGIS၊ schema များ `identity/social/dating/market/ledger` (+`ops`) | Ratified | လက်ရှိ system နှင့် ကိုက်၊ domain ခွဲထားမှု |
| D-003 | Mobile-facing API အားလုံးအတွက် GraphQL BFF တစ်ခုတည်း၊ REST ကို auth/media/health အတွက်သာ | Ratified | Typed contract တစ်ခု၊ round trip နည်း၊ Flutter codegen |
| D-004 | v7 spec ထဲက Firebase/Firestore အကြံပြုချက် (B3) ကို ပယ်ဖျက် | Ratified 2026-11 | ထုတ်ကုန်က Go/Postgres ဖြင့် တည်ဆောက်ပြီး |
| D-005 | Dating ကို သီးခြား service + သီးခြား DB role၊ 18+ သာ | Ratified | လုံခြုံရေး/လိုက်နာမှု blast radius ထိန်း |
| D-006 | တည်နေရာကို မြို့နယ်အဆင့်သာ (personal profile)၊ lat/lng column မထည့် — **Nearby Discovery သည် သီးခြား module** (`[O]-08`၊ 2026-12-15: geohash-7 153 m + jitter 200–500 m (jitter period 1 week — `RD-029`) + `ST_SnapToGrid`; band/bearing only to client; raw GPS memory-only; personal profile နှင့် မရောရ) | `APPROVED` — `[O]-02` + `[O]-08` (`RD-025`) | ထုတ်ကုန်ကတိ၊ breach သက်ရောက်မှု လျှော့; Nearby privacy `RD-031`–`RD-035` |
| D-007 | Points ကို server-side double-entry ledger အဖြစ်၊ client balance က display သာ | **v1 မှ ချန်လှပ် — `RD-027` (2026-12-15)**; out-of-scope `PROPOSED` design | ခိုးယူမှု တား၊ refund/audit လိုအပ် (v1 တွင် ledger/points မတည်ဆောက်ရ) |
| D-008 | Business post ဈေးနှုန်း = `round(reach_km × 10)`၊ reach ကို owner-configured tier မှ ရွေး | **v1 မှ ချန်လှပ် — `RD-027`**; out-of-scope `PROPOSED` design | Prototype အပြုအမူ ထိန်း၊ privacy-safe mapping (v1 တွင် business posts မတည်ဆောက်ရ) |
| D-009 | Verification 10,000 MMK တစ်ကြိမ်၊ boost 50 points | **v1 မှ ချန်လှပ် — `RD-027`**; out-of-scope `PROPOSED` design | Prototype စာသားနှင့် ကိုက် (boosts/payments v1 out of scope) |
| D-010 | ~~တစ်ဖုန်း ↔ တစ်အကောင့်၊ ၃၀ ရက်လျှင် ၁ ကြိမ် migration + ၂၄ နာရီ cancel window~~ → **owner corpus:** three layers (Device Binding / Provider Identity / Nexus Account); **phone column မရှိ**; **one provider identity = one account**; `device_bindings` PK — one device = one binding; account transfer = **QR token 120 s single-use**; login = Google / Apple (iOS) / Guest | `PROPOSED` — owner corpus (`IDENTITY-DESIGN-GUIDE-v1.2.md`) နှင့် ကွဲလွဲ; canonical record မရှိ | Owner corpus သည် layer 2; ဤ row ၏ မူရင်း "တစ်ဖုန်း ↔ တစ်အကောင့်" သည် corpus နှင့် မကိုက်ညီ |
| D-011 | Dating openers ၃ ခု၊ dormancy ၇ ရက်၊ remote config ဖြင့် ပြောင်းနိုင် | `PENDING` (`[Q]` — Consolidated §9 `O-9`: opener 3 vs 5 / dormant 7 vs 14) | ဖိအားနည်း၊ spam နည်း; owner ruling မရသေးပါ |
| D-012 | Launch တွင် 18+ self-declaration၊ KYC/liveness ကို Phase 2 | `PROPOSED` (local label; canonical record မရှိ) | ကုန်ကျစရိတ်/privacy ညှိ၊ မြန်ဆန်သော enforcement နှင့် တွဲ |
| D-013 | UI မြန်မာဦးစားပေး၊ အင်္ဂလိပ် fallback၊ string အားလုံး ARB | Ratified | ထုတ်ကုန်ကတိ |
| D-014 | Launch တွင် Points ကို manual settlement၊ PSP နောက်မှ | Proposed | Payment gateway စာချုပ် မရှိသေး၊ launch မပိတ်စေရ |
| D-015 | Super Dashboard ကို single owner၊ role scaffolding ဖြင့် | Ratified | လည်ပတ်မော်ဒယ်နှင့် ကိုက်၊ least privilege အသင့် |
| D-016 | VPS တစ်လုံးပေါ်တွင် blue/green app deploy၊ Postgres လည်း တူသော host | Proposed | ကုန်ကျစရိတ်၊ >50k MAU တွင် ပြန်စဉ်းစား |
| D-017 | Object storage ကို S3-compatible (Cloudflare R2) + presigned URL | Proposed | Egress သုည၊ မြန်မာအတွက် edge delivery |
| D-018 | Media moderation = hash match + classifier + human queue | Proposed | CSAM တာဝန် |
| D-019 | Access 15 မိနစ် + refresh 30 ရက် — **canonical `[O]-09` (2026-12-15, `RD-025`):** access 15 min / refresh 30 d (single-use rotation, reuse detection → family revoke + user notify); idle 30 d; absolute cap 90 d; `RD-036` max 10 active sessions။ Token အတွင်းပိုင်း (Ed25519 JWT, opaque 32-byte refresh, `sid` denylist) သည် `[P]` — `PROPOSED` သာ (RevC.2:204) | `APPROVED` — `[O]-09`; technical fields `PROPOSED` | စံချိန်၊ ရုပ်သိမ်းနိုင် |
| D-020 | ဤစာတမ်းတွဲကို အင်္ဂလိပ်လို၊ product UI ကို မြန်မာဦးစားပေး | `PROPOSED` (local label; canonical record မရှိ) | Engineering handoff ရှင်းလင်းမှု |
| D-021 | ~~Points ရောင်းချမှု — option B ကို ရွေးချယ်ပြီး~~ → **canonical:** store payments `RD-021`/`[O]-07` = **`OPEN`** (2026-12-15) — G8 နှင့် store submissions ကို block; purchase UI မရှိရ။ 2026-12-16 `D-021 = B` အဆိုသည် `rules/OWNER-DECISIONS.md` တွင် မမှတ်တမ်းတင်ရသေးပါ (options A/B/C အားလုံး `PROPOSED`; points/voucher/boost/ledger သည် `RD-027` ဖြင့် v1 out of scope) | **`OPEN`** — `[O]-07`/`RD-021`; `D-021=B` = `PROPOSED` (unrecorded) | Play Payments policy + Apple 3.1.1; Owner က `GOV-02` record မှတ်တမ်းတင်မှသာ ပြောင်းလဲနိုင်သည် |

**မှတ်ချက် (canonical stack — `[O]-01`, 2026-12-15, `RD-025`).** Stack သည် **Go + GraphQL BFF + Flutter Web dashboard + GCP KMS** ဖြစ်သည်။ မူရင်း Part 07 က dashboard ကို React 18 + TypeScript + Vite ဟု သတ်မှတ်ထားသည့်တိုင် ၎င်းသည် **layer 4 `PROPOSED` technical proposal** သာ ဖြစ်ပြီး `[O]-01` (layer 1) ကို မကျော်နိုင်ပါ။ ထို့ကြောင့် ဤစာအုပ်တွင် dashboard UI ကို **Flutter Web** ဟု ဖော်ပြသည်။ D-022 ဟူသော canonical decision မရှိပါ (RevC.2/CONSOLIDATED-BUILD ၏ `D-07`/`D-23` စသည့် ID များသည် အခြား register ဖြစ်သည်)။

## 2.2 ဆုံးဖြတ်ချက် ပြောင်းလဲခြင်း စည်းမျဉ်း

1. ဆုံးဖြတ်ချက်တစ်ခုကို ပြောင်းလဲလိုလျှင် decision register တွင် ID အသစ်တစ်ခု ထည့်ရမည်။ မူရင်း ID ကို ဖျက်ခြင်း မပြုရ။
2. ပြောင်းလဲမှုကို သက်ရောက်သည့် Part အားလုံးတွင် တစ်ပြိုင်နက် ပြင်ရမည်။
3. Gate တစ်ခုကို ပိတ်ထားသည့် ဆုံးဖြတ်ချက် (canonical ဥပမာ `O-11` `applicationId` `PENDING` — `APK-02`; guide-local `G-O11` counsel confirmation) ကို မပိတ်ဘဲ gate မပိတ်ရ။ (`GOV-10`)
4. ဆုံးဖြတ်ချက် မှတ်တမ်းသည် append-only။ ရက်စွဲ၊ ဆုံးဖြတ်သူ၊ အကြောင်းရင်း ပါရမည်။

---

# အပိုင်း ၃ — မဖြစ်မနေ လိုက်နာရမည့် စည်းမျဉ်းများ

## 3.1 မဖြစ်မနေ ၁၀ ချက် (အမြင့်ဆုံး ဦးစားပေး)

ဤဇယားသည် စည်းမျဉ်း အသစ် မဟုတ်။ အောက်ပါ အပိုင်းများတွင် သတ်မှတ်ထားသည့် စည်းမျဉ်းများထဲမှ အရေးကြီးဆုံး ၁၀ ခုကို စုစည်းပြခြင်း ဖြစ်သည်။ ID တိုင်းသည် မူရင်း ID များ ဖြစ်သည်။

| # | စည်းမျဉ်း | ID | ချိုးဖောက်လျှင် |
|---|---|---|---|
| 1 | Repo၊ log၊ error တွင် secret မထည့် | SEC-01၊ SEC-08 | ရပ်၊ key rotate၊ incident |
| 2 | GPS coordinate မသိမ်း၊ မတောင်း | SEC-05၊ INV-08 | Schema ဖယ်၊ release ပိတ် |
| 3 | ငွေကို balanced ledger + idempotency ဖြင့်သာ | SEC-04၊ R-01၊ R-03 | Code path ဖျက် |
| 4 | Business post ကို For You တွင် မထည့် | INV-04 | Query ပြင်၊ test ထည့် |
| 5 | Dating သည် 18+၊ သီးခြား service | INV-12 | Flag ပိတ် |
| 6 | Staff write တိုင်း audit၊ audit မပြင် | SEC-07 | Merge မလုပ် |
| 7 | Migration expand-only | R-09၊ S-01 | Applied file ပြင်လျှင် revert |
| 8 | Backup မရှိဘဲ destructive မလုပ် | S-06 | ရပ်၊ backup verify |
| 9 | PII အနည်းဆုံး၊ analytics တွင် PII မပါ | SEC-01၊ R-07 | Data review |
| 10 | Evidence မရှိလျှင် "ပြီး" မဆို | §4.2၊ §4.3 | Gate မပိတ် |


## 3.2 Product invariants (INV-01 → INV-12)

| ID | အာမခံချက် | ဘယ်နေရာတွင် ကျင့်သုံးသည် |
|---|---|---|
| INV-01 | Free tier composer တွင် Feeling၊ Photo၊ Nearby သာ (၃ ခု) | Client tier state + API `kind` allowlist |
| INV-02 | Business tier ဖြစ်ပြီး business active ဖြစ်လျှင် Business tab အမြဲရှိရမည် | Client |
| INV-03 | Free user တွင် Points UI လုံးဝမပေါ်ရ | Client + API |
| INV-04 | Business post သည် Nearby တွင်သာ၊ For You တွင် မပေါ်ရ | DB view + query |
| INV-05 | Business post ဈေး = `round(reach_km × 10)` (0.4/0.8/1.5 km → 4/8/15) | Server pricing function |
| INV-06 | Balance မလုံလောက်လျှင် post မဖြစ်ရ၊ ငွေမဖြတ်ရ | Transaction + DB guard |
| INV-07 | Verification 10,000 MMK၊ boost 50 PTS | Config + ledger |
| INV-08 | တည်နေရာသည် township၊ အခြားမဟုတ် | Schema + API |
| INV-09 | Growth feature များကို free user လည်း သုံးနိုင် | Feature check |
| INV-10 | ဖုန်းတစ်လုံး ↔ အကောင့်တစ်ခု၊ migration ကန့်သတ် | Device binding service |
| INV-11 | Dating opener ၃ ခု၊ ၇ ရက် dormancy | Service + config |
| INV-12 | Dating သည် 18+ အတည်ပြုမှသာ | DB check + service |

## 3.3 Security invariants (SEC-01 → SEC-10)

| ID | အာမခံချက် | ကျင့်သုံးသည့်နေရာ |
|---|---|---|
| SEC-01 | Password၊ token၊ OAuth secret ကို log မတင်ရ၊ client တွင် secure storage မှလွဲ၍ မသိမ်းရ | Code + log review |
| SEC-02 | Request တိုင်း authenticated သို့မဟုတ် တရားဝင် public၊ public listener တွင် "trusted" route မရှိ | Router + Nginx |
| SEC-03 | Object access တိုင်း token မှ ownership/role ပြန်စစ်၊ request input ကို မယုံ | Resolver + RLS |
| SEC-04 | ငွေသည် balanced ledger entry + idempotency ဖြင့်သာ ရွေ့ | Ledger + trigger |
| SEC-05 | GPS coordinate သည် table၊ log၊ analytics၊ push တွင် မရှိ | Schema + review |
| SEC-06 | Upload လုပ်သော media ကို မပြမီ re-encode (EXIF ဖယ်) | Media worker |
| SEC-07 | Staff action audit ရှိ၊ audit row မပြင်နိုင် | DB trigger |
| SEC-08 | Production secret သည် env file (600) သို့မဟုတ် CI secret store တွင်သာ | Process |
| SEC-09 | Revoke လုပ်ထားသော session သည် access token TTL (≤15 မိနစ်) အတွင်း ရပ် | Auth |
| SEC-10 | အကောင့်ဖျက်လျှင် ၃၀ ရက်အတွင်း ကိုယ်ရေးဒေတာ ဖျက်/အမည်ဖျောက်၊ ဥပဒေအရ သိမ်းရသည့် ငွေစာရင်းမှလွဲ | Retention job |

> **Canonical alignment မှတ်ချက် (`§3.1–3.3` guide-local IDs):**
> - **INV-10** — "ဖုန်းတစ်လုံး ↔ အကောင့်တစ်ခု၊ migration ကန့်သတ်" သည် owner corpus (Device Binding / Provider Identity / Nexus Account အလွှာ ၃ ခု; တစ် provider identity = အကောင့်တစ်ခု; `device_bindings` PK device တစ်ခု = binding တစ်ခု) နှင့် ကွဲလွဲသည်။ Corpus က ဦးစားပေး; ၃၀ ရက် migration/၂၄ နာရီ cancel proposal သည် `PROPOSED` သာ (အပိုင်း ၈.၃)။
> - **INV-02၊ INV-03၊ INV-05၊ INV-06၊ INV-07** (business tier၊ points၊ pricing၊ boost၊ verification) သည် `RD-027` အရ **v1 out of scope** `PROPOSED` design သာ။
> - **INV-04** (business post For You တွင် မပေါ်ရ) သည် business post သည် v1 တွင် မပါသောကြောင့် v1 တွင် မသက်ဆိုင်ပါ (`RD-027`)။
> - **INV-08** (တည်နေရာသည် township) — personal profile အတွက် `[O]-02`; Nearby Discovery သည် သီးခြား module (`[O]-08`)။
> - **INV-11** (opener ၃ / ၇ ရက် dormancy) — canonical `PENDING` (Consolidated §9 O-9 — opener 3 vs 5 / dormant 7 vs 14; guide local D-011)။
> - **SEC-05 / §3.1 အမှတ် 2 "GPS coordinate မသိမ်း၊ မတောင်း"** — `[O]-08` Nearby Discovery နှင့် `RD-032` explicit consent exception; raw GPS memory-only၊ တိကျသော GPS coordinate ကို table/log/analytics/push တွင် မသိမ်းခြင်းတော့ မပြောင်းလဲ။
> - **SEC-02** — canonical `SEC-02`/`RD-028`: phone OTP/SMS/email-OTP လမ်းကြောင်း လုံးဝ မရှိ (ဤစာတမ်း §3.3 တွင် "authenticated route" ဟု guide-local အဓိပ္ပာယ်ဖြင့် သုံးထားသည် — canonical `SEC-02` နှင့် မရောရ)။

## 3.4 လုပ်ငန်းစဉ် စည်းမျဉ်း (S-01 → S-08) `[PROPOSED]`

ID များကို ဤစုစည်းမှုက ပေးသည်။ မူရင်း အကြောင်းအရာကို အခြေခံသည်။

| ID | စည်းမျဉ်း | ချိုးဖောက်လျှင် |
|---|---|---|
| S-01 | Migration သည် expand-only၊ contract ကို နောက် release ၂ ခု ခြား | Merge ပိတ် |
| S-02 | Generated code ကို commit၊ CI diff ရှိလျှင် fail | CI ပိတ် |
| S-03 | Test DB ကို job တိုင်း အသစ် ဖန်တီး (fresh-DB rule) | Gate မပိတ် |
| S-04 | Staging/production တွင် synthetic data သာ | Release ပိတ် |
| S-05 | Deploy ပြီးတိုင်း public smoke run | Deploy မပြီး |
| S-06 | Backup restore drill **လစဉ်** (verification အပတ်စဉ်) | G7 မပိတ် |
| S-07 | Alert တိုင်းတွင် runbook + owner + panel | Alert မဖွင့် |
| S-08 | Feature ကို flag-off အခြေအနေတွင် စမ်း | Merge ပိတ် |

## 3.5 လုံခြုံရေး တင်းကျပ်ချက် စည်းမျဉ်း (R-11 → R-18) `[PROPOSED]`

| ID | စည်းမျဉ်း | ချိုးဖောက်လျှင် |
|---|---|---|
| R-11 | Production service သည် `nexus_owner` ဖြင့် မချိတ်ဆက်ရ | Deploy ပိတ် |
| R-12 | Admin API ကို loopback မှလွဲ၍ မဖွင့်ရ၊ Cloudflare Access + MFA မပါဘဲ မဖွင့်ရ | Release ပိတ် |
| R-13 | Rate limit မရှိသော auth/post/message/report/presign endpoint မရှိရ | PR ပိတ် |
| R-14 | Error response တွင် SQL၊ table၊ hostname၊ stack မပါရ | PR ပိတ် |
| R-15 | Quarantine media ကို CDN/API မှ မရယူနိုင်ရ | Incident ဖွင့် |
| R-16 | Audit log ကို staff မည်သူမျှ ဖျက်ခွင့်မရ | Incident ဖွင့် |
| R-17 | Money path တွင် idempotency + row lock + deferred balance trigger | Merge ပိတ် |
| R-18 | Deploy တိုင်း rollback လမ်းကြောင်း ရှိရ | Deploy ပိတ် |

## 3.6 Non-functional requirements (NFR-01 → NFR-14)

မူရင်း Part 01 (`01-PRODUCT-ARCHITECTURE.md`) အတိုင်း။ ဤတန်ဖိုးများသည် အသေးစိတ် Part များထက် တင်းကျပ်နိုင်သည် (အပိုင်း ၂၀.၂ တွင် C-09..C-14 ကြည့်)။

> **Canonical (`[O]-10`, 2026-12-15, `RD-025`):** NFR/RPO/RTO တန်ဖိုးများသည် **targets သာ** — measurements မဟုတ်; PASS အတွက် artifact လိုသည် (`PERF-02`, `PERF-15`)။ `[O]-10` §10A: GraphQL p95 ≤300 ms, auth p95 ≤500 ms, availability 99.5%, feed p95 ≤300 ms, cold start ≤1.5/2.5 s, 60 FPS jank <1%, crash-free ≥99.8% (halt floor 99.5%), APK ≤30 MB, **RPO ≤5 min, RTO ≤60 min**, deletion ≤30 days. ဤဇယားရှိ 2026-12-16 ပြောင်းလဲမှုများ (`C-11` RTO ≤120 min စသည်) သည် `rules/OWNER-DECISIONS.md` တွင် မမှတ်တမ်းတင်ရသေးပါ — `PROPOSED` သာ။

| ID | ကိစ္စ | ရည်မှန်းချက် |
|---|---|---|
| NFR-01 | API availability | 99.5% လစဉ် |
| NFR-02 | Feed p95 | ≤300ms server time |
| NFR-03 | Auth p95 | ≤500ms |
| NFR-04 | Chat delivery p95 | **≤3s** in-app (C-09 — `PROPOSED`, unrecorded) |
| NFR-05 | Crash-free sessions | ≥99.5% (halt floor; `[O]-10` target idle ≥99.8%) |
| NFR-06 | Cold start (mid-range) | ≤2.5s |
| NFR-07 | RPO | ≤5 မိနစ် — `[O]-10` target (2026-12-15) |
| NFR-08 | RTO | **≤60 မိနစ်** — `[O]-10` target (2026-12-15, `RD-025`); target သာ, measurement မဟုတ် (`PERF-15`)။ Guide ၏ C-11 ≤120 မိနစ် (2026-12-16) သည် register တွင် မရှိ — `PROPOSED` သာ |
| NFR-09 | Media upload success | ≥99% |
| NFR-10 | Moderation first response | ≤4h (P1)၊ ≤24h (P2) |
| NFR-11 | Data deletion | ≤30 ရက် |
| NFR-12 | Accessibility | WCAG 2.1 AA |
| NFR-13 | Localization | ARB 100%၊ my/en parity |
| NFR-14 | Security | high/critical သုည |

---

# အပိုင်း ၄ — စာတမ်း ဦးစားပေးမှုနှင့် အထောက်အထား

## 4.1 ဦးစားပေးအစဉ် (Precedence)

**Canonical ဦးစားပေးအစဉ်** — `rules/RULES.md` §3၊ `RD-026` (2026-12-15)။ ကွဲလွဲမှုရှိလျှင် အောက်ပါ အစဉ်အတိုင်း ဆုံးဖြတ်သည်။ (အလွှာနံပါတ် နည်းသော အလွှာက ဦးစားပေးသည်။)

1. **Owner စာဖြင့်ရေးထားသော ဆုံးဖြတ်ချက်** — `rules/OWNER-DECISIONS.md` (`[O]-xx`၊ `RD-xxx`)
2. **Owner source corpus** — `Baseline/` (ဥပမာ Identity v1.2/v1.3၊ CONSOLIDATED-BUILD၊ LOCATION-NEARBY၊ ABUSE-OFFLINE၊ DECISION-RATIFICATION)
3. **Program rules (APPROVED)** — `rules/RULES.md` + `00`–`06` (Owner အတည်ပြု 2026-12-15)။ လက်ရှိတွင် အလွှာ ၃ သည် `RD-041` အရ ဗလာဖြစ်သည်။
4. **Technical guide proposals** — R2 guide (ဤ Master Guide အပါအဝင်)၊ `AGENTS.md`၊ blueprints၊ prototype နှင့် Part 00–15။ ဤအလွှာက အလွှာ ၁–၃ ကို မကျော်နိုင်ပါ။
5. **Repository code** — သက်သေအထောက်အထားသာ၊ authority မဟုတ်ပါ။

Prototype သည် UX အတွက်သာ၊ behavior အတွက် မဟုတ်။ Code နှင့် စာတမ်း ကွဲလွဲလျှင် ချက်ချင်း မပြင်ဘဲ ကွဲလွဲမှုကို မှတ်တမ်းတင်ပြီး owner ကို မေးသည် (`GOV-05`၊ `GOV-07`)။ တိတ်ဆိတ်စွာ code ကို အမှန်ဟု သတ်မှတ်ခြင်း မပြုရ။ အတည်ပြုထားသော behavior ကို ပြောင်းလဲလိုလျှင် owner ဆုံးဖြတ်ချက် လိုသည် (`GOV-07`)။ ဆုံးဖြတ်ချက် မရှိသော အချက်ကို တန်ဖိုးတီထွင်ခြင်း မပြုရ (`GOV-09`)။

## 4.2 အလုပ်တစ်ခု "ပြီးသည်" ဆိုသည်မှာ (Definition of Done)

| # | အချက် | သက်သေ |
|---|---|---|
| 1 | PR သည် merge ဖြစ်ပြီး (သို့မဟုတ် သတ်မှတ်ထားသော branch တွင် ရှိပြီး) | PR URL |
| 2 | Test အားလုံး green | CI run URL |
| 3 | `evidence/<item-id>.md` တွင် SHA၊ CI URL၊ command၊ output၊ screenshot၊ timestamp | ဖိုင် |
| 4 | Rollback မှတ်ချက် (schema/auth/money အတွက် မဖြစ်မနေ) | ဖိုင်ထဲ ပိုဒ် |
| 5 | သက်ဆိုင်ရာ စာတမ်း အပ်ဒိတ် | commit |

အထောက်အထား ဖိုင်ပုံစံ။

```markdown
# Evidence — <item-id>

- Commit SHA: <40-char>
- CI run: <url> (status: green)
- Environment: staging <deploy-id>
- Date (UTC): <timestamp>

## Commands
```
$ <command>
<output>
```

## Screenshots
- <link>

## Rollback
- <how to revert>

## Notes
- <known issues, deviations>
```

## 4.3 Evidence စည်းမျဉ်း ၅ ချက်

1. Local green သည် evidence မဟုတ်။ ပို့မည့် SHA အတွက် CI run လိုသည်။
2. Screenshot တွင် timestamp နှင့် environment badge ပါရမည်။
3. Command output ကို ကူးထည့်ရမည်၊ ဖျက်ပြီး "passed" ဟု ရေးခြင်း မရ။
4. Secret ပါသော output ကို mask လုပ်ပြီးမှ ထည့်ရမည်။
5. Evidence ဖိုင် မရှိလျှင် gate သည် ဖွင့်နေသည်ဟု သတ်မှတ်သည်။ မည်မျှ ယုံကြည်မှုရှိသည်ဖြစ်စေ မသက်ဆိုင်ပါ။

## 4.4 ရပ်ရမည့် အခြေအနေများ (Stop conditions)

အောက်ပါတစ်ခုခု ဖြစ်လျှင် အလုပ်ကို ချက်ချင်းရပ်ပြီး owner ကို အသိပေးရမည်။ ဆက်လုပ်ခြင်း၊ ဖြတ်ကျော်ခြင်း မပြုရ။

- Secret တစ်ခု commit ထဲ ပါဝင်နေသည်။
- Production data ကို ဖျက်မည့် command ကို backup verify မရှိဘဲ ရေးနေသည်။
- Migration တစ်ခုသည် applied ဖိုင်ကို ပြင်နေသည်။
- Gate တစ်ခုကို evidence မရှိဘဲ ပိတ်ရန် တိုက်တွန်းခံရသည်။
- Dating ကို 18+ gate မပါဘဲ ဖွင့်ရန် တောင်းဆိုခံရသည်။
- Business post ကို For You တွင် ထည့်ရန် တောင်းဆိုခံရသည်။
- GPS coordinate သိမ်းရန် တောင်းဆိုခံရသည်။
- Store payments ဆုံးဖြတ်ချက် (`[O]-07`/`RD-021`) သည် **OPEN** ဖြစ်နေချိန်တွင် G8 သို့မဟုတ် store submission ကို ပိတ်ရန်၊ ဝယ်ယူမှု UI (in-app purchase) ထည့်ရန် တောင်းဆိုခံရသည်။ (2026-12-16 `D-021=B` သည် register တွင် မရှိ — `PROPOSED` သာ။ `GOV-07`၊ `GOV-10`)

---

# အပိုင်း ၅ — စနစ် ဗိသုကာ

## 5.1 Deployable များ

| Binary | ပိုင်ဆိုင်သည့် အပိုင်း | နားထောင်သည့် နေရာ | မှီခို |
|---|---|---|---|
| `nexus-bff` | Public GraphQL၊ auth REST၊ media REST၊ WebSocket subscription | `:8080` (Nginx မှတစ်ဆင့် public) | social၊ dating၊ Redis |
| `nexus-social` | identity၊ social၊ market၊ ledger၊ ops | `127.0.0.1:8081` | Postgres၊ Redis၊ R2၊ FCM |
| `nexus-dating` | dating domain | `127.0.0.1:8082` | Postgres (`dating` schema)၊ Redis |
| `nexus-worker` | outbox consumer၊ scan၊ push၊ retention၊ rollup၊ reconciliation | မရှိ (တစ်ခုတည်း active) | Postgres၊ Redis၊ R2၊ FCM |
| `nexus-admin` | Admin API | `127.0.0.1:8090` | Postgres (`nexus_moderator`) |

Internal call များသည် loopback ပေါ်တွင် HTTP/JSON ဖြင့်၊ `X-Internal-Token` (constant-time compare) နှင့် `X-Request-Id` ပါသည်။ ထို port များကို `127.0.0.1` အပြင်သို့ မဖွင့်ရ။ mTLS သည် Phase 2 အဆင့်မြှင့်တင်မှု ဖြစ်သည်။

## 5.2 ပုံကြမ်း

```text
Flutter app (Android/iOS)
   │  HTTPS / WSS  →  api.<domain>
   ▼
Nginx 443 ──► nexus-bff (blue/green: 9080 / 9081)
                 │  internal HTTP + token
                 ├──► nexus-social  :8081 ──► PostgreSQL 16 + PostGIS
                 └──► nexus-dating  :8082 ──► PostgreSQL (dating schema)
                          │
                          ├──► Redis 7 (rate limit, pub/sub, lock, presence)
                          └──► Cloudflare R2 (media)
                                   ▲
nexus-worker ── outbox / scan / push / retention / reconcile ──┘
                                   │
                                   └──► FCM

Owner browser ──► Cloudflare Access ──► admin.<domain> (static SPA)
                                   └──► nexus-admin :8090 (loopback)
```

## 5.3 Module ပိုင်ဆိုင်မှု

| Module | Schema | ပိုင်ဆိုင်သည့် table များ |
|---|---|---|
| identity | `identity` | users, oauth_identities, devices, device_migrations, sessions, user_settings, reserved_ids, staff, account_deletions |
| social | `social` | posts, media_assets, post_media, post_likes, comments, follows, blocks, mutes, chats, chat_members, messages, groups, group_members, events, event_interest, referral_codes, referrals |
| dating | `dating` | profiles, photos, likes, matches, threads |
| market | `market` | businesses, business_verifications, points_products, points_orders, boosts |
| ledger | `ledger` | accounts, journal_entries, postings, balances |
| ops | `ops` | townships, reports, moderation_actions, audit_log, remote_config, feature_flags, outbox, idempotency_keys, job_runs, legal_holds |

**ကြားဖြတ် စည်းမျဉ်း။** Module တစ်ခုက အခြား module ၏ table ကို တိုက်ရိုက် ဖတ်ခွင့်မရ။ လိုအပ်လျှင် service call သို့မဟုတ် သတ်မှတ်ထားသော view/function ဖြင့် ရယူရသည်။ **Ledger သည် balance ကို ရေးခွင့်ရှိသူ တစ်ဦးတည်း** ဖြစ်သည်။

## 5.4 အဓိက flow များ

### 5.4.1 ဝင်ရောက်ခြင်း

```text
Google ID token → JWKS signature/aud/iss/exp/email_verified စစ်
→ (provider, subject) ဖြင့် identity ရှာ/ဖန်တီး
→ device key hash စစ် → device bind သို့မဟုတ် migration request
→ session ဖန်တီး → access JWT (15m) + refresh (30d)
→ onboarding မပြီးလျှင် status=pending → display name + custom ID + township
```

### 5.4.2 သာမန် ပို့စ်

```text
Idempotency-Key → rate limit 10/min → body ≤500 → media ready+owned စစ်
→ township ကို profile မှ ယူ (request မှ မယူ)
→ insert post + post_media + outbox('post.created') → commit
```

### 5.4.3 Business post (အရေးကြီးဆုံး)

```text
BEGIN
  idempotency_key ရှိပြီးလား? → ရှိလျှင် ရလဒ်တူ ပြန်ပေး
  business ကို FOR SHARE ဖြင့် ယူ (owner၊ status၊ reach)
  status != active → BUSINESS_INACTIVE
  reach != business.reach → REACH_MISMATCH
  wallet ကို FOR UPDATE OF balances ဖြင့် ယူ
  balance < cost → POINTS_INSUFFICIENT
  journal_entries (kind=business_post) ထည့်
  postings ၂ ကြောင်း (wallet -cost၊ revenue +cost) ထည့်
  balances ကို နုတ်
  posts (kind='biz') ထည့်
  outbox('business_post.created') ထည့်
COMMIT
```

ဤအစီအစဉ်ကို ချိုးဖောက်လျှင် double-spend ဖြစ်နိုင်သည်။ ထို့ကြောင့် `FOR UPDATE`၊ unique idempotency key နှင့် deferred balance trigger သုံးခုလုံး လိုသည်။

### 5.4.4 Chat

```text
client_msg_id (UUIDv7) → insert messages ON CONFLICT (chat_id, client_msg_id) DO NOTHING
→ ရှိပြီးသားဖြစ်လျှင် ထို row ပြန်ပေး
→ chats.last_message_at အပ်ဒိတ် → outbox('message.created') → commit
→ worker က Redis channel သို့ ပို့ → BFF က subscriber များသို့ ပို့
```

Ghost message မဖြစ်စေရန် Redis publish ကို transaction အတွင်း တိုက်ရိုက် မလုပ်ရ။ Outbox မှတစ်ဆင့်သာ ပို့ရသည်။

### 5.4.5 Admin suspend

```text
staff session + role စစ် → ops.suspend_user(user_id, actor, reason)
→ users.status='suspended' + sessions revoke + audit_log + outbox('user.suspended')
→ worker က feed cache မှ ဖယ်၊ push ပိတ်
```

Dashboard မှ `UPDATE identity.users SET status=...` ကို တိုက်ရိုက် မလုပ်ရ။ Function သို့မဟုတ် service ဖြင့်သာ လုပ်ရသည်။

## 5.5 Failure domain များ

| ပျက်သွားလျှင် | အပြုအမူ |
|---|---|
| Redis | Read များ fail-open (warning metric)၊ ငွေ/auth များ fail-closed |
| Postgres | Maintenance page၊ write အားလုံး ရပ် |
| R2 | စာသားပို့စ် အလုပ်လုပ်၊ media upload ရပ် |
| FCM | Push နောက်ကျ၊ in-app polling ဖြင့် ဖုံး |
| Dating service | Flag off၊ social မထိခိုက် |
| Ledger function | Business surface freeze၊ social ဆက် |
| Deploy | Blue/green slot ပြန်လှန် <60 စက္ကန့် |

## 5.6 Capacity နှင့် scaling အစဉ်

| အချက် | Launch | 12 လ |
|---|---|---|
| MAU | 20,000 | 200,000 |
| Peak RPS | 150 | 1,500 |
| DB size | 20 GB | 200 GB |

Scaling အစဉ်။ ၁) Vertical resize → ၂) Postgres ကို ခွဲ/read replica → ၃) BFF instance တိုး → ၄) Media worker pool တိုး → ၅) posts/messages/audit_log partition → ၆) Ledger ကို ခွဲထုတ်ခြင်းကို contention ရှိမှသာ။

## 5.7 ADR များ

| ADR | ခေါင်းစဉ် | အနှစ်ချုပ် |
|---|---|---|
| 001 | Go + Postgres | D-001 |
| 002 | GraphQL BFF | D-003 |
| 003 | Module schema ခွဲထားမှု | D-002 |
| 004 | Double-entry ledger | D-007 |
| 005 | Township-only location | D-006 |
| 006 | Dating သီးခြား service | D-005 |
| 007 | Outbox pattern | Ghost event တား |
| 008 | Blue/green single VPS | D-016 |

---

# အပိုင်း ၆ — ဒေတာဘေ့စ်

## 6.1 မူ ၈ ချက်

1. **Constraint ကို convention အပေါ် ဦးစားပေး။** မမှန်သော state ကို ဖန်တီးလို့ရလျှင် တစ်နေ့ ဖြစ်လာမည်။
2. **ငွေအတွက် float မသုံး။** Points နှင့် MMK သည် `bigint`။
3. **UTC သာ။** `timestamptz` အားလုံး။ Yangon offset က display ကိစ္စ။
4. **Coordinate မရှိ။** `latitude`၊ `longitude`၊ `geography`၊ `geometry` column မရှိ။
5. **Ledger သည် append-only။** Balance က cache၊ postings က truth။
6. **Soft delete ကို ပြန်လိုအပ်သည့်နေရာတွင်သာ** (posts၊ messages၊ users)။
7. **Expand/contract migration။** Code အဟောင်းက schema အသစ်ပေါ်တွင် တစ် release လုပ်နိုင်ရမည်။
8. **RLS သည် ဒုတိယအလွှာ။** API က permission တိုင်းကို ဆက်စစ်ရမည်။

## 6.2 DB role များ

| Role | အသုံးပြုသူ | အခွင့်အရေး |
|---|---|---|
| `nexus_owner` | `cmd/migrate` သာ | Schema/table ပိုင်ဆိုင်မှု၊ DDL။ **Service မှ မသုံးရ** |
| `nexus_app` | social၊ bff၊ worker runtime | App schema များပေါ် DML၊ RLS ကျင့်သုံး |
| `nexus_moderator` | Admin API | ဖတ်ခွင့် ကျယ်၊ moderation function သာ၊ `BYPASSRLS` |
| `nexus_social` | Integration test | Domain DML (test env သာ) |
| `nexus_dating` | Integration test | Domain DML (test env သာ) |
| `nexus_backup` | pgBackRest | Read-all + replication |

စည်းမျဉ်းများ။ Production service သည် `nexus_owner` ဖြင့် မချိတ်ရ။ `nexus_moderator` ကို dashboard backend မှ loopback ဖြင့်သာ ချိတ်ရ။ Test role များသည် test/staging cluster တွင်သာ ရှိရမည်။

## 6.3 Migration အစဉ်

| ဖိုင် | Schema | အကြောင်းအရာ |
|---|---|---|
| `012_ops_foundation.sql` | `ops`၊ `app` | townships၊ audit၊ reports၊ moderation၊ config၊ outbox၊ idempotency၊ job_runs |
| `013_identity.sql` | `identity` | users၊ oauth၊ devices၊ migrations၊ sessions၊ settings၊ staff၊ deletions |
| `014_market.sql` | `market` | businesses၊ verifications၊ products၊ orders၊ boosts |
| `015_ledger.sql` | `ledger` | accounts၊ journal_entries၊ postings၊ balances |
| `016_social.sql` | `social` | posts၊ media၊ engagement၊ chats၊ groups၊ events၊ referrals |
| `017_dating.sql` | `dating` | profiles၊ photos၊ likes၊ matches၊ threads |
| `018_functions_triggers.sql` | အားလုံး | updated_at၊ counter၊ guard၊ ledger check၊ audit immutability |
| `019_rls_grants.sql` | အားလုံး | RLS၊ policy၊ grant၊ default privilege |

Migration တစ်ခုစီ၏ အဆုံးတွင် `identity.schema_version` ကို အပ်ဒိတ်ရမည်။ Runner က `(version, checksum, applied_at)` ကို `identity.schema_migrations` တွင် မှတ်သည်။

## 6.4 Table များ၏ ရည်ရွယ်ချက်

### 6.4.1 ops

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `ops.townships` | မြို့နယ် reference | `name` PK၊ ၃–၈၀ စာလုံး |
| `ops.audit_log` | Staff/system write မှတ်တမ်း | actor_type enum၊ immutable trigger |
| `ops.reports` | Report queue | surface/category enum၊ priority 1–3 |
| `ops.moderation_actions` | ဆောင်ရွက်ချက် | action enum၊ reason NOT NULL |
| `ops.remote_config` | Runtime config | key PK၊ jsonb |
| `ops.feature_flags` | Flag + rollout | rollout 0–100 |
| `ops.outbox` | Event queue | pending partial index |
| `ops.idempotency_keys` | Request replay | key PK၊ expires_at |
| `ops.job_runs` | Job မှတ်တမ်း | status enum |
| `ops.legal_holds` | ဥပဒေဆိုင်ရာ သိမ်းဆည်းမှု | released_at NULL = active |

### 6.4.2 identity

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `identity.users` | အကောင့် | tier free/business၊ status pending/active/suspended/deleted၊ township FK |
| `identity.oauth_identities` | Provider ချိတ်ဆက်မှု | `UNIQUE(provider, subject)`၊ email ကို hash သာ |
| `identity.devices` | Device binding | `device_key_hash`၊ platform enum |
| `identity.device_migrations` | ဖုန်းပြောင်းခြင်း | status enum၊ cancel_deadline |
| `identity.sessions` | Refresh family | refresh_hash၊ revoked_at |
| `identity.user_settings` | အသုံးပြုသူ ရွေးချယ်မှု | theme/dm_policy enum |
| `identity.reserved_ids` | မယူရသော ID | admin/nexus/support စသည် |
| `identity.staff` | Dashboard ဝန်ထမ်း | role enum၊ argon2id၊ MFA |
| `identity.account_deletions` | ဖျက်ရန် တောင်းဆိုမှု | scheduled_for ≥ requested_at |

### 6.4.3 market

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** Ledger၊ points၊ vouchers၊ boosts၊ business posts၊ marketplace များကို v1 မှ ထုတ်ထားသည်။ အောက်ပါ schema သည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်ပြီး v1 gate/evidence ၏ တစ်စိတ်တစ်ပိုင်း မဟုတ်ပါ။

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `market.businesses` | စီးပွားရေးစာမျက်နှာ | owner FK၊ township FK၊ `reach_tenths_km` default 8 |
| `market.business_verifications` | အတည်ပြုခြင်း | fee > 0၊ status enum |
| `market.points_products` | Bundle catalog | points > 0၊ price_mmk > 0 |
| `market.points_orders` | ဝယ်ယူမှု | status enum၊ payment_method manual/psp |
| `market.boosts` | Boost | points_cost > 0၊ status enum |

### 6.4.4 ledger

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** ဤ ledger schema သည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်သည်။

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `ledger.accounts` | ငွေစာရင်း | owner_type platform/business/user၊ currency PTS/MMK |
| `ledger.journal_entries` | Entry header | kind enum၊ idempotency_key unique |
| `ledger.postings` | Entry line | amount ≠ 0၊ entry FK |
| `ledger.balances` | Cache balance | `allow_negative` default false |

Ledger တွင် currency column မရှိ။ Amount အားလုံးသည် points။ `ledger.postings` ထဲ MMK ထည့်လျှင် data-integrity incident (RB-11) ဖြစ်သည်။

### 6.4.5 social

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `social.media_assets` | Upload metadata | mime enum၊ bytes 1–10MB၊ sha256 |
| `social.posts` | ပို့စ် | kind feel/photo/loc/biz၊ township NOT NULL |
| `social.post_media` | ပို့စ်-မီဒီယာ | position 0–3၊ unique(post, position) |
| `social.post_likes` | Like | PK(post_id, user_id) |
| `social.comments` | မှတ်ချက် | body 1–300 |
| `social.follows` | Follow | self-follow တား |
| `social.blocks` | Block | self-block တား |
| `social.mutes` | Mute | self-mute တား |
| `social.chats` | DM | kind='dm' |
| `social.chat_members` | အဖွဲ့ဝင် | PK(chat_id, user_id) |
| `social.messages` | မက်ဆေ့ချ် | body/media အနည်းဆုံး တစ်ခု၊ unique(chat_id, client_msg_id) |
| `social.groups` | Group | name 2–60၊ privacy enum |
| `social.group_members` | Group member | role owner/member |
| `social.events` | Event | title 2–80၊ township FK |
| `social.event_interest` | စိတ်ဝင်စားမှု | PK(event_id, user_id) |
| `social.referral_codes` | Referral code | `^[a-z0-9]{6,12}$` |
| `social.referrals` | Referral | invited_user_id UNIQUE |

### 6.4.6 dating

| Table | ရည်ရွယ်ချက် | အဓိက constraint |
|---|---|---|
| `dating.profiles` | 18+ profile | age_confirmed_at မရှိဘဲ enable မရ |
| `dating.photos` | ဓာတ်ပုံ | position 0–5၊ unique(user, position) |
| `dating.likes` | Like | self-like တား |
| `dating.matches` | Match | `(user_a, user_b)` canonical |
| `dating.threads` | စကားပြောခန်း | opener_count၊ dormant_at |

## 6.5 RLS နှင့် grant

RLS ကို အောက်ပါ table များတွင် ဖွင့်ထားသည် — users၊ devices၊ sessions၊ user_settings၊ account_deletions၊ posts၊ post_likes၊ comments၊ chats၊ chat_members၊ messages၊ blocks၊ dating profiles/likes/matches/threads၊ businesses၊ points_orders၊ ledger accounts/balances။

Policy ပုံစံ။ ဥပမာ `posts_read_published` က published post များကို ဖတ်ခွင့်ပြု၊ `posts_insert_own` က မိမိ author_id ဖြင့်သာ insert ခွင့်ပြု။ Policy များသည် `current_setting('app.user_id')` ကို အခြေခံသည်။

**အရေးကြီး။** RLS သည် defense in depth။ API က ownership ကို `WHERE owner_id = $actor` ဖြင့် အမြဲစစ်ရမည်။ Policy ရှိလို့ API စစ်ဆေးမှု မလျှော့ရ။

## 6.6 Query ပုံစံများ

### For You

- `social.for_you_posts` view က `kind <> 'biz'` ကို ပိတ်ထားသည်။
- Township affinity ကို local page + global fill နှစ်ဆင့် ခွဲသည်။
- Cursor သည် `(hot_score, created_at, id)`။
- Block ကို နှစ်ဖက်လုံး filter လုပ်သည်။

### Nearby

> **Canonical — `[O]-08` (2026-12-15, `RD-025`) + `RD-029`/`RD-031`–`RD-035`:** Nearby Discovery ကို ဆက်လက်ထားရှိသည်။ Personal profile သည် township-only (`[O]-02`) ဖြစ်ပြီး Nearby module နှင့် မရောရ။ Geohash-7 (153 m) + jitter 200–500 m (period ၁ ပတ် — `RD-029`) + `ST_SnapToGrid`၊ client သို့ band/bearing သာ ပို့သည်။ Raw GPS ကို memory-only သိမ်းသည်။ Geohash ကို Phase 1 တွင်သာ (`RD-031`)။ Background location ကို explicit consent ဖြင့်သာ (`RD-032`)။ P2P throughput ကို ပုံသေကိန်းဂဏန်း မကြေညာရ (`RD-033`)။ Transfer history ကို on-device (`RD-034`)။ Radar ကို Profile-only၊ Discover တွင် မပြ (`RD-035`)။ အောက်ပါ guide ဖော်ပြချက်သည် နည်းပညာ `PROPOSED` အသေးစိတ်သာ ဖြစ်သည်။

- ကြည့်သူ၏ township အတွင်းသာ။ radius parameter လက်မခံ။
- Boost လုပ်ထားသော business post အများဆုံး ၃ ခုကို ထိပ်တွင် ကပ်။ *(Boost/business post သည် v1 မှ ချန်လှပ်ထားသည် — `RD-027`)*
- ထို့နောက် chronological။ Cursor သည် `(created_at, id)`။
- Township မသတ်မှတ်ရသေးလျှင် `NEARBY_TOWNSHIP_REQUIRED` ပြန်ပေး။ IP မှ မခန့်မှန်းရ။

### Wallet နှင့် reconciliation

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** Ledger/points/vouchers/boosts များသည် v1 တွင် မပါဝင်ပါ။ အောက်ပါ query များသည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်သည်။

```sql
-- nightly: entry တိုင်း သုည ဖြစ်ရမည်
SELECT entry_id FROM ledger.postings
GROUP BY entry_id HAVING sum(amount) <> 0;

-- balance အနုတ် မဖြစ်ရ
SELECT count(*) FROM ledger.balances WHERE balance < 0;
```

## 6.7 Retention နှင့် ဖျက်ခြင်း

> **Canonical — `RD-043` (2026-12-15) retention matrix v2 (APPROVED):**
> - ကိုယ်ရေးကိုယ်တာ ဒေတာကို T0 + 30 ရက်တွင် purge။
> - Backup မှ purge ကို **≤ T0 + 35 ရက်**။
> - ငွေရေးကြေးရေး မှတ်တမ်းကို `FIN-01` အရ **၅ နှစ်** (pseudonymous) သိမ်း။
> - တရားရေးဆိုင်ရာ ထိန်းသိမ်းမှုရှိလျှင် `LEG-06` အရ suspend။
> - **၃ နှစ် tier မရှိ။** ၃ နှစ် tier ကို ဥပဒေရေးရာ စာဖြင့် ထင်မြင်ချက် မရမချင်း တည်ဆောက်မရ (`O-17`/`LEG-01`–`LEG-03` — counsel `PENDING`)။
> - မှတ်ချက် — `08-SECURITY-PRIVACY.md` သည် repo တွင် tracked မဟုတ်သောကြောင့် ကိုးကားထားသော `FIN-01`/`LEG-06` ကို recorded အဖြစ် သယ်ဆောင်ထားပြီး source verification စောင့်ဆိုင်းနေသည်။
>
> အောက်ပါ table သည် technical guide proposal (`PROPOSED`) ဖြစ်ပြီး `RD-043` matrix v2 နှင့် ကွဲလွဲလျှင် `RD-043` က ဦးစားပေးသည်။

| ဒေတာ | စည်းမျဉ်း | ဆောင်ရွက်ချက် |
|---|---|---|
| Session သက်တမ်းကုန် | `expires_at < now() - 7d` | DELETE |
| Idempotency key | `expires_at < now()` | DELETE |
| Outbox ပြီး | `processed_at < now() - 7d` | DELETE |
| Media pending | ၂၄ နာရီကျော် | Row + R2 object ဖျက် |
| ဖျက်ထားသော ပို့စ် media | ၃၀ ရက်ကျော် | R2 object ဖျက် |
| Reports | ၁၂ လကျော် | DELETE (aggregate သိမ်း) |
| Moderation actions | ၂၄ လကျော် | DELETE |
| Audit log | ၂၄ လကျော် | R2 archive ပြီး DELETE |
| Account deletion | တောင်းဆိုပြီး ၃၀ ရက် (T0 + 30 — `RD-043`) | Anonymize / purge |
| Backup purge | **≤ T0 + 35 ရက်** — `RD-043` | Backup မှ ဖျက် |
| Ledger / ငွေရေးကြေးရေး | ၅ နှစ် — `FIN-01` (`RD-043`); v1 တွင် ledger မပါ (`RD-027`) | မဖျက်၊ owner ကို pseudonymize |
| Legal hold | `LEG-06` — `RD-043` | Purge/completion ကို suspend |

အကောင့်ဖျက်ခြင်း အစဉ်။ status='deleted' → custom_id/name/bio/avatar/township အစားထိုး → oauth/devices/sessions/settings/dating/likes/comments ဖျက် → posts body `[deleted]` → messages body NULL → ငွေရေးကြေးရေး မှတ်တမ်း (ရှိလျှင်) ကို pseudonymous id ဖြင့် `FIN-01` အတိုင်း ၅ နှစ် သိမ်း → audit `user.delete_completed` ရေး။ Legal hold (`LEG-06`) ရှိလျှင် အလယ်အဆင့်များကို ပိတ်ပြီး မှတ်တမ်းတင်ရမည်။

## 6.8 Backup နှင့် restore

| အချက် | တန်ဖိုး |
|---|---|
| Tool | pgBackRest |
| Full backup | နေ့စဉ် 02:00 Asia/Yangon |
| Differential | ၆ နာရီတစ်ကြိမ် |
| WAL | ဆက်တိုက် archive |
| Retention | 14 daily၊ 8 weekly၊ 6 monthly |
| Destination | R2 (သီးခြား credential) |
| Encryption | AES-256-cbc |
| Restore drill | လစဉ်၊ throwaway instance |

Restore ပြီးတိုင်း စစ်ရမည့် query ၄ ခု။ `schema_version` က လက်ရှိနှင့် ကိုက်၊ `users` အရေအတွက် ကိုက်၊ `sum(postings) = 0`၊ balance အနုတ် ၀။ Drill ကို `evidence/DR-YYYY-MM.md` တွင် RTO အပါအဝင် မှတ်တမ်းတင်ရမည်။

## 6.9 Schema invariant test ၁၀ ခု

1. `kind='biz'` တွင် `business_id` မပါလျှင် fail။
2. `kind='biz'` တွင် အခြားသူပိုင် business ပါလျှင် fail။
3. Business post ၏ reach သည် business ၏ reach နှင့် မကိုက်လျှင် fail။
4. Unbalanced posting ကို commit တွင် ပယ်။
5. Balance ကို အနုတ်သို့ အပ်ဒိတ်လျှင် fail။
6. Posting ကို ပြင်/ဖျက်လျှင် fail။
7. Audit row ကို ပြင်/ဖျက်လျှင် fail။
8. `age_confirmed_at` မပါဘဲ dating enable လျှင် fail။
9. တူညီ `device_key_hash` ဖြင့် active device နှစ်ခု ဖြစ်လျှင် fail။
10. `for_you_posts` တွင် `kind='biz'` ဘယ်တော့မှ မပါ။

## 6.10 Migration checklist

- [ ] နံပါတ်သည် လက်ရှိ `schema_version` ၏ နောက်တစ်ခု။
- [ ] Database အလွတ်တွင် CI က run လို့ရ။
- [ ] Production-shaped snapshot (staging) တွင် run လို့ရ။
- [ ] လက်ရှိ deploy ထားသော binary နှင့် သဟဇာတ (expand အဆင့်)။
- [ ] Index ကို lock မရှည်စေရန် `CONCURRENTLY` (သီးခြား no-tx ဖိုင်)။
- [ ] Constraint ကြီးများအတွက် `NOT VALID` → `VALIDATE`။
- [ ] Rollback/forward-fix အစီအစဉ် ရေးထား။
- [ ] `schema_version` ကို တူညီ transaction တွင် အပ်ဒိတ်။
- [ ] `evidence/migration-<n>.md` တွင် ကြာချိန်၊ lock၊ checksum မှတ်တမ်း။
---

# အပိုင်း ၇ — API စာချုပ်

## 7.1 Transport စည်းမျဉ်း

| အချက် | တန်ဖိုး |
|---|---|
| GraphQL endpoint | `POST /graphql` |
| GET | ပိတ် |
| WebSocket | `/graphql/ws`၊ `graphql-transport-ws` |
| Auth | `Authorization: Bearer <access JWT>` |
| Body အများဆုံး | 1 MB (media က presign ဖြင့် ကျော်) |
| Timeout | server 20s၊ client 30s |
| Compression | Nginx တွင် gzip/brotli |
| CORS | Mobile တွင် Origin မရှိ၊ dashboard က သီးခြား origin။ Wildcard မရ |
| Versioning | Additive သာ။ Field ဖျက်/အမည်ပြောင်းလျှင် deprecation release အရင် |
| Persisted query | Production တွင် မဖြစ်မနေ |
| Introspection | Production တွင် ပိတ် |
| Max depth | 12 |
| Max complexity | 1,000 |
| Max page size | 50 (admin 100) |

Request တိုင်းတွင် `X-Request-Id` ရှိသည်။ Client က UUIDv7 ပေးနိုင်သည်၊ မဟုတ်လျှင် server က ဖန်တီးသည်။ ထို ID သည် log၊ audit row နှင့် error response တွင် တူညီရမည်။

## 7.2 Scalar နှင့် ကိန်းဂဏန်း

- `Time` = RFC 3339 UTC။
- `UUID` = lowercase canonical။
- `JSON` = config/flag အတွက်သာ၊ user content အတွက် မဟုတ်။
- `Upload` မသုံး — media ကို REST presign ဖြင့်။
- Points ကို `Int`၊ MMK ကို `Int`။ ၂.၁ ဘီလီယံကျော်လျှင် `Long`/string သို့ ပြောင်း။
- `reachKm` သည် display decimal။ Mutation က `reachTenthsKm` (integer) ကို လက်ခံသည်။

## 7.3 Query များ

| အုပ်စု | Query |
|---|---|
| Viewer | `viewer` |
| User | `user(id, customId)`၊ `users(township, query, first, after)` |
| Feed | `feed(tab, first, after)`၊ `post(id)`၊ `comments(postId)` |
| Chat | `chats`၊ `chat(id)`၊ `messages(chatId, first, after)` |
| Business | `business(id)`၊ `myBusiness`၊ `myVerification` |
| Points | `pointsAccount`၊ `pointsTransactions`၊ `pointsProducts`၊ `pointsOrders`، `boosts` |
| Growth | `groups(township)`၊ `events(township, upcoming)`، `referral` |
| Dating | `datingProfile`၊ `datingCandidates`၊ `datingMatches`، `datingThread(matchId)` |
| Ops | `myReports`، `notifications` |
| Config | `appConfig` |

## 7.4 Mutation များ

| အုပ်စု | Mutation |
|---|---|
| Onboarding | `completeOnboarding`၊ `updateProfile`၊ `updateSettings`၊ `registerPushToken` |
| Post | `createPost`၊ `deletePost`၊ `likePost`၊ `unlikePost`၊ `addComment`၊ `deleteComment` |
| Social | `follow`၊ `unfollow`၊ `block`၊ `unblock`၊ `mute`၊ `unmute` |
| Chat | `openChat`၊ `sendMessage`၊ `markChatRead`၊ `deleteMessage` |
| Growth | `createGroup`၊ `joinGroup`၊ `leaveGroup`၊ `createEvent`၊ `setEventInterest`၊ `redeemReferral` |
| Business | `priceBusinessPost`၊ `createBusinessPost`၊ `requestVerification`၊ `boostPost`၊ `createPointsOrder` |
| Safety | `report` |
| Dating | `enableDating`၊ `disableDating`၊ `updateDatingProfile`، `likeDatingUser`، `unmatch`، `sendDatingMessage` |
| Notification | `markNotificationRead`၊ `markAllNotificationsRead` |
| Account | `requestAccountDeletion`၊ `cancelAccountDeletion` |

## 7.5 Subscription များ

| Subscription | အသုံးပြုသည့်နေရာ |
|---|---|
| `messageAdded(chatId)` | Chat thread ဖွင့်ထားစဉ် |
| `chatUpdated` | Chat list အပ်ဒိတ် |
| `mediaReady(mediaId)` | Upload ပြီးနောက် |
| `notificationAdded` | In-app notification |

စည်းမျဉ်း။ `connection_init` တွင် auth။ Token သက်တမ်းကုန်လျှင် socket ကို `4401` ဖြင့် ပိတ်။ `chatId` တိုင်းအတွက် membership စစ်။ Connection တစ်ခုလျှင် subscription ၂၀၊ user တစ်ဦးလျှင် connection ၅ ခု။ Heartbeat 30s၊ idle 90s တွင် ပိတ်။

## 7.6 REST endpoint များ

| Method | Path | ရည်ရွယ်ချက် |
|---|---|---|
| POST | `/auth/google` | Google ID token ဖလှယ် |
| POST | `/auth/apple` | Apple identity token ဖလှယ် |
| POST | `/auth/refresh` | Refresh rotate |
| POST | `/auth/logout` | Session ရုပ်သိမ်း |
| GET | `/auth/jwks.json` | Public key |
| POST | `/auth/device/cancel-migration` | ဖုန်းပြောင်းမှု ပယ်ဖျက် |
| POST | `/media/presign` | Upload URL |
| POST | `/media/complete` | Upload ပြီးကြောင်း အတည်ပြု |
| GET | `/media/{id}` | Status |
| GET | `/healthz`၊ `/readyz`၊ `/metrics` | Health/metrics |

## 7.7 Pagination

- Cursor သည် opaque base64url (JSON array)။ Client က မခွဲခြမ်းရ။
- Sort key တွင် `id` အမြဲ ပါရမည်။
- `first` default 20၊ max 50။ ကျော်လျှင် clamp လုပ်၊ error မပေး။
- `hasNextPage` ကို `first+1` ယူပြီး တွက်သည်။
- Public endpoint တွင် offset pagination လုံးဝမရ။

## 7.8 Idempotency

Header — `Idempotency-Key: <uuid>`။

1. Body + operation + actor ကို hash လုပ်။
2. `ops.idempotency_keys` တွင် `ON CONFLICT DO NOTHING` ဖြင့် ထည့်။
3. ထည့်နိုင်လျှင် execute လုပ်ပြီး response သိမ်း။
4. Conflict ဖြစ်ပြီး hash တူလျှင် သိမ်းထားသော response ပြန်၊ `Idempotent-Replay: true`။
5. Hash မတူလျှင် `409 IDEMPOTENCY_CONFLICT`။
6. Key သည် ၂၄ နာရီ အသက်တမ်း။

မဖြစ်မနေ လိုသော mutation များ — `createPost`၊ `createBusinessPost`၊ `boostPost`၊ `sendMessage`၊ `sendDatingMessage`၊ `createPointsOrder`၊ `requestVerification`၊ `requestAccountDeletion`။

## 7.9 Error ပုံစံ

```json
{
  "data": null,
  "errors": [{
    "message": "Not enough points",
    "path": ["createBusinessPost"],
    "extensions": {
      "code": "POINTS_INSUFFICIENT",
      "retryable": false,
      "requestId": "0193..."
    }
  }]
}
```

| Code | HTTP | Client လုပ်ရမည့်အရာ |
|---|---|---|
| `UNAUTHENTICATED` | 401 | Refresh၊ မရလျှင် ပြန် sign-in |
| `FORBIDDEN` | 403 | စာသားပြ၊ ထပ်မကြိုးစားရ |
| `NOT_FOUND` | 404 | Local entity ဖယ် |
| `VALIDATION` | 400 | Field error |
| `RATE_LIMITED` | 429 | `retryAfter` အတိုင်း backoff |
| `POINTS_INSUFFICIENT` | 409 | Points ဝယ်ရန် sheet ဖွင့် |
| `BUSINESS_INACTIVE` | 403 | Business state ပြ |
| `REACH_MISMATCH` | 400 | Business settings ပြန်ယူ |
| `OPENERS_EXHAUSTED` | 409 | Opener limit စာသား |
| `AGE_REQUIRED` | 403 | 18+ gate ဖွင့် |
| `DEVICE_MIGRATION_LIMIT` | 409 | Support လမ်းကြောင်း |
| `IDEMPOTENCY_CONFLICT` | 409 | အလုပ်အသစ်အတွက်သာ key အသစ် |
| `MEDIA_NOT_READY` | 409 | `mediaReady` စောင့် |
| `QUARANTINED` | 403 | Moderation notice |
| `INTERNAL` | 500 | တစ်ကြိမ် ထပ်ကြိုးစား၊ မရလျှင် report |

Client သည် `code` ကို မြန်မာစာသားသို့ map လုပ်သည်။ `message` သည် developer fallback သာ။

## 7.10 Rate limit (API မြင်ကွင်း)

| Operation | Limit | Key |
|---|---|---|
| `auth/*` | 10/min | IP hash |
| GraphQL အားလုံး | 300/min | user |
| `createPost` | 10/min | user |
| `sendMessage` | 60/min | user |
| `report` | 20/day | user |
| `createBusinessPost` | 20/hour | user |
| `boostPost` | 10/day | user |
| `likeDatingUser` | 100/day | user |
| `media/presign` | 20/hour | user |
| `completeOnboarding` | 5/hour | user |
| `setTownship` | 3/day | user |

Limit သည် server config။ Client က `retryAfter` ကို အကောင်အထည်ဖော်ရမည်။

## 7.11 Compatibility မူဝါဒ

- Additive change (field အသစ်၊ default ပါသော enum အသစ်၊ optional input) က အချိန်မရွေး ပို့နိုင်။
- Deprecation ကို အနည်းဆုံး store release တစ်ခု (≥30 ရက်) ထားရမည်။
- Field ဖျက်ခြင်းအတွက် client မသုံးတာ ၃၀ ရက်၊ release note၊ schema version bump လိုသည်။
- Enum အသစ်ကို client က `UNKNOWN` အဖြစ် ခံနိုင်ရမည်။
- Contract test က ယခင် release ၏ persisted operation များကို schema အသစ်တွင် validate လုပ်ရမည်။

## 7.12 API acceptance checklist

- [ ] Schema compile ဖြစ်ပြီး gqlgen output commit ဖြစ်။
- [ ] Value ဖန်တီးနိုင်သော mutation တိုင်း idempotency လိုသည်။
- [ ] List တိုင်း cursor pagination + `first` cap။
- [ ] Field တိုင်း N+1 မရှိ (DataLoader)။
- [ ] Error path တိုင်း stable code။
- [ ] Production တွင် introspection ပိတ်၊ allowlist ကျင့်သုံး။
- [ ] WebSocket auth နှင့် per-room membership test ရှိ။
- [ ] နောက်ဆုံး release manifest နှင့် contract test green။
- [ ] Rate limit config ရှိပြီး test ဖြင့် ဖုံး။
- [ ] `appConfig` တွင် client လိုအပ်သော constant အားလုံး ပါ။

---

# အပိုင်း ၈ — Backend service များ

## 8.1 Boot အစဉ်

Service တိုင်း ငါးဆင့်တူသည် — config load → logger → Postgres/Redis ချိတ် → router → graceful shutdown။ Global mutable singleton မရှိ။

```go
func main() {
    cfg := config.MustLoad()
    log := platform.NewLogger(cfg.Env, cfg.LogLevel)
    ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGINT, syscall.SIGTERM)
    defer stop()
    // ... dependencies ...
    httpSrv := &http.Server{
        Addr: cfg.HTTPAddr, Handler: mux,
        ReadHeaderTimeout: 5 * time.Second,
        ReadTimeout:       15 * time.Second,
        WriteTimeout:      30 * time.Second,
        IdleTimeout:       60 * time.Second,
    }
    // ... listen ... shutdown with 20s timeout ...
}
```

## 8.2 Middleware အစဉ်

```text
RealIP → RequestID → Recoverer → AccessLog → SecurityHeaders
→ BodyLimit(1MB) → Timeout(20s) → Metrics → RateLimit
```

အစဉ်ကို ပြောင်းလျှင် rate limit သို့မဟုတ် timeout အလုပ်မလုပ်နိုင်သည်။ ထို့ကြောင့် test ဖြင့် ကာကွယ်ရမည်။

## 8.3 Auth

### Google

- Signature၊ `iss`၊ `aud` (configured IDs အားလုံး)၊ `exp`၊ `sub` စစ်။
- `email_verified=false` ဖြစ်ပြီး email ပါလျှင် ပယ်။
- Client ပေးသော email/name ကို မယုံ၊ token claim သာ သုံး။

### Apple

- `iss=https://appleid.apple.com`၊ `aud=bundle id`၊ `exp` စစ်။
- `nonce` = SHA-256(raw nonce) ကို constant-time compare။
- Client က raw nonce ကို `/auth/apple` သို့ ပို့ရသည်။
- "Hide My Email" relay သည် identity မဟုတ် — provider identity (`sub`) ကိုသာ ချိတ်ဆက်သည်။ Email ကို notification လိုအပ်မှသာ သိမ်းသည်။

### Identity corpus — အခြေခံမူ

> **Canonical — Owner corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` v1.2/v1.3) + `[O]-09` (2026-12-15, `RD-025`) + `RD-036` + `SEC-02`/`RD-028`:** အောက်ပါ guide အသေးစိတ်သည် corpus နှင့် ကွဲလွဲလျှင် corpus က ဦးစားပေးသည်။

- အလွှာ ၃ ခု — **Device Binding / Provider Identity / Nexus Account**။
- Login provider — Google၊ Apple (iOS)၊ Guest (Android = Google + Guest; iOS = Google + Apple + Guest)။ iOS တွင် Google ကို ပေးလျှင် Sign in with Apple လိုအပ်သည်။
- Provider identity တစ်ခု = အကောင့်တစ်ခု။ `device_bindings` PK — device တစ်ခု = binding တစ်ခု။
- Phone column မရှိပါ (`users.phone` ဖျက်ထားသည်)။ Phone OTP/SMS/email-OTP လမ်းကြောင်း လုံးဝ မရှိ (`SEC-02`၊ `RD-028`)။
- "Hide My Email" relay သည် identity မဟုတ်။ Email ကို notification တစ်ခုခုအတွက် လိုအပ်မှသာ သိမ်းသည်။
- အကောင့်ပြောင်းရွှေ့မှု QR token — 120 s၊ single-use။ Server-side verification။

### Session

> **Canonical policy — `[O]-09` (2026-12-15, `RD-025`) + `RD-036`:** Access token 15 မိနစ်။ Refresh token 30 ရက်၊ single-use rotation + reuse detection (reuse တွေ့လျှင် family revoke ပြီး user ကို အသိပေး)။ Idle 30 ရက်။ Absolute cap 90 ရက်။ Active session အများဆုံး 10 ခု။ အောက်ပါ token format/သိမ်းဆည်းမှု အသေးစိတ် (EdDSA JWT၊ opaque 32-byte၊ `sid` denylist) သည် `[P]` `PROPOSED` သာ (RevC.2:204) ဖြစ်ပြီး `[O]-09` ကို မကျော်နိုင်ပါ။

| Token | Format | TTL | သိမ်းဆည်းမှု | ရုပ်သိမ်း |
|---|---|---|---|---|
| Access | Ed25519 JWT *(PROPOSED)* | 15 မိနစ် (`[O]-09`) | client memory သာ | `sid` denylist *(PROPOSED)* |
| Refresh | 32-byte opaque *(PROPOSED)* | 30 ရက် single-use rotation (`[O]-09`) | secure storage | DB row + family burn (reuse detection, user notify) |
| Admin | 32-byte opaque *(PROPOSED)* | 8 နာရီ (idle 30m) *(PROPOSED)* | HttpOnly cookie | DB row |
| Device key | 32-byte random *(PROPOSED)* | device သက်တမ်း | secure storage | device revoke |

Refresh reuse တွေ့လျှင် family တစ်ခုလုံး ရုပ်သိမ်းပြီး user ကို အသိပေးရမည် (`[O]-09`)။ ၎င်းသည် token ခိုးယူမှုကို ဖော်ထုတ်သည့် အဓိကနည်းလမ်း။ Idle 30 ရက်၊ absolute cap 90 ရက်၊ active session ≤10 (`[O]-09`၊ `RD-036`)။

### Device binding နှင့် account transfer

- **Corpus (အလွှာ ၂):** Device Binding / Provider Identity / Nexus Account အလွှာ ၃ ခု။ တစ် device = binding တစ်ခု (`device_bindings` PK)။ Provider identity တစ်ခု = အကောင့်တစ်ခု။ Phone column မရှိ။ အကောင့်ပြောင်းရွှေ့မှု QR token 120 s single-use၊ server-side verification။
- အောက်ပါ migration အသေးစိတ်သည် **`PROPOSED` technical proposal** (owner corpus/canonical မှ အတည်ပြုထားခြင်း မရှိ) —
  - တစ်အကောင့်လျှင် active device key တစ်ခု၊ တစ် device key လျှင် active account တစ်ခု (partial unique index)။
  - ၃၀ ရက်လျှင် migration ၁ ကြိမ်။ ကျော်လျှင် `DEVICE_MIGRATION_LIMIT` နှင့် support လမ်းကြောင်း။
  - Migration တွင် `cancel_deadline = now() + 24h`။ ဖုန်းအဟောင်းက cancel လုပ်နိုင်သည်။
  - ၂၄ နာရီကျော်လျှင် worker က confirmed လုပ်ပြီး ဖုန်းအဟောင်း session ရုပ်သိမ်း။

### Attestation (risk signal only)

- **Canonical — `[O]-04` (2026-12-15) + `RD-030`:** Platform attestation ကို **risk signal** အဖြစ်သာ သုံးသည်။ Hard gate မဟုတ်။ အကောင့်ဖန်တီးမှုကို အလိုအလျောက် ပိတ်သည့် hard gate တစ်ခုတည်းကိုသာ ဖျက်ထားပြီး GCP KMS နှင့် Play Integrity ကို ထိန်းသိမ်းထားသည်။ iOS provider အဖြစ် **App Attest** ကို Play Integrity နှင့် အတူ အတည်ပြုထားသည် (`RD-030`)။
- Play Integrity (Android) + App Attest (iOS) — risk signal အဖြစ်သာ။ Launch တွင် sign-in ကို ၎င်းတစ်ခုတည်းဖြင့် ပိတ်မရ။
- Risk-decision record လိုအပ်ချက်ကို `SEC-12`/`SEC-P5` အတိုင်း gate မတိုင်မီ ပြည့်စုံစေရမည်။

## 8.4 Onboarding

- `status='pending'` → display name + custom ID + township → `onboarding_completed_at` → `status='active'`။
- Custom ID: lowercase alphanumeric ၄–၁၆၊ reserved list စစ်၊ unique index က truth။
- Availability endpoint ကို 20/min/IP ဖြင့် ကန့်သတ်။
- Township ကို picker မှသာ၊ free text မရ။
- Age confirmation သည် onboarding ၏ အစိတ်အပိုင်း မဟုတ်။ Dating enable တွင်သာ။

## 8.5 Feed

### Rank

`hot_score` ကို worker က နာရီတစ်ကြိမ် တွက်သည်။

```sql
UPDATE social.posts p
SET hot_score =
    (1.0 + ln(1 + p.like_count) * 1.2 + ln(1 + p.comment_count) * 1.5)
    / power(extract(epoch FROM (now() - p.created_at)) / 3600.0 + 2.0, 1.35)
WHERE p.status = 'published' AND p.deleted_at IS NULL
  AND p.created_at > now() - interval '14 days';
```

### For You

- `social.for_you_posts` (view) မှ ဖတ်သည်။ View က `kind <> 'biz'` ကို ပိတ်ထားသည်။
- ကြည့်သူ township page → global fill။
- Block နှစ်ဖက်လုံး filter။
- Empty local page ဖြစ်လျှင် global query သို့ ကျ။

### Nearby

> **`[O]-08` + `RD-027`:** Nearby Discovery သည် canonical `[O]-08` အတိုင်း (အပိုင်း ၆.၆ Nearby ကိုကြ)။ Boost နှင့် business post သည် v1 မှ ချန်လှပ်ထားသည် (`RD-027`)။ အောက်ပါ guide အသေးစိတ်သည် `PROPOSED`။

- Township မရှိလျှင် `NEARBY_TOWNSHIP_REQUIRED`။
- Boost ၃ ခုအထိ ထိပ်၊ ထို့နောက် chronological။ *(v1 တွင် boost မပါ — `RD-027`)*
- Boost segment ကို paginate မလုပ်။

## 8.6 Post ဖန်တီးခြင်း

- `kind='biz'` ကို သာမန် endpoint မှ ပယ်၊ `ErrUseBusinessEndpoint`။
- Body ၁–၅၀၀ rune။ Composer တွင် ၂၀၀ ပြ။
- Media သည် author ပိုင်ဖြစ်ပြီး `ready` ဖြစ်ရမည်။
- Township ကို profile မှ ယူ၊ request မှ မယူ။
- Outbox `post.created` ကို transaction ထဲ ရေး။

## 8.7 Business post နှင့် Points

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** Ledger၊ points၊ vouchers၊ boosts၊ business posts၊ marketplace များသည် v1 တွင် မပါဝင်ပါ။ ဤအပိုင်းတစ်ခုလုံးသည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်သည်။

### ဈေးနှုန်း

```go
func CostForReachTenths(reachTenths int) int64 {
    if reachTenths <= 0 || reachTenths > 50 {
        return 0 // invalid; caller rejects
    }
    return int64(reachTenths)
}
```

Server သည် client ပေးသော cost ကို လုံးဝ မလက်ခံ။ `reachTenthsKm` ကို business ၏ တန်ဖိုးနှင့် တိုက်စစ်ပြီး cost ကို ကိုယ်တိုင် တွက်သည်။

### Transaction အဓိကအချက်

- `idempotency_key` ရှိပြီးလျှင် ရလဒ်တူ ပြန်။
- Business ကို `FOR SHARE`၊ wallet balance ကို `FOR UPDATE OF b`။
- Postings ၂ ကြောင်း ပေါင်းလဒ် သုည။
- Deferred trigger က unbalanced entry ကို ပယ်။
- DB guard က ownership/status/reach ကို ပြန်စစ်။

### Boost

`kind='boost'`၊ ပမာဏ 50 (remote config မှ ဖတ်)၊ post ကို ၂၄ နာရီ သတ်မှတ်။ Post တစ်ခုလျှင် active boost တစ်ခု (partial unique index)။

### Top-up

Dashboard က admin operation ခေါ်သည်။ Order ကို `paid` → `fulfilled`၊ ledger entry `points_purchase` (wallet +points၊ revenue -points)၊ audit တွင် receipt ref။ **Client-facing mutation သည် points ဖန်တီးခွင့် မရှိ။**

## 8.8 Chat

- `openChat` က တူညီ DM ကို ပြန်သုံး။ Self-chat နှင့် block တား။
- `sendMessage` တွင် `ON CONFLICT (chat_id, client_msg_id) DO NOTHING`။
- Conflict ဖြစ်လျှင် ရှိပြီးသား row ပြန် (client retry)။
- `chats.last_message_at` အပ်ဒိတ် + outbox `message.created`။
- Realtime ကို Redis pub/sub ဖြင့် worker မှ ပို့။
- Presence ကို `SET presence:<id> 1 EX 45`။ မရှိမှ push။
- Reconnect တွင် `messages(chatId, after: lastCursor)` ဖြင့် ပြန်ယူ၊ `id` နှင့် `clientMsgId` ဖြင့် dedupe။

## 8.9 Media pipeline

```text
Pick → compress ≤1600px/≤2MB → POST /media/presign
→ PUT presigned URL → POST /media/complete
→ status=scanning → worker: hash + classifier + re-encode
→ ready → derivative CDN URL
```

စည်းမျဉ်းများ။

1. Presigned PUT ၁၀ မိနစ်၊ content-type နှင့် size ကို pin။
2. Complete တွင် `HEAD` ဖြင့် size/type ပြန်စစ်။
3. Worker က hash တွက်၊ vendor list စစ်၊ classify၊ **re-encode** (EXIF/GPS ဖယ်)။
4. ပြသသည်မှာ derivative သာ၊ original က private။
5. Quarantine ဖြစ်လျှင် derivative မဖန်တီး၊ API/CDN မှ မရ။
6. SVG ကို ပယ် (XSS vector)။
7. Image bomb ကို dimension/memory limit ဖြင့် ကာကွယ်။
8. Filename ကို key အဖြစ် မသုံး၊ server-generated UUID သာ။

## 8.10 Growth

- `createGroup` — name၊ privacy၊ township (profile မှ)၊ owner membership ကို transaction ထဲ။ `member_count` ကို trigger က ထိန်း။
- `createEvent` — အနာဂတ်၊ ≤၁ နှစ်၊ township။ Group-scoped ဖြစ်လျှင် membership လိုသည်။
- `toggleEventInterest` — `ON CONFLICT DO NOTHING` / `DELETE`၊ 60/hour။
- `referralCode` — ပထမဆုံး share တွင် ဖန်တီး၊ owner-only။
- `redeemReferral` — self/existing/ကုန်ဆုံးပြီး code ကို ပယ်၊ ၇ ရက် anti-fraud window။ Launch တွင် ဆုသည် ငွေမဟုတ် (badge)။

## 8.11 Dating

- `enableDating` တွင် `ageConfirmed` မပါလျှင် `AGE_REQUIRED`။
- DB check `ck_dating_age` က `age_confirmed_at` မပါဘဲ enable မဖြစ်စေရ။
- Like သည် reciprocal ဖြစ်မှ match ဖန်တီး။ Pair ကို canonical စီ (`user_a < user_b`)။
- Match ဖြစ်လျှင် thread ဖန်တီး + outbox `dating.matched`။
- Opener limit ကို `threads.opener_count` ဖြင့် ထိန်း၊ ပြန်ကြားမှ reset။
- Dormancy job က ၇ ရက်ပြည့်လျှင် `dormant_at` သတ်မှတ်။ Dormant thread က read-only၊ reopen တစ်ကြိမ် (audit)။

## 8.12 Moderation နှင့် ops

- `report` တွင် category `minor` ဖြစ်လျှင် priority=1 အလိုအလျောက်။
- `minor`၊ business ပေါ်ရှိ `nudity`၊ repeat offender အတွက် target ကို ချက်ချင်း `quarantined`။
- Staff mutation တိုင်း `ops.audit_log` ကို တူညီ transaction တွင် ရေး။ Staff ဖြစ်လျှင် reason မဖြစ်မနေ။
- Remote config ကို 30s တစ်ကြိမ် refresh၊ မမှန်လျှင် နောက်ဆုံးတန်ဖိုး ဆက်။

## 8.13 Outbox နှင့် worker

Claim query။

```sql
WITH claimed AS (
  SELECT id FROM ops.outbox
   WHERE processed_at IS NULL AND attempts < 10
   ORDER BY created_at
   FOR UPDATE SKIP LOCKED
   LIMIT 50
)
UPDATE ops.outbox o SET attempts = o.attempts + 1
FROM claimed c WHERE o.id = c.id
RETURNING o.id, o.topic, o.payload, o.attempts;
```

| Topic | ဆောင်ရွက်ချက် |
|---|---|
| `post.created` | Feed cache invalidate၊ follower notify (batch) |
| `business_post.created` | အထက်ပါ + dashboard metric |
| `message.created` | Redis channel သို့ ပို့၊ မရှိလျှင် push |
| `report.created` | Auto-triage၊ P1 တွင် page |
| `media.scan` | Hash/classify/re-encode |
| `dating.matched` | နှစ်ဦးလုံးသို့ push၊ thread ဖန်တီး |
| `user.suspended` | Session revoke၊ feed မှ ဖယ် |
| `points.purchased` | Receipt notify၊ dashboard refresh |

Scheduled job များ။ `outbox.publish` (1s)၊ `feed.recompute` (10m)၊ `dating.dormancy` (1h)၊ `retention` (1h)၊ `ledger.reconcile` (daily 03:00)၊ `backup.verify` (daily 04:00)၊ `referrals.qualify` (1h)၊ `device_migrations.resolve` (5m)။

## 8.14 Notification

- FCM HTTP v1။ APNs က Phase 2။
- Payload တွင် content မထည့် — `{"type":"chat","chatId":"...","title":"New message"}`။
- `(user, type, ref_id)` ဖြင့် ၅ မိနစ်အတွင်း dedupe။
- `notif_*` setting နှင့် quiet hours (22:00–07:00 Asia/Yangon) ကို လိုက်နာ။ Safety notification ကို quiet hours မှ မပိတ်။

## 8.15 Log၊ metric၊ trace

Log သည် JSON၊ stdout၊ journald က စုသည်။ `user` ကို short hash ဖြင့်သာ။ Token၊ body၊ email၊ coordinate မပါ။

| Metric | Type | Label |
|---|---|---|
| `http_requests_total` | counter | svc, route, status |
| `http_request_duration_seconds` | histogram | svc, route |
| `graphql_operations_total` | counter | operation, status |
| `db_pool_in_use` | gauge | svc |
| `outbox_pending` | gauge | topic |
| `outbox_oldest_age_seconds` | gauge | — |
| `ledger_reconcile_mismatches` | gauge | — |
| `media_scan_failures_total` | counter | reason |
| `push_sent_total` | counter | provider, status |
| `ws_connections` | gauge | — |

Trace သည် OpenTelemetry + W3C `traceparent`။ Production တွင် 5%၊ staging တွင် 100%။ SQL span တွင် statement ကို operation name ဖြင့် redact။

## 8.16 Backend security checklist

- [ ] SQL အားလုံး parameterized။
- [ ] Mutation တိုင်း actor ကို token မှ ပြန်ယူ။
- [ ] Business ownership ကို service နှင့် DB trigger နှစ်ခုလုံးတွင် စစ်။
- [ ] Money path တွင် idempotency + lock + deferred trigger။
- [ ] Upload URL တွင် type/size ကန့်သတ်၊ complete တွင် ပြန်စစ်။
- [ ] Internal endpoint တွင် token + loopback။
- [ ] JWT တွင် issuer/audience pin၊ `kid` ဖြင့် rotate။
- [ ] Refresh reuse က family burn။
- [ ] Auth/post/report/message/presign တွင် rate limit။
- [ ] Error တွင် အတွင်းအချက် မပေါက်။
- [ ] Log တွင် secret/content မပါ။
- [ ] Release တွင် `govulncheck` clean။
---

# အပိုင်း ၉ — Flutter application

## 9.1 Stack နှင့် မူ

| ကိစ္စ | ရွေးချယ်မှု | အကြောင်း |
|---|---|---|
| State | Riverpod | Test လွယ်၊ BuildContext နှင့် မချိတ် |
| Navigation | `go_router` | Deep link၊ typed route၊ guard |
| API | `graphql_flutter` + `graphql_codegen` | Contract မှ typed operation |
| Secret storage | `flutter_secure_storage` | Keystore/Keychain |
| Cache | `shared_preferences` (theme) + `drift` (offline queue) | မလျှို့ဝှက် vs တာရှည်ခံ queue |
| Image | `cached_network_image` | Disk cache |
| Push | `firebase_messaging` | FCM |
| Auth | `google_sign_in`၊ `sign_in_with_apple` | Native |
| Media | `image_picker` + `flutter_image_compress` | Storage permission မလို |
| L10n | `flutter_localizations` + ARB | မြန်မာဦးစားပေး |
| Error | `freezed` result + centralized mapper | UI တွင် raw exception မရ |

မူ ၅ ချက်။

1. Tier၊ points၊ permission အတွက် server က truth။ Client က ရလာတာကို ပြသာ။
2. Location permission မတောင်း။ `ACCESS_FINE_LOCATION`/`ACCESS_COARSE_LOCATION` ကို manifest တွင် မထည့်ရ။
3. Chat နှင့် draft အတွက် offline-first၊ ငွေအတွက် online မဖြစ်မနေ။
4. Screen တိုင်းတွင် loading၊ empty၊ error၊ offline state ရှိရမည်။
5. User-facing string ကို hardcode မလုပ်၊ ARB သာ။

## 9.2 ဖွဲ့စည်းပုံ

```text
apps/mobile/lib/
├── main_dev.dart / main_stg.dart / main_prod.dart
├── app/            # app.dart, router.dart, bootstrap.dart, theme/
├── core/           # env, graphql_client, token_store, device_key,
│                   # secure_store, api_error, connectivity, analytics
├── features/       # auth, home, composer, post, chat, discover,
│                   # business, dating, profile, settings, notifications
├── graphql/        # ops/*.graphql + generated/
└── l10n/           # app_en.arb, app_my.arb
```

## 9.3 Flavor နှင့် config

| Flavor | applicationId | API |
|---|---|---|
| dev | `mm.nexus.app.dev` | local |
| stg | `mm.nexus.app.stg` | staging |
| prod | `mm.nexus.app` | `https://api.nexus.mm` |

တန်ဖိုးများကို CI က ထည့်သည်၊ repo တွင် commit မလုပ်ရ။ `minSdk 24`၊ `targetSdk 35` (Play ၏ လက်ရှိလိုအပ်ချက်ကို submit မတိုင်မီ ပြန်စစ်)။

## 9.4 Bootstrap နှင့် auth

Startup အစဉ်။ `WidgetsFlutterBinding` → crash handler → Firebase → `SecureStore` → `TokenStore.load()` → `DeviceKey.ensure()` → GraphQL client → `ProviderScope`။

- Access token ကို memory တွင်သာ။
- Refresh ကို single-flight။ 401 ပြိုင်တူလာလျှင် refresh တစ်ကြိမ်တည်း။
- `REFRESH_REUSE`/`UNAUTHENTICATED` ဖြစ်လျှင် token ရှင်းပြီး Welcome သို့။
- Logout တွင် secure storage၊ subscription နှင့် query cache ရှင်း။

Sign-in ရလဒ် ကိုင်တွယ်ပုံ။

| ရလဒ် | UI |
|---|---|
| 200၊ onboarding မလို | Home |
| 200၊ onboarding လို | Onboarding |
| 409 `DEVICE_BOUND` | "ဒီဖုန်းက အခြားအကောင့်နှင့် ချိတ်ထားသည်" → migrate/cancel |
| 409 `DEVICE_MIGRATION_LIMIT` | Support screen |
| 403 `ACCOUNT_SUSPENDED` | Suspension notice |
| 429 | Backoff screen |

## 9.5 Tier gating

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** Business posts၊ points၊ boosts၊ ledger၊ vouchers၊ marketplace များသည် v1 တွင် မပါဝင်ပါ။ အောက်ပါ business composer/points panel သည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်သည်။

```dart
List<ComposerTab> tabsFor(Viewer v) {
  final base = [ComposerTab.feeling, ComposerTab.photo, ComposerTab.nearby];
  final active = v.user.tier == Tier.business && v.business?.status == BusinessStatus.active;
  return active ? [...base, ComposerTab.business] : base;
}
```

စည်းမျဉ်းများ။

- Tier 1 — tab ၃ ခု၊ ၃ ကော်လံ။
- Tier 2 — tab ၄ ခု၊ ၄ ကော်လံ၊ Business အမြဲပါ။
- Grid ကို explicit `tier` state ဖြင့် တည်ဆောက်၊ CSS class ဖြင့် ဖျောက်ခြင်း မရ။
- Server က `tier=business` ပေးပြီး business null/inactive ဖြစ်လျှင် tab ၃ ခုနှင့် "Finish business setup" banner ပြ။ ကျိုးနေသော points panel ကို ဘယ်တော့မှ မပြ။
- Tier ကို user က toggle မလုပ်နိုင်။ Server state သာ။

Business composer ပုံစံ။

```text
Reach:  ○ 0.4 km (4)   ● 0.8 km (8)   ○ 1.5 km (15)
Your Points: 42
Cost: 8 points · Remaining: 34
[Post · 8 Points]   (disabled if balance < cost)
"Contact Nexus to buy Points"
```

အပြုအမူ။ Quote ကို open/reach ပြောင်းတိုင်း debounce 250ms ဖြင့် ခေါ်။ Server ၏ `costPoints`၊ `balancePoints`၊ `canAfford` ကို ပြ။ Submit တွင် persisted idempotency key။ `POINTS_INSUFFICIENT` ဖြစ်လျှင် wallet ပြန်ယူပြီး buy sheet။ အောင်မြင်လျှင် Home → Nearby သို့ သွားပြီး post ကို ရှေ့ဆုံးထည့်၊ "Posted! 8 Points deducted. Remaining: 34" ပြ။

## 9.6 တည်နေရာနှင့် privacy

> **Canonical — `[O]-02` + `[O]-08` (2026-12-15, `RD-025`) + `RD-029`/`RD-031`–`RD-035`:** Personal profile သည် township-only။ Nearby Discovery သည် သီးခြား module — geohash-7 (153 m) + jitter 200–500 m (period ၁ ပတ် — `RD-029`) + `ST_SnapToGrid`၊ client သို့ band/bearing သာ၊ raw GPS memory-only၊ personal profile နှင့် မရောရ။ Geohash Phase 1 တွင်သာ (`RD-031`)။ Background location ကို explicit consent ဖြင့်သာ (`RD-032`)။ P2P throughput ကို ပုံသေကိန်းဂဏန်း မကြေညာရ (`RD-033`)။ Transfer history on-device (`RD-034`)။ Radar Profile-only၊ Discover တွင် မပြ (`RD-035`)။

- Manifest/Info.plist တွင် location permission မရှိ — **မှတ်ချက်:** ဤစာကြောင်းသည် Nearby Discovery မတိုင်မီ ရေးထားခြင်းဖြစ်သည်။ Nearby အတွက် location permission ကို explicit consent ဖြင့်သာ (`RD-032`) တောင်းမည်ဖြစ်ပြီး raw GPS ကို memory-only သိမ်းသည် (`[O]-08`)။ Permission မတောင်းမီ/မရှိဘဲ Nearby feature မဖွင့်ရ။
- Township ကို `appConfig.townships` မှ ရွေး။
- Nearby header တွင် `Kamayut, Yangon` နှင့် "တည်နေရာကို မြို့နယ်အဆင့်သာ သိမ်းဆည်းထားသည် — Kamayut။ တိကျသော GPS တည်နေရာကို မသိမ်းပါ။" ပြ။ *(မူရင်း "GPS မသုံးပါ" ဟူသော စာသားသည် `[O]-08` Nearby Discovery နှင့် မကိုက်ညီတော့ပါ — `PROPOSED` copy အသစ်ကို owner အတည်ပြုရန် လိုသည်။)*
- Township ပြောင်းလျှင် Settings → Location → confirm။ 3/day limit။
- Analytics/crash တွင် township ကို free-form string အဖြစ် မထည့်ရ။

## 9.7 Feed

- For You တွင် `kind == BIZ` မပါ (server က ပိတ်၊ client က debug တွင် assert)။
- Nearby တွင် boost ထိပ်။
- Pull-to-refresh က cursor reset။ Infinite scroll က `endCursor`။
- Cold start တွင် cache ပထမစာမျက်နှာ ချက်ချင်းပြ၊ ထို့နောက် revalidate။
- Post card တွင် မြန်မာ line-height 1.75။ `maxLines` ကို ascender/descender မစမ်းဘဲ မသုံးရ။
- Like ကို optimistic + rollback။

Pagination state တွင် `posts`၊ `endCursor`၊ `hasNext`၊ `loadingMore`၊ `error` ပါ။ Dedupe ကို `id` ဖြင့်။ မိနစ် ၂ ကျော် optimistic placeholder ကို ဖယ်။ Refresh မှလွဲ၍ page ကို ပြန်စီမရ။

## 9.8 Composer နှင့် media

```text
Pick → compress ≤1600px/≤2MB → presign → PUT → complete
→ poll /media/{id} သို့မဟုတ် mediaReady → Post enable
```

စည်းမျဉ်းများ။ ပို့စ်တစ်ခုလျှင် ဓာတ်ပုံ ၄ ပုံအထိ၊ server cap 10MB၊ client target 2MB။ Quarantine ဖြစ်လျှင် media ဖယ်ပြီး ကြားနေသော moderation စာသား။ Body ကို composer တွင် ၂၀၀ ပြ (server 500)။ Draft ကို locally သိမ်း၊ post အောင်မြင်လျှင် ရှင်း။ Quote မရသေးလျှင် သို့မဟုတ် `canAfford=false` ဖြစ်လျှင် Post ကို ပိတ်။

## 9.9 Chat

ပို့သည့်လမ်း။

1. `clientMsgId = uuidv7()` ဖန်တီး၊ local queue တွင် `sending` ဖြင့် သိမ်း။
2. Thread တွင် optimistic ထည့်။
3. `sendMessage` ကို `Idempotency-Key = clientMsgId` ဖြင့် ခေါ်။
4. အောင်မြင်လျှင် `sent`၊ server id ဖြင့် အစားထိုး။
5. Network error ဖြစ်လျှင် queue တွင် ထား၊ 2s → 4s → 8s (cap 60s) ဖြင့် ထပ်။
6. `NOT_MEMBER`/`BLOCKED` ဖြစ်လျှင် `failed` ပြီး thread မှ ဖယ်။

လက်ခံသည့်လမ်း။ Thread ဖွင့်ထားစဉ် `messageAdded` subscribe။ `id` နှင့် `clientMsgId` ဖြင့် dedupe။ Reconnect တွင် `messages(after: lastCursor)` ဖြင့် merge။ Foreground ဖြစ်ပြီး thread မြင်နေလျှင် `markChatRead`။

Offline တွင် Drift table `pending_messages` က app restart ကို ခံနိုင်ရမည်။ **ငွေဆိုင်ရာ operation ကို offline queue မလုပ်ရ** — business post က fail-closed။

## 9.10 Dating

- Entry တွင် 18+ confirmation sheet၊ copy ရှင်းလင်း၊ pre-check မရ။
- `ageConfirmed: true` ပို့၊ server က `age_confirmed_at` မှတ်။
- Candidate card တွင် ဓာတ်ပုံ၊ name၊ township၊ bio။ မီတာအကွာအဝေး မပြ။
- Like ပြီး matched ဖြစ်လျှင် match screen + thread။
- Thread တွင် "2 of 3 openers left" နှင့် dormancy state ပြ။
- Dating surface တိုင်းမှ report/block ကို ၂ ချက်အတွင်း ရောက်ရမည်။

## 9.11 ဘာသာစကားနှင့် စာလုံး

- `app_my.arb` က source၊ `app_en.arb` က mirror။ Key set မတူလျှင် CI fail။
- Noto Sans Myanmar (သို့မဟုတ် အတည်ပြု brand font) ကို bundle။ Line height 1.75။ Negative letter spacing မရ။
- 1.0၊ 1.3၊ 2.0 text scale တွင် စမ်း။
- ဂဏန်း/ရက်စွဲကို `intl` ဖြင့် `my_MM`/`en_US`။ MMK ကို `1,200 Ks`။
- Tone — ရိုးရှင်း၊ ယဉ်ကျေးမှု၊ second person။ နားလည်ရခက်သော ဝေါဟာရကို မလိုအပ်ဘဲ မဘာသာပြန်ရ။

## 9.12 Error၊ offline၊ empty

| State | UI |
|---|---|
| Loading (ပထမ) | Skeleton ၃–၅ row |
| Loading (ထပ်) | Footer spinner |
| Empty | ပုံ + လုပ်ဆောင်ချက် တစ်ခု |
| Error | စာသား + Retry (`requestId` ကို details sheet) |
| Offline | Banner + cache content၊ network လိုသော action ကို ပိတ်ပြီး ရှင်း |

`code` → မြန်မာစာသား mapping ကို တစ်နေရာတည်းတွင် ထား။ Raw error ကို UI သို့ တိုက်ရိုက် မပို့ရ။

## 9.13 Performance budget

| Metric | Budget |
|---|---|
| Cold start → first frame | ≤1.5s |
| Cold start → cached feed | ≤2.5s (mid-range Android) |
| Scroll jank | <1% frames >16ms |
| Feed image memory | ≤80MB |
| APK (arm64) | ≤30MB |
| Chat send p95 (online) | ≤800ms |

နည်းလမ်းများ — `const` constructor၊ `ListView.builder`၊ decode တွင် resize၊ compression ကို isolate၊ like တွင် feed တစ်ခုလုံး မပြန် rebuild。

## 9.14 Test

| အမျိုးအစား | ဖုံးလွှမ်းရမည့်အရာ |
|---|---|
| Unit | Pricing preview၊ cursor merge၊ error mapping၊ refresh single-flight |
| Widget | Composer tab free/business၊ points panel disabled၊ privacy copy၊ onboarding validation၊ optimistic bubble |
| Golden | Login၊ feed၊ chat-offline (my-MM) — **CI တွင်သာ** |
| Integration | sign-in → onboarding → post → like → chat → business post → insufficient → township change |

Local Windows တွင် my-MM golden ၃ ခုသည် font မရှိသောကြောင့် ~0.3–0.5% ကွာသည်။ ၎င်းကို environmental အဖြစ် သတ်မှတ်ပြီး **local တွင် golden မဖန်တီးရ**။ CI က reference။

## 9.15 Android signing

- Upload keystore ကို `key.properties` (gitignore) ဖြင့် ချိတ်။
- `key.properties` မရှိလျှင် release build က **fail** ရမည်။ Debug key သို့ မကျရ။
- Build အမိန့်။

```bash
flutter build appbundle --release --flavor prod -t lib/main_prod.dart \
  --dart-define=FLAVOR=prod \
  --dart-define=API_BASE=https://api.nexus.mm \
  --dart-define=WS_BASE=wss://api.nexus.mm \
  --obfuscate --split-debug-info=build/symbols
```

- Verify။ `apksigner verify --print-certs`။ မျှော်မှန်း signer — `CN=Golden Goal, O=NEXUS, C=MM`၊ SHA-256 `76cefa0bd66dbec47838d0b0770ea0942bf89881a8a9f00a461b04c7f689a79f`။
- Keystore ကို repo အပြင် နှစ်နေရာနှင့် secret manager တွင် backup။ ပျောက်လျှင် update လမ်းကြောင်း ပြတ်သည်။

## 9.16 Push နှင့် deep link

Push payload က data-only ကို ဦးစားပေး — `{"type":"chat","chatId":"...","refId":"..."}`။ မက်ဆေ့ချ်စာသား၊ reporter အထောက်အထား မပါရ။ Channel — `nexus_messages` (high)၊ `nexus_system` (default)။

| Link | ရောက်မည့်နေရာ |
|---|---|
| `https://nexus.mm/u/<customId>` | Profile |
| `https://nexus.mm/p/<postId>` | Post |
| `https://nexus.mm/i/<code>` | Referral |
| `https://nexus.mm/b/<businessId>` | Business |
| `https://nexus.mm/c/<chatId>` | Chat |

Android App Links တွင် `assetlinks.json` ကို **Play App Signing certificate** ၏ SHA-256 ဖြင့် ထည့်ရမည် (upload key မဟုတ်)။ Unauthenticated deep link ကို `pendingLocation` အဖြစ် သိမ်းပြီး onboarding ပြီးမှ ပြန်ဖွင့်။

## 9.17 Accessibility

- Tap target အနည်းဆုံး 48×48 dp။
- Icon-only ခလုတ်တိုင်းတွင် semantic label။
- Body text contrast ≥4.5:1 (theme နှစ်ခုလုံး)။
- Dynamic type 2.0 အထိ မညှပ်ရ။
- Screen reader အစဉ်က မြင်ကွင်းအစဉ်နှင့် ကိုက်။
- `disableAnimations` ကို လိုက်နာ။

## 9.18 Release checklist

- [ ] `pubspec.yaml` version နှင့် `versionCode` တိုး။
- [ ] `flutter analyze --fatal-infos` clean။
- [ ] CI တွင် test အားလုံး (golden အပါ) green။
- [ ] Release build က upload key ဖြင့် လက်မှတ်ထိုး၊ verify ကိုက်။
- [ ] Merged manifest တွင် location permission မရှိ (`aapt dump permissions`)။
- [ ] Cleartext traffic ပိတ်၊ HTTPS/WSS သာ။
- [ ] `assetlinks.json` က Play signing cert နှင့် ကိုက်။
- [ ] Privacy policy URL အသက်ရှင်၊ in-app နှင့် store တွင် link။
- [ ] Account deletion ကို in-app နှင့် web URL နှစ်ခုလုံးတွင် ရ။
- [ ] Low-end Android တွင် crash-free smoke run။
- [ ] Symbol upload၊ mapping archive။
- [ ] AAB ကို မှန်ကန်သော track သို့ တင်။

---

# အပိုင်း ၁၀ — Super Dashboard

## 10.1 ရည်ရွယ်ချက်

| Mode | ဖြေသည့် မေးခွန်း |
|---|---|
| **Platform** | စနစ် ကျန်းမာလား၊ ဘယ်သူ abuse လုပ်နေလဲ၊ moderation queue တွင် ဘာရှိလဲ၊ ဘယ် business verify ပြီးလဲ၊ ငွေ ကိုက်ညီလား |
| **My Business** | Points ဘယ်လောက်ရှိလဲ၊ ပို့စ် reach ရောက်လား၊ verification ဘယ်သူတောင်းလဲ၊ boost ဘယ်ခု active လဲ |

Dashboard သည် mobile feature မဟုတ်။ `https://admin.<domain>` တွင် static app၊ Cloudflare Access နှင့် app-level MFA နောက်တွင်၊ admin API ကို loopback ဖြင့် ချိတ်သည်။

## 10.2 Stack

> **Canonical — `[O]-01` (2026-12-15, `RD-025`):** Stack သည် **Go + GraphQL BFF + Flutter Web dashboard + GCP KMS**။ အောက်ပါ React 18 + TypeScript + Vite သည် layer 4 Part 07 ၏ `PROPOSED` proposal သာ ဖြစ်ပြီး `[O]-01` ကို မကျော်နိုင်ပါ။ Dashboard UI ကို **Flutter Web** အဖြစ် သတ်မှတ်သည်။ ကျန်ရှိ library ရွေးချယ်မှုများ (routing/data/form/chart/table/test/codegen) သည် `PROPOSED` အသေးစိတ်သာ။

| အလွှာ | ရွေးချယ်မှု |
|---|---|
| UI | **Flutter Web** (`[O]-01`, 2026-12-15) — အောက်ပါ React 18 + TS + Vite သည် `PROPOSED` Part 07 proposal သာ |
| Routing | React Router |
| Data | TanStack Query + `graphql-request` |
| Form | React Hook Form + Zod |
| Chart | Recharts |
| Table | TanStack Table |
| Style | CSS modules + design token |
| Test | Vitest + Playwright |
| Codegen | GraphQL Code Generator |

SSR မရှိ။ ထို့ကြောင့် production တွင် Node runtime မလို။ Authorization ကို admin API က အမြဲ ပြန်စစ်သည်။

## 10.3 Access လမ်းကြောင်း

```text
Owner browser → Cloudflare Access (Google SSO allowlist; email-OTP မသုံးရ — SEC-02/RD-028)
→ Nginx admin.<domain> → /var/www/nexus-admin (static)
→ POST /admin/graphql → 127.0.0.1:8090
→ Postgres (nexus_moderator reads, service role for ledger functions)
```

စည်းမျဉ်းများ။ Admin API ကို public internet မှ မရရ။ Cloudflare Access က ပထမ၊ app MFA က ဒုတိယ။ `X-Robots-Tag: noindex`၊ `frame-ancestors 'none'`။ Cloudflare Access တွင် **email OTP လုံးဝ မသုံးရ** — `SEC-02`/`RD-028` အရ email-OTP လမ်းကြောင်း ဖယ်ထားသည်။ Google SSO allowlist သာ။

## 10.4 Staff login

> **မှတ်ချက်:** အောက်ပါ TOTP/recovery code သည် `PROPOSED` technical proposal ဖြစ်ပြီး Owner အတည်ပြုချက်နှင့် `SEC-02`/`RD-028` (email OTP/SMS/phone OTP ဖယ်ထားမှု) နှင့် ကိုက်ညီမှုကို owner ဆုံးဖြတ်ချက်ဖြင့် အတည်ပြုရန် လိုသည်။

- Argon2id (`time=3, memory=64MB, threads=4, keyLen=32`)။
- TOTP (RFC 6238၊ 30s၊ ±1 step)။ *(PROPOSED)*
- ၅ ကြိမ် မှားလျှင် ၁၅ မိနစ် lock။
- Session ကို HttpOnly + Secure + SameSite=Strict cookie၊ TTL ၈ နာရီ၊ idle ၃၀ မိနစ်၊ absolute ၁၂ နာရီ။
- CSRF — double submit token + Origin check။
- Recovery code ၁၀ ခု၊ hash ဖြင့် သိမ်း၊ တစ်ကြိမ်သာ ပြ။
- ပထမ owner ကို server ပေါ်တွင် `nexus-admin-bootstrap` ဖြင့် တည်ဆောက်။ Password ကို chat တွင် မပေးရ။

## 10.5 RBAC matrix

| လုပ်ဆောင်ချက် | owner | admin | ops | finance | support |
|---|---|---|---|---|---|
| Metrics ကြည့် | ✅ | ✅ | ✅ | ✅ | ✅ |
| User (masked) ကြည့် | ✅ | ✅ | ✅ | ✅ | ✅ |
| PII unmask | ✅ | ✅ | ⚠️ reason | ⚠️ reason | ⚠️ reason |
| Suspend/unsuspend | ✅ | ✅ | ✅ | ❌ | ❌ |
| Content remove/restore | ✅ | ✅ | ✅ | ❌ | ❌ |
| Report resolve | ✅ | ✅ | ✅ | ❌ | ❌ |
| Verification approve | ✅ | ✅ | ❌ | ✅ | ❌ |
| Points order fulfill | ✅ | ✅ | ❌ | ✅ | ❌ |
| Points adjust ≤10k | ✅ | ❌ | ❌ | ✅ | ❌ |
| Points adjust >10k | ✅ + approval | ❌ | ❌ | ❌ | ❌ |
| Refund ≤500k MMK | ✅ | ❌ | ❌ | ✅ | ❌ |
| Refund >500k MMK | ✅ + approval | ❌ | ❌ | ❌ | ❌ |
| Pricing/config | ✅ | ✅ | ❌ | ❌ | ❌ |
| Feature flag | ✅ | ✅ | ❌ | ❌ | ❌ |
| Broadcast | ✅ | ✅ | ❌ | ❌ | ❌ |
| Audit ကြည့် | ✅ | ✅ | ✅ | ✅ | ✅ |
| Audit export | ✅ | ✅ | ❌ | ✅ | ❌ |
| Staff manage | ✅ | ❌ | ❌ | ❌ | ❌ |
| System health | ✅ | ✅ | ✅ | ✅ | ✅ |
| Export/deletion trigger | ✅ | ✅ | ❌ | ❌ | ❌ |

⚠️ = reason မဖြစ်မနေ + audit။ PII ကို default mask၊ unmask ကိုပါ audit လုပ်။ **UI က ဖျောက်ခြင်းသည် security မဟုတ်** — API က ပြန်စစ်သည်။

## 10.6 Module ၁၃ ခု

| Module | အဓိက လုပ်ဆောင်ချက် |
|---|---|
| Overview | DAU/WAU/MAU၊ new users၊ posts၊ messages၊ open reports၊ P1 age၊ points sold/spent၊ revenue၊ error rate၊ deploy SHA |
| Users | Filter/list၊ detail drawer၊ devices/sessions၊ reports၊ moderation history၊ business link၊ ledger summary၊ suspend/export |
| Moderation | Priority queue၊ dismiss/remove/suspend/ban device/escalate/restore၊ minor-CSAM panel |
| Businesses | List/detail၊ approve/suspend၊ reach tier၊ posts၊ orders |
| Verification queue | Receipt ref၊ paid → review → approve/reject၊ fee ကို UI မှ မပြင် |
| Points orders | Fulfill၊ voucher၊ refund၊ ledger entry ID ပြ |
| Ledger | Read-only၊ balance vs computed၊ entry detail၊ reconciliation banner |
| Growth | Groups၊ events၊ referrals၊ cancel/remove/reject |
| Config | Pricing၊ dating၊ limits၊ townships၊ flags၊ maintenance banner |
| Broadcast | Audience ရွေး၊ schedule/send၊ 1/day၊ 100k cap |
| Staff | Create/role/MFA reset/disable၊ owner-only |
| Audit | Filter၊ before/after၊ export CSV (watermark + audit) |
| System health | `/readyz`၊ outbox၊ backup၊ deploy SHA၊ DB၊ disk၊ Redis၊ runbook link |

## 10.7 Money လုပ်ဆောင်ချက်

Ledger ကို default read-only။ ရေးခွင့်ရှိသည်မှာ —

- `points_order.fulfill`
- `verification.approve`
- `adjustment.create` (threshold အထက် dual control)
- `refund.create`

UI တွင် "edit balance" field လုံးဝမရှိ။ Reconciliation banner က စိမ်းမှသာ payout ဆုံးဖြတ်နိုင်။

## 10.8 Audit

Write တိုင်းတွင် `ops.audit_log` row တစ်ခု တူညီ transaction ၌ ရေးရမည်။ Field — actor၊ action၊ target၊ before/after၊ reason၊ request_id၊ ip_hash၊ created_at။ ထိခိုက်လွယ်သော ဖတ်ခြင်း (export၊ unmask၊ audit export) ကိုပါ `read.sensitive` ဖြင့် မှတ်တမ်းတင်ရမည်။ Audit row ကို trigger က ကာကွယ်သည်။ ၂၄ လကျော်မှ worker က R2 သို့ archive။

## 10.9 Deploy နှင့် DoD

Build — `npm ci && npm run codegen && npm run build`။ Publish — `releases/<sha>` သို့ rsync၊ `current` symlink၊ `nginx -t && reload`။

- [ ] Cloudflare Access + MFA၊ anonymous route မရှိ။
- [ ] Mutation တိုင်း server-side role စစ် + audit row တစ်ခု။
- [ ] ငွေကို ledger function မှသာ၊ editable balance မရှိ။
- [ ] High-risk action တွင် dual control သို့မဟုတ် second factor + delay။
- [ ] Payout မတိုင်မီ reconciliation စိမ်း။
- [ ] PII default mask၊ unmask audit။
- [ ] Table server-side paginate၊ export audit + watermark။
- [ ] Page တိုင်းတွင် environment badge။
- [ ] Playwright critical flow staging တွင် pass။
- [ ] Health page မှ runbook link။

---

# အပိုင်း ၁၁ — လုံခြုံရေး၊ ကိုယ်ရေးနှင့် Trust & Safety

## 11.1 Threat model (STRIDE) အနှစ်ချုပ်

| ခြိမ်းခြောက်မှု | ဥပမာ | ကာကွယ်မှု | ကျန်ရှိသည့် အန္တရာယ် |
|---|---|---|---|
| Spoofing | ခိုးထားသော Google token ပြန်သုံး | Signature/aud/exp၊ nonce၊ device binding၊ refresh rotation | Revoke မတိုင်မီ live session |
| Tampering | Client က `cost=1` ပို့ | Server က ဈေးတွက်၊ DB guard က reach စစ် | Code path မှန်လျှင် မရှိ |
| Repudiation | Staff က suspend မလုပ်ဟု ငြင်း | Immutable audit | မရှိ |
| Information disclosure | DB dump မှ တည်နေရာ | Township သာ၊ coordinate မရှိ၊ encrypted backup | သေးငယ်သော cohort တွင် re-identification |
| DoS | Auth brute force၊ feed scraping | Rate limit၊ WAF၊ complexity limit၊ cursor cap | Volumetric DDoS က Cloudflare အပေါ် မူတည် |
| Elevation | Free user က business mutation | Tier check၊ ownership trigger၊ RLS | မရှိ |
| Account takeover | Refresh token ခိုး | Rotation + reuse detection + device binding + push alert | Device malware |
| Insider abuse | Staff က chat ဖတ် | RLS၊ role limit၊ audited read၊ bulk export မရ | Owner ကိုယ်တိုင် insider ဖြစ်နိုင် |
| Supply chain | Malicious dependency | Lockfile၊ `govulncheck`၊ `npm audit`၊ Dependabot၊ pinned action | Upstream compromise |
| Scraping | ID ဖြင့် user စာရင်း ဆွဲ | Rate limit၊ trigram min length၊ bulk list မရ | IP အများသော attacker |
| CSAM | တရားမဝင် content တင် | Hash match၊ quarantine၊ P1၊ legal hold | Vendor coverage ကွက် |
| Minor on Dating | ၁၇ နှစ် enable | 18+ attestation၊ report category၊ မြန်ဆန်သော suspend | မှားယွင်း ကြေညာသူ |

## 11.2 ဒေတာ အမျိုးအစားခွဲခြင်း

| Class | ဒေတာ | သိမ်းဆည်းမှု | ဝင်ရောက်ခွင့် | သက်တမ်း |
|---|---|---|---|---|
| Secret | password hash၊ refresh hash၊ TOTP secret၊ device key hash၊ JWT private key | DB/secret store | auth service သာ | အကောင့်သက်တမ်း |
| Sensitive personal | custom ID၊ display name၊ bio၊ avatar၊ township၊ dating profile | app DB | user + reason ရှိသော staff | အကောင့်သက်တမ်း |
| Content | posts၊ comments၊ messages၊ media | DB + R2 | ပါဝင်သူ/public | ဖျက်/retention အထိ |
| Financial | orders၊ ledger၊ receipts | DB | finance/owner | ၅ နှစ် |
| Operational | IP hash၊ UA hash၊ request ID၊ log | DB/log | on-call | ၃၀–၉၀ ရက် |
| Analytics | pseudonymous event၊ count | DB/warehouse | owner | ၂၅ လ |

**မသိမ်းရ။** email/phone plaintext၊ contacts၊ address book၊ GPS၊ advertising ID၊ raw IP၊ log ထဲ message content၊ card data။

Email ကို `HMAC-SHA256(email, pepper)` အဖြစ်သာ (support/dedupe အတွက်)။ IP ကို hash ဖြင့် ၃၀ ရက်။

> **မှတ်ချက် — Identity corpus:** Email သည် identity မဟုတ်ပါ ("Hide My Email" relay သည် identity မဟုတ်)။ Email ကို notification တစ်ခုခုအတွက် လိုအပ်မှသာ သိမ်းသည်။ Email HMAC ကို support/dedupe အတွက် သိမ်းခြင်းသည် `PROPOSED` ဖြစ်ပြီး corpus နှင့် ချိန်ညှိရန် လိုသည်။ Retention/Financial သက်တမ်းများကို `RD-043` retention matrix v2 က ဦးစားပေး (`FIN-01` ၅ နှစ်၊ T0+30 purge၊ backup ≤T0+35၊ `LEG-06`၊ ၃ နှစ် tier မရှိ)။

## 11.3 Encryption နှင့် key

| အလွှာ | ကာကွယ်မှု |
|---|---|
| Public transit | TLS 1.2+ (1.3 ဦးစားပေး)၊ HSTS ၁ နှစ်၊ cleartext ပိတ် |
| Internal transit | Loopback + internal token၊ multi-host တွင် mTLS |
| DB at rest | Provider volume encryption၊ backup AES-256 |
| Object at rest | R2 server-side encryption၊ original private |
| Secret at rest | env file 600၊ TOTP ကို app-level seal |
| JWT key | Ed25519 private file 600၊ JWKS public၊ ၆ လတစ်ကြိမ် rotate |
| Pepper | `NEXUS_PEPPER`၊ rotate လျှင် နောက် login တွင် rehash |

Secret inventory (အမည်သာ) — `NEXUS_DB_DSN`၊ `NEXUS_REDIS_PASSWORD`၊ `NEXUS_JWT_PRIVATE_KEY`၊ `NEXUS_PEPPER`၊ `NEXUS_INTERNAL_TOKEN`၊ `NEXUS_S3_ACCESS_KEY/SECRET`၊ `NEXUS_FCM_SERVICE_ACCOUNT`၊ `NEXUS_SECRET_KEY`၊ `PGBACKREST_CIPHER_PASS`၊ `CLOUDFLARE_API_TOKEN`။

Rotation အစဉ်။ တန်ဖိုးအသစ်ကို secret manager တွင် ဖန်တီး → env file အသစ်ကို mode 600 ဖြင့် ရေး → atomic move → service restart → health စစ် → တန်ဖိုးအဟောင်း revoke။ Output တွင် secret မပုံနှိပ်ရ။

## 11.4 တည်နေရာ privacy

> **Canonical — `[O]-02` + `[O]-08` (2026-12-15, `RD-025`) + `RD-029`/`RD-031`–`RD-035`:** Personal profile သည် township-only။ Nearby Discovery သည် သီးခြား module ဖြစ်ပြီး geohash-7 (153 m) + jitter 200–500 m (period ၁ ပတ် — `RD-029`) + `ST_SnapToGrid`၊ client သို့ band/bearing သာ၊ raw GPS memory-only၊ personal profile နှင့် မရောရ။ Geohash Phase 1 တွင်သာ (`RD-031`)။ Background location explicit consent ဖြင့်သာ (`RD-032`)။ အောက်ပါ "GPS permission မရှိ" နှင့် query များသည် Nearby schema မရှိသေးမီ ရေးထားခြင်းဖြစ်ပြီး Nearby module ထည့်ပြီးနောက် တစ်ဖန်စစ်ရမည်။

1. `latitude`/`longitude`/`geography`/`geometry` column မရှိ။ *(Nearby geohash/SnapToGrid column များအတွက် exception — `[O]-08` အတိုင်း၊ owner အတည်ပြုထားသည်။ Raw GPS column တော့ မရှိရ။)*
2. GPS permission မရှိ၊ IP geolocation lookup မရှိ။ *(Nearby အတွက် explicit consent ဖြင့်သာ location permission — `RD-032`။ IP geolocation lookup မရှိဆိုသည်မှာ မပြောင်းလဲ။)*
3. Township က `ops.townships` မှ controlled value။
4. ပြသသည့် အကွာအဝေးသည် business ကြေညာသည့် reach၊ တိုင်းတာမှု မဟုတ်။ *(business/boost သည် v1 မှ ချန်လှပ် — `RD-027`)*
5. Analytics ကို cohort ≥20 မှသာ township အဆင့်၊ မဟုတ်လျှင် region အဆင့်။

စစ်ဆေးရန် query နှစ်ခု (ရလဒ် သုည ဖြစ်ရမည်)။ *(Nearby schema ထည့်ပြီးနောက် query ကို ပြန်စစ်ရမည်။)*

```sql
SELECT table_schema, table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema IN ('identity','social','dating','market','ledger','ops')
  AND (column_name ~* '(lat|lon|lng|geo|coord|location_point)'
       OR data_type IN ('geometry','geography'));

SELECT DISTINCT township FROM identity.users
WHERE township IS NOT NULL
  AND township NOT IN (SELECT name FROM ops.townships);
```

## 11.5 Media လုံခြုံရေး

Presigned PUT ၁၀ မိနစ်၊ type/size pin။ Complete တွင် HEAD ဖြင့် ပြန်စစ်၊ မကိုက်လျှင် object ဖျက်။ Worker က hash/classify/re-encode။ Derivative သာ ပြ၊ original private။ Quarantine ကို API/CDN မှ မရ။ Image bomb ကို dimension/memory cap။ SVG ပယ်။ Filename ကို key အဖြစ် မသုံး။

## 11.6 Trust & Safety

### Report taxonomy

`spam`၊ `harassment`၊ `hate`၊ `nudity`၊ `violence`၊ `scam`၊ `minor`၊ `self_harm`၊ `other`။

| Priority | အမျိုးအစား | SLA |
|---|---|---|
| P1 | `minor`၊ CSAM၊ ခြိမ်းခြောက်မှု၊ ထိခိုက်နိုင်သော self-harm | **auto quarantine ≤၃၀ မိနစ်၊ လူ first response ≤၄ နာရီ** (NFR-10၊ C-12) |
| P2 | harassment၊ hate၊ scam၊ non-consensual nudity | ၂၄ နာရီ |
| P3 | spam၊ other | ၇၂ နာရီ |

### Automated first pass

- CSAM vendor hash list (PhotoDNA-compatible သို့မဟုတ် Cloudflare CSAM Scanning)။
- Nudity/violence classifier — false negative နည်းအောင် tune၊ hit တိုင်း လူစစ်။
- Text classifier ကို triage signal သာ၊ auto-ban မဟုတ်။
- Hash match ဖြစ်လျှင် ချက်ချင်း quarantine + P1 + page + legal hold။

### CSAM escalation (ကြိုတင်လေ့ကျင့်ရမည်)

1. ထိန်းချုပ်ထားသော review tool အပြင် မည်သည့်နေရာတွင်မှ **download/forward/screenshot မလုပ်ရ**။
2. Object ကို quarantine၊ key/hash/upload time/account metadata ကို legal-hold record တွင် သိမ်း။
3. Owner/T&S lead ကို ချက်ချင်း P1 page။
4. မြန်မာနိုင်ငံ၏ သက်ဆိုင်ရာ ဥပဒေလမ်းကြောင်းအတိုင်း ဆောင်ရွက်။ မရှင်းလျှင် ပြင်ပသို့ မလွှဲမီ counsel နှင့် တိုင်ပင်။
5. အကောင့်နှင့် device ကို suspend၊ audit သိမ်း၊ legal hold မလွှတ်မချင်း evidence မဖျက်။
6. ဆုံးဖြတ်ချက်နှင့် timeline ကို `evidence/incident-<date>.md` တွင် content copy မပါဘဲ မှတ်တမ်း။

### Minor on Dating

- Dating profile ပေါ်တွင် `minor` report → ချက်ချင်း hide + P1။
- ယုံကြည်ရလျှင် suspend + device block + evidence preserve။
- ထပ်ခါဖြစ်လျှင် permanent ban + legal-hold review။
- Phase 2 တွင် liveness/age estimation vendor။ မရှိမချင်း self-declaration ကို တိတ်ဆိတ်စွာ မယုံဘဲ မြင်သာသော enforcement ဖြင့် ထိန်း။

### Moderator wellbeing

Blur default၊ click-to-reveal + reason။ Graphic queue ကို တစ်နေ့ ၂ နာရီအထိ။ Personal device မသုံး၊ Access + MFA ဖြင့်သာ။

## 11.7 အကောင့်ဖျက်ခြင်း၊ export၊ retention

> **Canonical — `RD-043` (2026-12-15) retention matrix v2 (APPROVED):** T0 + 30 ရက်တွင် ကိုယ်ရေးကိုယ်တာ ဒေတာ purge၊ backup မှ purge ≤ T0 + 35 ရက်၊ `FIN-01` ငွေရေးကြေးရေး ၅ နှစ် (pseudonymous)၊ `LEG-06` legal hold ဖြင့် suspend၊ ၃ နှစ် tier မရှိ (ဥပဒေရေးရာ စာဖြင့် ထင်မြင်ချက် မရမချင်း တည်ဆောက်မရ၊ `O-17`/`LEG-01`–`LEG-03` counsel `PENDING`)။ `08-SECURITY-PRIVACY.md` tracked မဟုတ်သောကြောင့် `FIN-01`/`LEG-06` ကို recorded အဖြစ် သယ်ဆောင်ထားပြီး source verification စောင့်ဆိုင်းနေသည်။

- In-app — Settings → Account → Delete။
- Web — `https://nexus.mm/delete-account` (store လိုအပ်ချက်)။
- ၃၀ ရက် grace၊ မပြီးမီ ပယ်ဖျက်နိုင်။
- ပြီးလျှင် anonymize၊ OAuth/device/session/dating/like/comment ဖျက်၊ post/message `[deleted]`။
- ငွေရေးကြေးရေး မှတ်တမ်း (ရှိလျှင်) ကို pseudonymous id ဖြင့် `FIN-01` အတိုင်း ၅ နှစ်။ *(v1 တွင် ledger/orders မပါ — `RD-027`)*
- Backup မှ purge ကို ≤ T0 + 35 ရက် (`RD-043`)။
- Legal hold (`LEG-06`) က completion/purge ကို ပိတ်၊ owner မြင်နိုင်။

Export တွင် profile၊ posts၊ comments၊ messages (ပါဝင်သူအဖြစ်)၊ media link၊ orders ပါ။ Time-limited signed URL၊ audit ရေး၊ ၇ ရက်တွင် ဖိုင် ဖျက်။

## 11.8 AppSec control

- Input တိုင်းကို API boundary တွင် limit (length၊ enum၊ UUID၊ timestamp)။
- Dynamic SQL မရ၊ `fmt.Sprintf` ဖြင့် query မတည်ဆောက်ရ။
- Flutter က text သာ ပြ၊ HTML မရ။ Dashboard က escape default၊ `dangerouslySetInnerHTML` ပိတ်။
- File type ကို worker တွင် content sniffing ဖြင့် ဆုံးဖြတ်။
- Security header — HSTS၊ `nosniff`၊ `DENY`၊ `no-referrer`၊ `Permissions-Policy: geolocation=(), camera=(), microphone=()`။ *(မှတ်ချက် — Nearby Discovery အတွက် explicit consent ဖြင့် location permission လိုအပ်နိုင်သည် — `[O]-08`/`RD-032`; app-level manifest permission ကို သက်ဆိုင်ရာ surface တွင်သာ ထည့်ရန် `PROPOSED`။)*
- SSRF — outbound ကို allowlist (Google၊ Apple၊ FCM၊ R2၊ moderation vendor) သာ။ User URL ကို server မဆွဲရ။
- JSON decode တွင် `DisallowUnknownFields`။ GraphQL depth/complexity limit။
- Dependency — `govulncheck`၊ `osv-scanner`၊ `npm audit --omit=dev`။ Action ကို SHA ဖြင့် pin။ Dependabot အပတ်စဉ်၊ security update ၇ ရက်။ Image ကို digest pin + SBOM + cosign။

## 11.9 ASVS နှင့် pentest

Target — OWASP ASVS 4.0 Level 2။ Gate S4 (G7 မတိုင်မီ) တွင် ပြင်ပမှ လွတ်လပ်သော pentest လုပ်ရမည်။ Critical/High အားလုံး ပြင်ပြီး retest letter ရမှ G7 ပိတ်နိုင်သည်။ Remediation SLA — critical ၇၂ နာရီ၊ high ၇ ရက်၊ medium ၃၀ ရက်၊ low နောက် release။

## 11.10 Incident response

| Severity | အဓိပ္ပာယ် | တုံ့ပြန်မှု |
|---|---|---|
| SEV1 | စနစ်တစ်ခုလုံး ရပ်၊ ဒေတာဆုံးရှုံးနိုင်၊ ငွေ မှားနိုင်၊ လုံခြုံရေး ဖောက်ဖျက် | ချက်ချင်း page၊ ၁၀ မိနစ်အတွင်း ack |
| SEV2 | အဓိက ကျဆင်းမှု | ၃၀ မိနစ်အတွင်း |
| SEV3 | အကန့်အသတ် | နောက်တစ်ရေး |
| SEV4 | အလှဆင် | Backlog |

အဆင့်များ။ ရပ်/ထိန်း → အကျိုးသက်ရောက်မှု သတ်မှတ် → သက်သာစေရန် ဆောင်ရွက် → အထောက်အထား သိမ်း → အသိပေး → postmortem (၅ ရက်အတွင်း) → regression test။ Timeline ကို UTC ဖြင့် ရေး၊ secret မထည့်။

## 11.11 Security acceptance checklist

- [ ] Secret scan clean၊ history တွင် secret မရှိ။
- [ ] AuthZ matrix test အားလုံး pass။
- [ ] Rate limit အားလုံး config + test။
- [ ] Location verification query ၂ ခု သုည။
- [ ] Media EXIF strip သက်သေ။
- [ ] Quarantine path စမ်းပြီး။
- [ ] Audit completeness test (mutation တိုင်း row တစ်ခု)။
- [ ] Deletion flow ၃၀ ရက် job စမ်းပြီး။
- [ ] Pentest critical/high သုည + retest letter။
- [ ] Incident playbook လေ့ကျင့်ပြီး။
- [ ] Privacy policy နှင့် store declaration ကိုက်။
---

# အပိုင်း ၁၂ — Infrastructure နှင့် CI/CD

## 12.1 Target architecture

```text
Cloudflare (DNS, WAF, TLS, R2)
   │
   ├── api.nexus.mm ──► Nginx (TLS terminate, HTTP/2)
   │                        ├── /graphql,/admin/graphql → BFF active slot
   │                        ├── /ws → BFF
   │                        └── /files/* → R2 (signed)
   ├── admin.nexus.mm ──► Cloudflare Access → /var/www/nexus-admin
   └── nexus.mm ────────► static (privacy, delete-account, support)
                              │
                    ┌─────────┴──────────┐
              Postgres 16 + PostGIS   Redis 7 (socket)
                    │
                pgBackRest → R2 (AES-256)
```

Single VPS တွင် စတင်။ Multi-host သို့ ကူးသည့်အခါ module boundary ကို မချိုးရ။

## 12.2 Host ဖွဲ့စည်းပုံ

```text
/opt/nexus/
├── releases/<sha>/{bin,migrations,web}
├── slots/bff-blue → releases/<sha>
├── slots/bff-green → releases/<sha>
├── current → releases/<sha>
├── state/active-bff-slot
├── shared/{logs,media-tmp}
└── tools/{migrate,seed,reconcile}
/etc/nexus/api.env           # 600 root:nexus
/etc/nexus/worker.env        # 600
/etc/nexus/backup.env        # 600
```

- Run user — `nexus` (system user၊ sudo မရ)။
- Log — journald + `/opt/nexus/shared/logs` (rotation ၁၄ ရက်)။
- Time — UTC သိမ်း၊ Asia/Yangon ဖြင့် ပြ။ NTP မဖြစ်မနေ။

## 12.3 Provisioning (Ubuntu 24.04)

```bash
# base
apt update && apt -y upgrade
apt -y install ufw fail2ban nginx postgresql-16 postgresql-16-postgis-3 \
  redis-server unzip curl ca-certificates jq
timedatectl set-timezone UTC
timedatectl set-ntp true

# swap 2G (RAM 4G အောက်)
fallocate -l 2G /swapfile && chmod 600 /swapfile && mkswap /swapfile && swapon /swapfile
echo '/swapfile none swap sw 0 0' >> /etc/fstab

# firewall — 22 ကို ကန့်သတ်၊ 80/443 သာ
ufw default deny incoming && ufw default allow outgoing
ufw allow from <admin-cidr> to any port 22 proto tcp
ufw allow 80,443/tcp
ufw --force enable

# fail2ban — sshd jail၊ maxretry 5၊ bantime 1h
```

စည်းမျဉ်းများ။ Postgres/Redis ကို public မဖွင့်ရ။ `pg_hba.conf` တွင် `local` နှင့် `127.0.0.1` သာ။ Redis ကို unix socket + `requirepass`။ SSH password auth ပိတ်၊ key သာ။ Root login ပိတ်။

## 12.4 Postgres tuning (4 vCPU / 8 GB ဥပမာ)

```conf
max_connections = 200
shared_buffers = 2GB
effective_cache_size = 6GB
work_mem = 16MB
maintenance_work_mem = 512MB
wal_compression = on
checkpoint_completion_target = 0.9
random_page_cost = 1.1
effective_io_concurrency = 200
log_min_duration_statement = 500ms
log_checkpoints = on
log_lock_waits = on
```

Pool — BFF တစ် instance လျှင် `max_conns=20`၊ worker `10`။ စုစုပေါင်း `max_connections` ၏ ၆၀% အောက်။

## 12.5 systemd units

```ini
# /etc/systemd/system/nexus-bff@.service
[Unit]
Description=Nexus BFF (%i)
After=network-online.target postgresql.service redis-server.service
Wants=network-online.target

[Service]
User=nexus
Group=nexus
EnvironmentFile=/etc/nexus/api.env
Environment=NEXUS_SLOT=%i
ExecStart=/opt/nexus/slots/bff-%i/bin/bff serve
Restart=always
RestartSec=2
LimitNOFILE=65535
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=/opt/nexus/shared/logs
TimeoutStopSec=30
KillSignal=SIGTERM

[Install]
WantedBy=multi-user.target
```

အလားတူ `nexus-worker.service`၊ `nexus-migrate.service` (oneshot)။ Port — blue `9080`၊ green `9081`၊ admin `8090` (loopback သာ)။

## 12.6 Nginx

```nginx
upstream nexus_bff {
    server 127.0.0.1:9080 max_fails=3 fail_timeout=10s;
    keepalive 64;
}

server {
    listen 443 ssl http2;
    server_name api.nexus.mm;

    ssl_protocols TLSv1.2 TLSv1.3;
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header X-Content-Type-Options nosniff always;
    add_header Referrer-Policy no-referrer always;

    client_max_body_size 1m;

    location /graphql {
        proxy_pass http://nexus_bff;
        proxy_http_version 1.1;
        proxy_set_header Connection "";
        proxy_set_header X-Request-Id $request_id;
        proxy_read_timeout 30s;
    }

    location /ws {
        proxy_pass http://nexus_bff;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_read_timeout 3600s;
    }

    location /readyz { proxy_pass http://nexus_bff; access_log off; }
}
```

Upstream swap ကို `sed` ဖြင့် မလုပ်ရ — template နှစ်ခု သို့မဟုတ် `include /opt/nexus/state/upstream.conf` ကို ပြောင်းပြီး `nginx -t && systemctl reload nginx`။

## 12.7 CI pipeline

`.github/workflows/ci.yml` — trigger `pull_request` နှင့် `push` (main)။

| Job | အလုပ် | Fail ဖြစ်လျှင် |
|---|---|---|
| `verify` | `gofmt -l`၊ `go vet`၊ `go build ./...`၊ `flutter analyze` | Block |
| `test` | `go test -race ./...`၊ `flutter test` | Block |
| `migrate-fresh` | DB အသစ် port 55432 တွင် 012→လက်ရှိ အထိ၊ invariant SQL | Block |
| `schema-compat` | `buf breaking`-ဆန်သော check + GraphQL schema diff | Block (label `schema-change` ရှိလျှင် သတိပေး) |
| `generated` | `scripts/check-generated.sh` — diff ရှိလျှင် fail | Block |
| `secret-scan` | gitleaks (full history) | Block |
| `db-invariants` | ၁၀ ချက် SQL suite | Block |
| `admin-build` | `npm ci && npm run build && vitest run` | Block |
| `golden` | `flutter test --tags=golden-my` | Block (CI only) |

စည်းမျဉ်းများ။ Job တိုင်း ≤၁၅ မိနစ်။ Cache — Go module၊ pub၊ npm။ Action ကို full SHA ဖြင့် pin။ `permissions:` ကို least privilege။ Fork PR တွင် secret မရ။ Concurrency group ဖြင့် ထပ် run ကို ပယ်။

## 12.8 Release နှင့် deploy

`.github/workflows/release.yml` — tag `v*` သို့မဟုတ် main merge။

1. Build `linux/amd64` binary၊ `-trimpath -ldflags "-s -w -X main.version=$SHA"`။
2. SHA-256 checksum + cosign sign။
3. Artifact ကို `releases/<sha>` အဖြစ် upload။
4. `deploy.yml` — manual approval (environment `production`)။

`mobile-release.yml` — tag `mobile-v*`။ Analyze → test → build AAB → verify signer → Play internal track (manual approval)။

### Blue/green deploy အစဉ်

```bash
# 1. migrations (expand-only)
/opt/nexus/tools/migrate up

# 2. backend binaries (social, dating) — rolling
systemctl restart nexus-social nexus-dating

# 3. inactive slot ကို ဖွင့်
NEXT=$([ "$(cat /opt/nexus/state/active-bff-slot)" = blue ] && echo green || echo blue)
systemctl start nexus-bff@$NEXT

# 4. readiness (၃၀ စက္ကန့်)
for i in $(seq 1 30); do
  curl -fsS "http://127.0.0.1:$([ $NEXT = blue ] && echo 9080 || echo 9081)/readyz" && break
  sleep 1
done

# 5. traffic swap
echo "server 127.0.0.1:$([ $NEXT = blue ] && echo 9080 || echo 9081) max_fails=3 fail_timeout=10s;" \
  > /opt/nexus/state/upstream.conf
nginx -t && systemctl reload nginx

# 6. old slot ရပ်
systemctl stop nexus-bff@$([ $NEXT = blue ] && echo green || echo blue)
echo $NEXT > /opt/nexus/state/active-bff-slot

# 7. worker
systemctl restart nexus-worker

# 8. public smoke
curl -fsS https://api.nexus.mm/graphql -H 'content-type: application/json' \
  -d '{"query":"{ appConfig { pointsPerTenthKm } }"}'
```

အခြေအနေများ။ `pointsPerTenthKm` သည် `1` ဖြစ်ရမည်။ `/readyz` fail ဖြစ်လျှင် traffic မလွှဲဘဲ slot ရပ်၊ အခြေအနေ မှတ်တမ်း။

### Rollback

- Code — ယခင် SHA ကို `current` ပြောင်း၊ slot ဖွင့်၊ upstream swap။ ၂ မိနစ်အတွင်း။
- Migration — **expand-only** ဖြစ်သောကြောင့် ယခင် binary က အသစ်သော column ကို မသိဘဲ အလုပ်လုပ်နိုင်ရမည်။
- Contract migration (column drop/rename) လုပ်ပြီးလျှင် rollback မရ — DB restore သာ။ ထို့ကြောင့် contract ကို နောက် release ၂ ခုအတွင်း ခွဲရမည်။

## 12.9 Backup

> **Canonical — `[O]-10` (2026-12-15, `RD-025`):** RPO ≤5 မိနစ်၊ RTO ≤60 မိနစ် — **targets သာ**၊ measurement မဟုတ်ပါ။ PASS လိုလျှင် artifact လိုသည် (`PERF-15`၊ `PERF-02`)။ Guide ၏ C-10/C-11 `[RATIFIED]` (2026-12-16) နှင့် C-11 ≤120 မိနစ်သည် register တွင် မရှိ — `PROPOSED` သာ။

| အရာ | အစီအစဉ် |
|---|---|
| Full | နေ့စဉ် 02:00 Asia/Yangon |
| Differential | ၆ နာရီတစ်ကြိမ် |
| WAL | **၅ မိနစ်တစ်ကြိမ် → RPO ≤5 မိနစ်** (`[O]-10` target၊ 2026-12-15) |
| Retention | full 14၊ diff 8၊ WAL 6 ရက် |
| Encryption | AES-256 (`PGBACKREST_CIPHER_PASS`) |
| Target | R2 bucket အခြား region |
| Verify | **လစဉ်** restore drill (Part 03 §15.1၊ Part 10 RB-10) → **RTO ≤60 မိနစ်** (`[O]-10` target၊ 2026-12-15; artifact လိုသည် — `PERF-15`) |

Restore drill တွင် စစ်ရမည့် query ၄ ခု။ *(Ledger သည် v1 မှ ချန်လှပ် — `RD-027`; ledger query များသည် အနာဂတ်အတွက် `PROPOSED`)*

```sql
SELECT count(*) FROM identity.users;
SELECT count(*) FROM ledger.entries;
SELECT sum(amount) FROM ledger.entries WHERE account = 'platform:issuance';
SELECT max(created_at) FROM ops.outbox;
```

ရလဒ်ကို `evidence/restore-<date>.md` တွင် မှတ်တမ်း။ Backup မစစ်ရသေးလျှင် G7 မပိတ်ရ။

## 12.10 Monitoring နှင့် capacity

Metrics — `/metrics` (loopback၊ token) မှ Prometheus scrape သို့မဟုတ် hosted agent။ မဖြစ်မနေ ရှိရမည့် series — request rate/error/duration၊ DB connections၊ replication lag၊ outbox lag၊ queue depth၊ push failure၊ media error၊ ledger reconcile status၊ disk/inode/memory၊ NTP offset။

Log — structured JSON (request_id၊ user_hash၊ route၊ status၊ duration_ms)။ **Log ထဲ message content၊ token၊ PII မပါရ။**

Capacity trigger များ။

| Metric | လုပ်ဆောင်ချက် |
|---|---|
| CPU p95 >70% (၇ ရက်) | Vertical scale |
| DB connections >70% | Pool/instance တိုး |
| Disk >75% | Archive/scale |
| Feed p95 >250ms | Index/query review |
| DAU >20k | Read replica |
| Outbox lag >60s (၅ မိနစ်) | Worker scale |

## 12.11 Environment matrix

| Env | ရည်ရွယ်ချက် | ဒေတာ | Access |
|---|---|---|---|
| local | တစ်ဦးချင်း | seed | developer |
| test | CI | synthetic | CI |
| staging | RC၊ store review | synthetic | team + Cloudflare Access |
| production | လက်ရှိ | အမှန် | on-call သာ |

Staging တွင် production data မသုံးရ။ Production တွင် debug endpoint မဖွင့်ရ။ Environment တိုင်းတွင် ကိုယ်ပိုင် DB၊ Redis၊ bucket၊ FCM project။

## 12.12 Infra DoD

- [ ] Host provisioning script ကို repo တွင် version control။
- [ ] Secret အားလုံး env file 600၊ repo တွင် မရှိ။
- [ ] `ufw` active၊ public port ၃ ခုသာ (22/80/443)။
- [ ] Postgres/Redis public မရ။
- [ ] Blue/green deploy ကို staging တွင် အနည်းဆုံး ၂ ကြိမ် စမ်းပြီး။
- [ ] Rollback ကို စမ်းပြီး၊ အချိန် မှတ်တမ်း။
- [ ] Backup restore drill ပြီး၊ ၄ query ကိုက်။
- [ ] TLS grade A၊ HSTS၊ `http2`။
- [ ] `/readyz` က DB + Redis + migration version စစ်။
- [ ] Alert → runbook link ကိုက်။
- [ ] Disk/backup/monitoring alert ကို စမ်းပြီး။
---

# အပိုင်း ၁၃ — Ledger နှင့် ငွေကြေး

> **`RD-027` (2026-12-15) — v1 မှ ချန်လှပ်။** Ledger၊ points၊ vouchers၊ boosts၊ business posts၊ marketplace များသည် v1 တွင် မပါဝင်ပါ။ ဤအပိုင်းတစ်ခုလုံးသည် အနာဂတ်အတွက် `PROPOSED` design သာ ဖြစ်သည်။ Store payments သည် `[O]-07`/`RD-021` အရ **OPEN** (G8/store submission ပိတ်; ဝယ်ယူမှု UI မရ)။

## 13.1 အရေးကြီးဆုံး စည်းမျဉ်းတစ်ချက်

**Points သည် balance column မဟုတ်။** Balance ကို immutable entry များ၏ ပေါင်းလဒ်ဖြင့်သာ ဆုံးဖြတ်သည်။ `users.points` ကဲ့သို့ mutable column ကို source of truth အဖြစ် မသုံးရ။

```sql
CREATE TABLE ledger.entries (
  id             uuid PRIMARY KEY,
  account        text NOT NULL,
  amount         bigint NOT NULL CHECK (amount <> 0),
  kind           text NOT NULL,
  ref_type       text NOT NULL,
  ref_id         uuid,
  idempotency_key text NOT NULL,
  created_at     timestamptz NOT NULL DEFAULT now(),
  UNIQUE (account, idempotency_key)
);
```

စည်းမျဉ်းများ။

1. Entry ကို update/delete မလုပ်ရ — trigger က ပိတ်။ ပြင်လိုလျှင် ဆန့်ကျင်ဘက် entry အသစ် ထည့်။
2. Entry တိုင်းတွင် `idempotency_key` ရှိရမည်။ တူညီ key ကို ထပ်ရေးလျှင် `ON CONFLICT DO NOTHING` ဖြင့် ငြိမ်စွာ ကျော်။
3. Debit/credit နှစ်ဖက်ကို တူညီ transaction တွင် ရေး။ တစ်ဖက်တည်း entry မရှိရ။
4. ငွေလုပ်ဆောင်ချက်တိုင်း `ops.audit_log` row တစ်ခု တွဲ။
5. Balance ကို cache လုပ်လျှင် `ledger.balances` materialized view ကို entry နှင့် တူညီ transaction တွင် refresh။ မကိုက်လျှင် entry က အနိုင်။

## 13.2 စာအုပ်နှစ်အုပ်

| စာအုပ် | ယူနစ် | ဘာကို မှတ်သလဲ |
|---|---|---|
| Points book | PTS (integer) | အတွင်း၌ သုံးသော credit |
| Cash book | MMK (integer) | အပြင်မှ ဝင်လာသော/ထွက်သွားသော ငွေ |

Points သည် cash မဟုတ်၊ refund မရ။ Cash သည် points ဝယ်ရာတွင် သုံးသည်။ ဤနှစ်ခုကို ရောစပ်လျှင် reconciliation မရ။

Currency column မထည့်ရ — စာအုပ်တစ်ခုလျှင် ယူနစ်တစ်ခုသာ။ ထို့ကြောင့် `ledger.entries` တွင် currency မရှိ။

## 13.3 Chart of accounts

| Account | အမျိုးအစား | အသုံး |
|---|---|---|
| `business:<id>:wallet` | liability | business ပိုင်ဆိုင်သော points |
| `platform:issuance` | equity | ထုတ်ပေးပြီးသော points စုစုပေါင်း |
| `platform:revenue:boost` | revenue | boost သုံးစွဲမှု |
| `platform:revenue:reach` | revenue | reach သုံးစွဲမှု |
| `platform:revenue:verification` | revenue | verification အခကြေးငွေ |
| `platform:refund` | contra-revenue | ပြန်အမ်းငွေ |
| `platform:breakage` | revenue | သက်တမ်းကုန် points |
| `platform:adjust` | equity | လက်ဖြင့် ပြင်ဆင်မှု |

Invariant — `sum(all wallets) + breakage = issuance`။ ဤတန်ဖိုး မကိုက်လျှင် SEV1။

## 13.4 ဈေးနှုန်း

### Points bundle

| Bundle | Points | ဈေး (MMK) | တစ် point |
|---|---|---|---|
| `pts_100` | 100 | 5,000 | 50 |
| `pts_300` | 300 | 13,500 | 45 |
| `pts_1000` | 1,000 | 40,000 | 40 |

### Reach (tenths of km)

| Tier | အကွာအဝေး | Points |
|---|---|---|
| 1 | 0.4 km | 4 |
| 2 | 0.8 km | 8 |
| 3 | 1.5 km | 15 |

Reach တစ်မျိုးတည်း၊ ဈေးတူ။ Business အဆင့်က အကွာအဝေးကို မပြောင်း၊ ကြိမ်ရေကို ကန့်သတ်သည်။

### Boost

၅၀ PTS၊ **၂၄ နာရီ**။ *(Guide-local 2026-12-16 owner ဆုံးဖြတ်ချက်အဆိုသည် canonical register တွင် မရှိ — `PROPOSED` သာ; boost သည် v1 မှ ချန်လှပ် — `RD-027`။)*

### Verification

၁၀,၀၀၀ MMK၊ တစ်ကြိမ်တည်း (နှစ်စဉ် မဟုတ်)။ *(`PROPOSED` — v1 out of scope `RD-027`)* ငွေကို app အပြင်တွင် လွှဲပြီး receipt ref ကို app မှ တင်။ Finance က စစ်ပြီး approve။

## 13.5 Voucher နှင့် agent settlement (launch)

PSP integration မတိုင်မီ လက်ရှိ launch လမ်းကြောင်း။

1. Finance က `ops.vouchers` batch ဖန်တီး (ကုဒ်၊ bundle၊ သက်တမ်း၊ ကန့်သတ်ချက်)။
2. Agent/ဆိုင်က ငွေသား လက်ခံပြီး ကုဒ် ပေး။
3. User က app တွင် ကုဒ် ထည့်။ Server က atomic ဖြင့် redeem + points ထုတ်။
4. ကုဒ်တိုင်းတွင် `redeemed_by`၊ `redeemed_at`၊ `order_id`။ ထပ်ရ Redeem မရ။
5. Agent ကုဒ် ရောင်းရငွေကို သတ်မှတ်ရက် နောက်ဆုံးတွင် လွှဲ။ Finance က settlement မှတ်တမ်း တင်ပြီး batch ကို ပိတ်။
6. မလွှဲသေးသော batch ရှိလျှင် အသစ် မထုတ်ရ။

စည်းမျဉ်းများ။ ကုဒ်ကို hash ဖြင့် သိမ်း၊ plaintext မသိမ်းရ။ ၁၆ လုံး၊ ambiguity မရှိသော alphabet။ Brute force ကို per-user/per-IP limit။ သက်တမ်းကုန်လျှင် redeem မရ။

## 13.6 PSP adapter (post-launch)

Interface ကို adapter အဖြစ် ကြိုတင်ရေးထားရမည်။

```go
type PSP interface {
    CreateIntent(ctx context.Context, order Order) (Intent, error)
    VerifyWebhook(r *http.Request) (Event, error)
    Refund(ctx context.Context, orderID string, amount int64) (Refund, error)
}
```

စည်းမျဉ်းများ။ Webhook ကို signature + timestamp tolerance ဖြင့် စစ်။ Event ကို idempotent ဖြစ်အောင် event id ဖြင့် dedupe။ Amount/currency ကို server က ပြန်စစ်။ Client က "paid" ဟု ပြောလျှင် မယုံရ။ Provider ရဲ့ authoritative status သာ။

## 13.7 Refund၊ adjustment၊ expiry

| ကိစ္စ | အပြုအမူ |
|---|---|
| Points မသုံးရသေးသော order ကို refund | Cash book တွင် contra entry + wallet မှ points ပြန်ဖျက် |
| သုံးပြီးသော points ရှိသော order | Finance ဆုံးဖြတ်၊ partial သာ၊ ရှင်းလင်းချက် မှတ်တမ်း |
| အမှားကြောင့် adjustment | `platform:adjust` နှင့် wallet ဆန့်ကျင်ဘက်၊ ≤10k က finance၊ >10k က owner + second approver |
| သက်တမ်းကုန် | **ချေးသွင်းရက်မှ ၁၂ လ** *(guide C-07 အဆို — canonical register တွင် မရှိ; `PROPOSED` သာ; points v1 out of scope `RD-027`)* ပြည့်လျှင် `platform:breakage` သို့ balanced posting ဖြင့် ရွှေ့၊ ၃၀ ရက်နှင့် ၇ ရက် အလိုတွင် အသိပေး |
| Double charge | ချက်ချင်း refund + incident note + test case အသစ် |

Adjustment တိုင်းတွင် reason code နှင့် လူနှစ်ဦး (တန်ဖိုး အလိုက်)။

## 13.8 Reconciliation

### နေ့စဉ်

```sql
-- 1. wallet နှင့် entry ပေါင်းလဒ် ကိုက်စစ်
SELECT a.account, a.balance, COALESCE(SUM(e.amount),0) AS computed
FROM ledger.balances a
LEFT JOIN ledger.entries e ON e.account = a.account
GROUP BY a.account, a.balance
HAVING a.balance <> COALESCE(SUM(e.amount),0);

-- 2. issuance invariant
SELECT
  (SELECT COALESCE(SUM(amount),0) FROM ledger.entries WHERE account LIKE 'business:%:wallet')
  + (SELECT COALESCE(SUM(amount),0) FROM ledger.entries WHERE account = 'platform:breakage')
  - (SELECT COALESCE(SUM(amount),0) FROM ledger.entries WHERE account = 'platform:issuance');
```

နှစ်ခုလုံး သုည ဖြစ်ရမည်။ မဟုတ်လျှင် payout ကို ချက်ချင်း ရပ်၊ RB-11 ဖွင့်။

### လစဉ်

- Voucher batch နှင့် cash လွှဲမှု ကိုက်စစ်။
- Revenue recognition — ရောင်းပြီး မသုံးသေးသော points ကို liability၊ သုံးပြီးသာကို revenue။
- Breakage ကို သက်တမ်းကုန်မှသာ အသိအမှတ်ပြု။
- Verification fee ကို ဝန်ဆောင်မှု ပြီးမှ revenue။
- Month-end close — လပိတ်ရက် ၅ ရက်အတွင်း၊ snapshot သိမ်း၊ finance လက်မှတ်၊ `evidence/finance-<yyyy-mm>.md`။

## 13.9 ငွေ လုံခြုံရေး

- Client က ဈေး/points ပို့လျှင် ပယ်။ Server က `ops.pricing` မှ တွက်။
- DB guard — business post တွင် reach ≤ tier cap၊ `cost_points` က server တွက်တန်ဖိုးနှင့် ကိုက်။
- Points သုံးသည့် mutation တိုင်းတွင် `SELECT ... FOR UPDATE` ဖြင့် wallet lock သို့မဟုတ် serializable transaction။
- Concurrent double-spend ကို integration test ဖြင့် စမ်းရမည် (`TestBoostDoubleSpend`)။
- Ledger ရေးခွင့်ရှိသော DB role ကို app role နှင့် ခွဲ၊ function မှတစ်ဆင့်သာ။

## 13.10 Money metrics

| Metric | ဖွင့်ဆိုချက် |
|---|---|
| Points sold | ကာလအတွင်း ထုတ်ပေးပြီး cash ရသော points |
| Points spent | ကာလအတွင်း သုံးသော points |
| Outstanding liability | မသုံးသေးသော points ၏ တန်ဖိုး |
| ARPPU | ပေးချေသူ တစ်ဦးလျှင် ပျမ်းမျှဝင်ငွေ |
| Verify conversion | verification တောင်းသူ / business စုစုပေါင်း |
| Refund rate | refund / order |
| Breakage rate | သက်တမ်းကုန် / issuance |

---

# အပိုင်း ၁၄ — Analytics နှင့် Growth measurement

## 14.1 မူ

1. First-party၊ server-authoritative။ Client က event ပို့လျှင် server က စစ်ပြီး မှသာ လက်ခံ။
2. Event အမည်ကို `object_action` (ဥပမာ `post_created`၊ `chat_message_sent`)။
3. Allowlist မရှိသော event ကို ပယ်။
4. PII မပါ။
5. Township အဆင့် ကိန်းဂဏန်းကို k≥20 မှသာ ပြ။
6. Analytics ပျက်လျှင် product မပျက်ရ — သီးခြား table၊ async write။

## 14.2 Schema

```sql
CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE analytics.events (
  id          bigserial,
  occurred_at timestamptz NOT NULL,
  name        text NOT NULL,
  actor_hash  text NOT NULL,
  props       jsonb NOT NULL DEFAULT '{}'::jsonb,
  PRIMARY KEY (id, occurred_at)
) PARTITION BY RANGE (occurred_at);
```

- နေ့စဉ် partition၊ ၉၀ ရက် hot။
- ၉၀ ရက်ကျော်ကို Parquet အဖြစ် R2 သို့ export၊ ၂၄ လ သိမ်း။
- `analytics.daily_metrics` — KPI rollup၊ ၃၆ လ။
- `analytics.experiment_assignments` — `user_hash`၊ `experiment`၊ `variant`၊ `assigned_at`။

### PII guard

`analytics.events` တွင် trigger တစ်ခုက `props` ၏ key များကို စစ်ပြီး အောက်ပါပုံစံပါလျှင် exception ပစ်။

`email`၊ `phone`၊ `msisdn`၊ `lat`၊ `lng`၊ `latitude`၊ `longitude`၊ `gps`၊ `address`၊ `post_text`၊ `message`၊ `media_url`၊ `url`၊ `ip`၊ `user_agent`၊ `name`၊ `custom_id`

ကိုယ်ပိုင် test ဖြင့် trigger ကို စမ်းရမည်။

## 14.3 Event catalog

| အုပ်စု | ဥပမာ |
|---|---|
| Auth | `signup_completed`၊ `login_succeeded`၊ `device_migrated` |
| Onboarding | `onboarding_completed`၊ `township_selected` |
| Content | `post_created`၊ `post_liked`၊ `post_commented`၊ `post_shared` |
| Feed | `feed_opened`၊ `feed_page_loaded` |
| Chat | `chat_thread_opened`၊ `chat_message_sent` |
| Business | `business_created`၊ `business_verified`၊ `business_post_created` |
| Money | `points_order_created`၊ `points_order_fulfilled`၊ `boost_purchased` |
| Growth | `group_joined`၊ `event_joined`၊ `referral_used` |
| Dating | `dating_enabled`၊ `dating_like_sent`၊ `dating_match_created` |
| Safety | `report_submitted`၊ `content_removed` |
| Ops | `app_config_fetched`၊ `push_received` |

Event တိုင်းတွင် `occurred_at`၊ `actor_hash`၊ `app_version`၊ `platform`၊ `township_code` (ရှိလျှင်)။

## 14.4 KPI tree

```text
Activation
 ├─ signup_completed / install
 ├─ onboarding_completed / signup
 └─ first_post_24h
Engagement
 ├─ DAU / MAU (stickiness)
 ├─ posts per DAU
 └─ chat threads per DAU
Retention
 ├─ D1, D7, D30
 └─ resurrected users
Monetization
 ├─ business conversion
 ├─ points sold / spent
 └─ ARPPU
Safety
 ├─ report rate per 1k posts
 ├─ P1 first-response time
 └─ removed content ratio
Quality
 ├─ crash-free sessions
 ├─ API error rate
 └─ feed p95
```

KPI တိုင်းတွင် canonical SQL တစ်ခု `analytics/queries/` အောက်တွင် ရှိရမည်။ Dashboard ကို ထို SQL မှသာ တည်ဆောက်ရ။

## 14.5 Experiment

- Variant ကို `user_hash` ဖြင့် deterministic hash (salt + experiment name)။
- Assignment ကို ပထမ exposure တွင် မှတ်၊ နောက် မပြောင်း။
- Experiment တစ်ခုလျှင် primary metric တစ်ခုသာ။
- Sample size မပြည့်မချင်း ရလဒ် မကြေညာရ။
- ငွေ/လုံခြုံရေး သက်ရောက်သော surface တွင် experiment မလုပ်ရ။

## 14.6 မတိုင်းရသောအရာ

- တစ်ဦးချင်း အကွာအဝေး၊ GPS၊ တိကျသော တည်နေရာ။
- Chat/message content (အရှည် သို့မဟုတ် keyword ပါ)။
- Email/phone။
- Dating profile အကြောင်းအရာ။
- k<20 cohort ၏ township အဆင့် ကိန်းဂဏန်း။
- Staff က ကြည့်ခဲ့သော PII (audit သာ၊ analytics မဟုတ်)။

## 14.7 Analytics DoD

- [ ] Event allowlist ကို code တွင် သတ်မှတ်ပြီး၊ ပြင်ပ event ပယ်။
- [ ] PII trigger စမ်းပြီး (positive/negative)။
- [ ] Partition creation job + retention job ရှိ။
- [ ] `daily_metrics` ကို နေ့စဉ် backfill နိုင်သည်။
- [ ] KPI တိုင်းတွင် canonical SQL။
- [ ] k≥20 suppression စမ်းပြီး။
- [ ] Dashboard က analytics မှသာ၊ ledger မှ ငွေကိန်းဂဏန်း။
- [ ] Analytics down ဖြစ်လျှင် product ဆက်လည်ပတ်သည်။
---

# အပိုင်း ၁၅ — QA နှင့် Release Gates

## 15.1 Test pyramid

| အလွှာ | ဘာကို ဖုံး | အရေအတွက် | အချိန် |
|---|---|---|---|
| Unit (Go) | pricing၊ ledger၊ guard၊ auth logic | ရာ | <၂ မိနစ် |
| Integration (Go + Postgres) | transaction၊ RLS၊ invariant၊ idempotency | ဒါဇင် | <၁၀ မိနစ် |
| Contract | GraphQL schema၊ mobile op၊ admin op | ဒါဇင် | <၃ မိနစ် |
| Widget (Flutter) | tier gating၊ composer၊ error state | ဒါဇင် | <၅ မိနစ် |
| E2E (Flutter integration) | journey ၈ ခု | ၈ | <၂၀ မိနစ် |
| E2E (Playwright) | admin critical flow | ၅ | <၅ မိနစ် |
| Load | 2× peak | ၃ scenario | သီးခြား |

Golden ကို CI တွင်သာ။ Load ကို G7 တွင်သာ။

## 15.2 ပတ်ဝန်းကျင် ၄ ခု

| Env | DB | ဒေတာ | ဘယ်သူ သုံး |
|---|---|---|---|
| local | `nexus_local` (port 5434) | seed `local` | developer |
| test | `nexus_test` (fresh၊ port 55432) | seed `test` (synthetic) | CI |
| staging | `nexus_staging` | seed `staging` (synthetic) | team၊ store reviewer |
| production | `nexus` | အမှန် | on-call |

**Fresh-DB rule** — test job တိုင်းတွင် DB အသစ် ဖန်တီး၊ migration 012 → လက်ရှိ အထိ run၊ invariant SQL run။ ဒေတာ အဟောင်းဖြင့် စမ်းခြင်းသည် evidence မဟုတ်။

**Synthetic only** — staging တွင် production data မရ။ Screenshot၊ store review credential အားလုံး synthetic အကောင့်။

## 15.3 Integration suite မဖြစ်မနေ ၁၀ ခု

> **Canonical — `05` §9၊ `REL-14`:** Identity test များ `T-1`…`T-20` သည် authoritative ဖြစ်သည်။ `T-21`…`T-35` သည် `[GAP]` ဖြစ်ပြီး တီထွင်မရ။ အောက်ပါ suite နာမည်များနှင့် E2E journey များသည် `PROPOSED` technical proposal သာ ဖြစ်ပြီး canonical test ID များကို အစားထိုးခြင်း မဟုတ်ပါ။ Suite 5–7 (business/boost/points) သည် v1 out of scope (`RD-027`)။

| # | Suite | စစ်သည့်အရာ |
|---|---|---|
| 1 | `TestSignupOnboarding` | device key → guest → onboarding → township |
| 2 | `TestAccountLinkConflict` | 409 လမ်းကြောင်း ၃ မျိုး |
| 3 | `TestDeviceMigration` | limit၊ audit |
| 4 | `TestFeedExcludesBusiness` | For You တွင် `BIZ` မပါ |
| 5 | `TestBusinessPostReach` | reach cap၊ cost ကို server တွက် |
| 6 | `TestBoostDoubleSpend` | concurrency ၂ ခု၊ တစ်ခုသာ အောင် |
| 7 | `TestPointsOrderIdempotent` | တူညီ key နှစ်ကြိမ် → entry တစ်ခု |
| 8 | `TestChatIdempotentSend` | `clientMsgId` ထပ် → message တစ်ခု |
| 9 | `TestModerationPriority` | `minor` → P1၊ SLA |
| 10 | `TestDeletionGrace` | ၃၀ ရက်၊ cancel၊ anonymize |

## 15.4 DB invariant tests

Fresh DB ပေါ်တွင် run ရမည့် SQL suite။ တစ်ခုမှ ရလဒ် မထုတ်ရ။

1. Ledger balance vs entry sum ကိုက်။
2. Issuance invariant သုည။
3. Business post တိုင်းတွင် `reach_tier` ရှိ၊ `cost_points` က pricing နှင့် ကိုက်။
4. `posts.kind='BIZ'` တွင် `business_id` မဖြစ်မနေ။
5. Chat thread တွင် ပါဝင်သူ ၂ ဦး။
6. Report တွင် `priority` နှင့် `sla_due_at` ကိုက်။
7. Audit row မရှိသော money mutation မရှိ။
8. `identity.users` တွင် email/phone plaintext column မရှိ။
9. Geometry column မရှိ။
10. `township` အားလုံး `ops.townships` တွင် ရှိ။

## 15.5 Contract test

- GraphQL schema ကို `schema.graphql` အဖြစ် commit။
- Mobile နှင့် admin က codegen ကို CI တွင် run၊ diff ရှိလျှင် fail။
- Breaking change (field ဖျက်၊ type ပြင်၊ non-null တိုး) ကို CI က ဖမ်း။
- Breaking change လိုလျှင် deprecation → နောက် release ၂ ခု → ဖျက်။

## 15.6 Flutter E2E journey ၈ ခု

> **မှတ်ချက်:** အောက်ပါ journey များသည် `PROPOSED` technical proposal သာ။ Journey 6 (business/points/buy sheet) သည် v1 out of scope (`RD-027`) ဖြစ်ပြီး store payments သည် `[O]-07`/`RD-021` အရ `OPEN` — ဝယ်ယူမှု UI မရ။

1. Install → guest → onboarding → feed မြင်။
2. Post တင် (စာသား) → feed တွင် မြင်။
3. ဓာတ်ပုံ ၄ ပုံ တင် → upload → post။
4. Like/comment → count တိုး။
5. Chat ဖွင့် → ပို့ → offline → ပြန် online → ပို့ပြီး။
6. *(v1 out of scope — `RD-027`)* Business enable → post → points လျော့ → insufficient → buy sheet။
7. Dating enable → 18+ → like → match။
8. Report → staff က dashboard တွင် မြင် → remove → user မြင်။

Journey တိုင်းတွင် screenshot အထောက်အထား။

## 15.7 Accessibility နှင့် l10n matrix

| စစ်ဆေးချက် | နည်းလမ်း |
|---|---|
| Text scale 1.0/1.3/2.0 | Flutter widget test + manual |
| Screen reader | TalkBack/VoiceOver လမ်းညွှန် |
| Contrast | theme token check (≥4.5:1) |
| Tap target | 48dp audit |
| Khmer/Myanmar line height | golden |
| String key parity | CI script |
| RTL | မလို (Phase 1) |

## 15.8 Load test

G7 တွင် 2× peak (peak = beta တွင် တွေ့ခဲ့သော concurrency × 2၊ အနည်းဆုံး 200 concurrent)။

| Scenario | ကိုင်တွယ်ရမည့် |
|---|---|
| Feed read 70% | p95 <400ms၊ error <0.5% |
| Post create 20% | p95 <600ms |
| Chat 10% | p95 <3s |
| Sustained ၃၀ မိနစ် | memory leak မရှိ |

ရလဒ်ကို `evidence/load-<date>.md`။

## 15.9 Defect policy

| Sev | အဓိပ္ပာယ် | Gate တွင် |
|---|---|---|
| S1 | ဒေတာဆုံးရှုံး၊ ငွေမှား၊ လုံခြုံရေး၊ launch ပိတ် | သုည ဖြစ်ရမည် |
| S2 | အဓိက feature မရ | သုည ဖြစ်ရမည် |
| S3 | အလုပ်ရနိုင်၊ ဒုက္ခပေး | documented + workaround |
| S4 | အလှဆင် | backlog |

S1/S2 ကို gate မှာ "နောက်မှ ပြင်" လို့ မရ။ Defer လိုလျှင် owner က စာဖြင့် လက်မှတ်ထိုးရမည်။

## 15.10 Gate ဇယား G0–G8

> **Canonical — `RD-037` (2026-12-15):** Gate နာမည် ၆ ခုကို အတည်ပြုထားသည် — **Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout**။ `G0`–`G8` သည် guide-local legacy working label များသာ ဖြစ်သည်။ ကိန်းဂဏန်း target များသည် `[O]-10` (2026-12-15) — target သာ၊ measurement မဟုတ် (`PERF-15`)။ Business/points/ledger (G4) သည် v1 out of scope (`RD-027`)။ Store submission/G8 သည် store payments `[O]-07`/`RD-021` `OPEN` နှင့် `O-11` `applicationId` `PENDING` (`APK-02`) ကြောင့် ပိတ်ထားသည်။

| Gate | နာမည် | Entry | Exit (အားလုံး မဖြစ်မနေ) | Approver |
|---|---|---|---|---|
| G0 | Foundations | repo + env | build/test/CI green၊ rules files၊ DB roles၊ evidence dir | Eng lead |
| G1 | Identity | G0 | guest auth၊ onboarding၊ device binding၊ session test pass | Eng lead + Product |
| G2 | Social core | G1 | feed၊ post၊ media၊ comment၊ feed exclusion test | Eng lead + Product |
| G3 | Chat | G2 | send/receive/offline queue၊ idempotency test | Eng lead |
| G4 | Business & money *(v1 out of scope — `RD-027`)* | G2 | ledger invariant၊ double-spend test၊ reconciliation စိမ်း | Eng lead + Owner |
| G5 | Growth | G2 | group/event/referral၊ rate limit | Product |
| G6 | Dating | G3 | 18+၊ match၊ report path — **flag ဖြင့် ဖွင့်၊ စာဖြင့် defer နိုင်** | Product + T&S |
| G7 | Hardening | G1–G6 | pentest critical/high သုည၊ load 2×၊ DR **RPO ≤5 မိနစ် / RTO ≤60 မိနစ်** (`[O]-10` targets၊ 2026-12-15; artifact လိုသည် — `PERF-15`)၊ restore drill | Eng lead + Owner |
| G8 | Launch | G7 | store listing၊ data safety၊ review account၊ go/no-go ၉ ချက် — **store payments `OPEN` (`[O]-07`/`RD-021`) နှင့် `O-11` `applicationId` `PENDING` (`APK-02`) ကြောင့် ပိတ်ထားသည်** | Owner |

G6 ကို defer လုပ်လျှင် Dating feature ကို production တွင် flag off ဖြင့် ထား၊ `evidence/defer-g6.md` တွင် ရေး၊ Product + Owner လက်မှတ်။ *(G0–G8 label များနှင့် G6 defer သည် `PROPOSED` ဖြစ်ပြီး canonical gate နာမည် `RD-037` ကို အစားထိုးမရ။)*

## 15.11 Gate လုပ်ဆောင်ပုံ

1. Candidate SHA ကို freeze (branch `release/<version>`)။
2. CI run URL ကို evidence တွင် မှတ်။
3. Automated evidence စုစည်း (test log၊ coverage၊ load report၊ pentest letter)။
4. Manual evidence စစ် (journey ၈၊ admin flow ၅၊ restore drill)။
5. Exception list ရေး (ရှိလျှင်)။
6. Approver လက်မှတ် → tag။
7. Tag ပြီးမှ deploy။

**"Local green is not evidence"** — evidence တိုင်းတွင် commit SHA + CI run URL + artifact ရှိရမည်။

## 15.12 Evidence template

```markdown
# Gate G<N> — <name>

- Candidate SHA: <40 hex>
- CI run: <url>
- Migration version: <012..0NN>
- Date (UTC): <iso8601>
- Environment: staging / production

## Automated
| Check | Result | Artifact |
|---|---|---|
| unit | pass | <url> |
| integration | pass | <url> |
| contract | pass | <url> |
| db-invariants | pass | <url> |
| e2e-mobile (8) | pass | <url> |
| e2e-admin (5) | pass | <url> |
| load 2x | pass | <url> |

## Manual
| Step | Executor | Result | Note |
|---|---|---|---|

## Exceptions
| ID | Sev | Reason | Owner | Expiry |
|---|---|---|---|---|

## Sign-off
- Eng lead: <name> <date>
- Product: <name> <date>
- T&S: <name> <date>
- Owner: <name> <date>
```

## 15.13 Release sign-off template

```markdown
# Release <version> (<build>)

- SHA / tag:
- Migration: expand-only / includes contract: yes/no
- Rollback plan: previous SHA <sha>, tested <date>
- Known issues: <list>
- Store track: internal / closed / production <pct>
- Approver: <name> <date>
```

## 15.14 Gaps (B1–B5)

| ID | ကွာဟမှု | လုပ်ဆောင်ချက် |
|---|---|---|
| B1 | PSP မရှိ၊ manual voucher သာ | **Canonical — store payments `[O]-07`/`RD-021` = `OPEN`** (2026-12-15) — G8 နှင့် store submission များကို ပိတ်ထားသည်; ဝယ်ယူမှု UI မရ။ 2026-12-16 `D-021 = B` သည် register တွင် မရှိ — `PROPOSED` သာ။ Points/voucher/boost/ledger သည် v1 မှ ချန်လှပ် (`RD-027`)။ |
| B2 | Dating 18+ verification automated မရှိ | Attestation + report + Phase 2 vendor |
| B3 | Township data ကို ပြင်ပ dataset မှ ဖြည့်ရမည် | `ops.townships` seed ကို အတည်ပြု |
| B4 | Myanmar font subsetting မရှိ | APK size စစ်၊ လိုအပ်လျှင် subset |
| B5 | Multi-region မရှိ | Phase 2 |

## 15.15 Regression နှင့် hotfix

- Merge တိုင်းတွင် full CI။
- Release မတိုင်မီ `release/*` တွင် full suite + journey ၈။
- Hotfix — `hotfix/*` မှ main သို့၊ CI အနည်းဆုံး `verify + test + db-invariants`၊ ထို့နောက် patch tag။
- Hotfix အတွက် test အသစ် မဖြစ်မနေ (regression guard)။

## 15.16 QA DoD

- [ ] Suite ၁၀ ခုလုံး CI တွင် run။
- [ ] Invariant ၁၀ ခု fresh DB တွင် pass။
- [ ] Contract diff gate ရှိ။
- [ ] Journey ၈ ခု အလိုအလျောက်။
- [ ] Defect S1/S2 သုည။
- [ ] Gate evidence template ဖြည့်ပြီး။
- [ ] Load report ရှိ။
- [ ] Restore drill report ရှိ။

---

# အပိုင်း ၁၆ — App Store နှင့် Play Store လွှင့်တင်ခြင်း

## 16.1 ငွေပေးချေမှု ဆုံးဖြတ်ချက် (store payments — `[O]-07`/`RD-021`)

> **Canonical — `[O]-07`/`RD-021` (2026-12-15):** Store payments သည် **`OPEN`** ဖြစ်နေသည်။ ၎င်းသည် **G8 နှင့် store submission များကို ပိတ်ထားသည်**။ ဝယ်ယူမှု UI (in-app purchase) ကို ထည့်မရပါ။ အောက်ပါ ရွေးချယ်မှု A/B/C အားလုံးသည် `PROPOSED` သာ ဖြစ်ပြီး 2026-12-16 `D-021 = B` ဆိုသည့် အဆိုကို canonical register (`OWNER-DECISIONS.md`၊ `RD-043` အထိ) တွင် မတွေ့ရပါ — owner က `GOV-02` record အသစ်ဖြင့် မှတ်တမ်းတင်မှသာ authority ရမည်။ Points/voucher/boost/ledger သည် v1 မှ ချန်လှပ်ထားသည် (`RD-027`)။

| ရွေးချယ်မှု | အနှစ်ချုပ် | အချိန် | အားနည်းချက် | အခြေအနေ |
|---|---|---|---|---|
| A — Store billing | Google Play Billing / Apple IAP ဖြင့် points ရောင်း | ၂–၃ ပတ် | fee ၁၅–၃၀% | `PROPOSED` |
| B — App အပြင်တွင်သာ ရောင်း | Voucher/agent/web သာ၊ app တွင် buy CTA/link မပါ | ချက်ချင်း | counsel opinion လိုအပ်၊ anti-steering အန္တရာယ် | `PROPOSED` — 2026-12-16 "ရွေးချယ်ပြီး" ဟုဆိုသော်လည်း register တွင် မရှိ |
| C — B2B advertising အဖြစ် သတ်မှတ် | points ကို ad credit ဟု ဆို | — | မလုံလောက်၊ reject ဖြစ်နိုင် | `PROPOSED` |

**အခြေအနေ — `OPEN` (`[O]-07`/`RD-021`, 2026-12-15)။** ထို့ကြောင့် လက်ရှိ canonical အခြေအနေတွင် —

- Store submission နှင့် G8 ကို မပိတ်ရ။ ဝယ်ယူမှု UI ကို မထည့်ရ။ (`GOV-10` — `OPEN` ကို resolved အဖြစ် မသုံးရ။)
- အောက်ပါ B ပုံစံ (voucher/agent/web လမ်းကြောင်း — **R-20**၊ app တွင် "buy" ခလုတ် မရှိ၊ "redeem code" သာ၊ business composer တွင် "Contact Nexus to buy Points" သာ) သည် **`PROPOSED` ဖြစ်ပြီး points/voucher/boost များသည် v1 out of scope (`RD-027`)** — v1 တွင် အကောင်အထည်မဖော်ရ။
- Store payments ကို ရွေးချယ်ရန်/ပြောင်းရန် **owner စာဖြင့် ဆုံးဖြတ်ချက် (`GOV-02` record အသစ်)** လိုသည်။

ဤသည်မှာ ဥပဒေအကြံဉာဏ် မဟုတ်။ **Guide-local `G-O11`** — listing copy၊ review notes၊ anti-steering အန္တရာယ်ကို counsel က စာဖြင့် အတည်ပြုရမည် (G8 မတိုင်မီ)။ *(သတိ — canonical `O-11` သည် guide-local O-11 မဟုတ်; canonical `O-11` သည် `applicationId` ‌`PENDING` — `APK-02` ကိုကြ။)*

## 16.2 Google Play preparation

| အရာ | လိုအပ်ချက် |
|---|---|
| Developer account | ကုမ္ပဏီ အမည်ဖြင့်၊ D-U-N-S လိုနိုင် |
| Organization verification | ၃ ပတ် ကြိုတင် စတင် |
| Package | `mm.nexus.app` *(PROPOSED)* — **canonical `applicationId` သည် `PENDING` (`O-11`)**; `APK-02` အရ `applicationId` မဆုံးဖြတ်မချင်း Play Console app ဖန်တီးခြင်း/APK-AAB upload ကို ပိတ်ထားသည် |
| Personal account (2023 နိုဝင်ဘာနောက်ပိုင်း) | tester ၁၂ ဦး၊ ၁၄ ရက် ဆက်တိုက် |
| Upload key | keystore + `key.properties` |
| Play App Signing | ဖွင့်ထား (App Links အတွက် လိုအပ်) |
| Target API | လက်ရှိ သတ်မှတ်ချက် (submit မတိုင်မီ စစ်) |
| Privacy policy | URL အသက်ရှင်၊ app နှင့် listing တွင် link |
| Account deletion | in-app + web URL |

## 16.3 Data safety ဖောင်

| မေးခွန်း | အဖြေ |
|---|---|
| Data collected | Name၊ profile info၊ photos၊ messages၊ app activity |
| Location | **မရှိ** — *(မှတ်ချက် — Nearby Discovery `[O]-08` အရ geohash-7 + jitter ဖြင့် approximate location ကို explicit consent (`RD-032`) ဖြင့် သုံးနိုင်သည်။ Data safety ဖောင်ကို ယင်းအတိုင်း ချိန်ညှိရမည် — `PROPOSED`)* (township ကို user ကိုယ်တိုင် ရွေး) |
| Personal identifiers | custom ID သာ၊ email/phone မသိမ်း |
| Financial info | purchase history (points) — *(points/purchase သည် v1 out of scope `RD-027`; store payments `OPEN` `[O]-07`)* |
| Data shared | service provider (hosting၊ push၊ moderation) |
| Encrypted in transit | Yes |
| Deletion request | Yes (in-app + web) |
| Data safety ကို privacy policy နှင့် ကိုက်ရမည် | |

## 16.4 Content rating

- Play — IARC questionnaire၊ user-generated content + chat ရှိကြောင့် Teen/Mature အဆင့်။
- App Store — 17+ (UGC၊ chat)။ Dating ပါလျှင် 18+ သို့ ရောက်နိုင်။
- မြန်မာဥပဒေလိုအပ်ချက်ကို counsel နှင့် စစ်။

## 16.5 Review အတွက် ပြင်ဆင်မှု

| အရာ | လိုအပ်ချက် |
|---|---|
| Review account | synthetic၊ MFA မလို၊ ကြိုတင် seed |
| Review voucher | points စမ်းရန် ကုဒ် (reviewer note တွင်) |
| Reviewer note | feature လမ်းညွှန်၊ demo township |
| Backend | review ကာလတွင် 24/7 အလုပ်လုပ် (staging မဟုတ်၊ production) |
| Screenshot | device အမျိုးအစား ၃ ခု |
| Video (လိုအပ်လျှင်) | ၃၀ စက္ကန့် |

## 16.6 Listing assets

- Icon 512×512၊ feature graphic 1024×500၊ screenshot ၄–၈ (phone + tablet)။
- ဖော်ပြချက် — မြန်မာ (အဓိက) + အင်္ဂလိပ်။
- Keyword — township-based social၊ မြန်မာ social၊ local business။
- "GPS မသုံး" ဟူသော ဖော်ပြချက်သည် Nearby Discovery (`[O]-08` — geohash-7 + jitter 200–500 m + explicit consent `RD-032`) နှင့် မကိုက်ညီတော့ပါ — ဖော်ပြချက်ကို "တိကျသော GPS တည်နေရာကို မသိမ်းပါ၊ Nearby သည် ခန့်မှန်းတည်နေရာသာ" စသည့် `PROPOSED` copy အသစ်ဖြင့် owner အတည်ပြုရန် လိုသည်။

## 16.7 Staged rollout

> **Canonical — `05` §10 / `MAP-C16`:** Rollout ရာခိုင်နှုန်းနှင့် စောင့်ကြည့်ချိန်များကို owner က release plan တွင် ဆုံးဖြတ်သည် (rule မဟုတ်)။ 2026-12-16 C-15 (လေးဆင့်) သည် register တွင် မရှိ — `PROPOSED` သာ။ Canonical gate နာမည်တွင် "Staged rollout" ပါသည် (`RD-037`)။

| အဆင့် | ရာခိုင်နှုန်း | စောင့်ကြည့် |
|---|---|---|
| 1 | 5% | ၂၄ နာရီ |
| 2 | 25% | ၂၄ နာရီ |
| 3 | 50% | ၂၄ နာရီ |
| 4 | 100% | — |

ရပ်ရမည့်အခြေအနေ — crash-free <99.5%၊ ANR >0.5%၊ 5xx >2%၊ rating <3.5 အသစ်။ ရပ်လျှင် halt rollout၊ fix၊ အသစ် တင်။

iOS — phased release (7 ရက်)၊ အလားတူ ရပ်နိုင်သည်။

## 16.8 App Links နှင့် Universal Links

- `https://nexus.mm/.well-known/assetlinks.json` — Play App Signing SHA-256 ထည့် (upload key မဟုတ်)။
- iOS `apple-app-site-association` — team ID + bundle ID။
- `nexus.mm/.well-known/` ကို cache ၁ နာရီ၊ `content-type: application/json`။
- Signing key ပြောင်းလျှင် ဖိုင်ကို ချက်ချင်း မွမ်းမံ။

## 16.9 Minimum version နှင့် force update

`appConfig.minSupportedVersion` ကို server မှ ထိန်း။ Client က version နိမ့်လျှင် blocking screen + store link။ Security fix အတွက် လိုအပ်လျှင် ချက်ချင်း တိုး။

## 16.10 ပယ်ခံရသည့် အကြောင်းရင်း များ

| အကြောင်း | ကာကွယ်မှု |
|---|---|
| Location permission ရှိသော်လည်း မသုံး | Manifest တွင် မထည့်ရ — Nearby Discovery (`[O]-08`/`RD-032`) အတွက် explicit consent ဖြင့်သာ permission တောင်းမည်; permission usage ကို store disclosure/Data safety နှင့် ကိုက်ရမည် |
| Account deletion မရ | In-app + web |
| UGC moderation မရှိ | Report/block + T&S runbook |
| Minor safety | 18+ attestation + `minor` report P1 |
| Payment policy ချိုးဖောက် | Store payments `[O]-07`/`RD-021` `OPEN` — G8/store submission ပိတ်; ဝယ်ယူမှု UI မရ; 2026-12-16 D-021=B သည် unrecorded `PROPOSED` |
| Privacy policy link ကျိုး | Release checklist တွင် စစ် |
| Review account မ Login ရ | Synthetic account + credential စစ် |
| Crash on launch | Store build ကို ကိုယ်တိုင် install စမ်း |

## 16.11 Launch checklist (store)

- [ ] Package name အတည်။
- [ ] Signing key verify + backup ၂ နေရာ။
- [ ] Data safety ဖောင် privacy policy နှင့် ကိုက်။
- [ ] Content rating ရ။
- [ ] Review account + voucher စမ်းပြီး။
- [ ] Screenshot/description မြန်မာ + အင်္ဂလိပ်။
- [ ] App Links ဖိုင် ၂ ခု အသက်ရှင်။
- [ ] Account deletion URL အသက်ရှင်။
- [ ] Staged rollout အစီအစဉ် ရေး။
- [ ] Minimum version ထိန်းချုပ် ရ။
- [ ] Support email/URL အသက်ရှင်။

---

# အပိုင်း ၁၇ — Launch နှင့် Post-launch

## 17.1 အဆင့်များ

| Phase | အချိန် | ဘယ်သူ | ရည်မှန်းချက် |
|---|---|---|---|
| P0 Internal | T−21 → T−14 | team + friendly ၅–၁၀ | crash/flow ရှင်း |
| P1 Closed beta | T−14 → T−7 | ၅၀–၁၅၀၊ **မြို့နယ် တစ်ခု** | retention signal |
| P2 RC | T−7 → T−1 | beta + store review | gate ပိတ် |
| P3 Staged | T0 → T+7 | 5→100% | scale |
| P4 Stabilize | T+7 → T+30 | အများ | unit economics |

## 17.2 One-township beta

`launch.townships` remote config ဖြင့် ထိန်း။ မြို့နယ် တစ်ခုတည်းတွင် စမ်းလျှင် —

- Feed density ကို အဓိပ္ပာယ်ရှိစွာ စမ်းနိုင်။
- Business value proposition ကို တိုက်ရိုက် စမ်းနိုင်။
- Moderation load ကို ထိန်းနိုင်။
- Support ကို လူနည်းငယ်ဖြင့် ကိုင်နိုင်။

Config ပုံစံ။

```json
{ "launch": { "townships": ["Kamayut"], "betaOnly": true, "maxUsers": 150 } }
```

ပြင်ပ မြို့နယ်မှ signup လျှင် "မကြာမီ ရောက်လာမည်" waitlist။

## 17.3 T−21 → T0

| ရက် | အလုပ် |
|---|---|
| T−21 | Store account/verification စတင်။ Pentest စတင်။ |
| T−18 | Township data အတည်ပြု။ Support channel ဖွင့်။ |
| T−14 | P0 စတင်။ Monitoring/alert စမ်း။ |
| T−12 | Backup restore drill။ |
| T−10 | P1 beta စတင် (မြို့နယ် တစ်ခု)။ |
| T−7 | P2 RC။ Gate G7 ပိတ်။ Listing တင်။ |
| T−5 | Store review submit။ |
| T−3 | Go/no-go ပထမ။ War room သတ်မှတ်။ |
| T−2 | Support macro/language စစ်။ |
| T−1 | T−24h command run။ Go/no-go အတည်ပြု။ |

## 17.4 Go/No-go ၉ ချက်

> **Canonical — `RD-037` gate နာမည် ၆ ခု (Design → Build → Security → Performance → Release → Staged rollout); `[O]-10` targets; `[O]-07`/`RD-021` store payments `OPEN`; `O-11` `applicationId` `PENDING`; `RD-027` v1 out of scope။** `G0`–`G7` သည် guide-local legacy label များသာ။

- [ ] G0–G7 အားလုံး ပိတ် (G6 defer လျှင် စာဖြင့်)။ *(guide-local label)*
- [ ] Pentest critical/high သုည + retest letter။
- [ ] Restore drill pass (**RTO ≤60 မိနစ် — `[O]-10` target, 2026-12-15; artifact လိုသည် — `PERF-15`**)။
- [ ] Load 2× pass။
- [ ] Crash-free beta ≥99.5%။
- [ ] 5xx <2% (၇ ရက်)။
- [ ] Moderation queue P1 SLA ကို ထိန်းနိုင်။
- [ ] Ledger reconciliation စိမ်း (၇ ရက် ဆက်)။ *(ledger သည် v1 out of scope — `RD-027`; v1 တွင် မသက်ဆိုင်ပါ)*
- [ ] Support/on-call အဖွဲ့ အသင့်။

တစ်ချက် fail လျှင် **no-go**။ ရက်စွဲ ရွှေ့ခြင်းက ပိုကောင်းသည်။

## 17.5 T−24h commands

```bash
# deploy current
git rev-parse HEAD
/opt/nexus/tools/migrate up
systemctl restart nexus-social nexus-dating nexus-worker

# health
curl -fsS https://api.nexus.mm/readyz
curl -fsS https://api.nexus.mm/graphql -H 'content-type: application/json' \
  -d '{"query":"{ appConfig { pointsPerTenthKm minSupportedVersion } }"}'

# ledger
psql "$NEXUS_DB_DSN" -f /opt/nexus/tools/sql/reconcile.sql

# backup freshness
pgbackrest --stanza=nexus info | tail -20

# alerts
curl -fsS http://127.0.0.1:9090/-/healthy

# store
# - production track 5% သို့ ပြောင်း
# - release notes မြန်မာ + အင်္ဂလိပ်
```

Output တိုင်းကို `evidence/launch-t0.md` တွင် ကူးထည့်။

## 17.6 T0 rollout

> **မှတ်ချက်:** Rollout ရာခိုင်နှုန်းနှင့် အချိန်ဇယားများသည် `PROPOSED` သာ (2026-12-16 C-15 သည် register တွင် မရှိ)။ Canonical `05` §10 အရ owner က release plan တွင် ဆုံးဖြတ်သည်။ Store submission/G8 သည် store payments `[O]-07`/`RD-021` `OPEN` နှင့် `O-11` `applicationId` `PENDING` (`APK-02`) ကြောင့် ပိတ်ထားသည်။

| အချိန် | လုပ်ဆောင်ချက် |
|---|---|
| T0 −1h | War room ဖွင့်၊ metric board |
| T0 | 5% ဖွင့် |
| T0 +30m | crash/5xx/queue စစ် |
| T0 +2h | ပြဿနာ မရှိလျှင် 25% |
| T0 +6h | 50% |
| T+24h | 100% |

Halt လုပ်ရမည့် အခြေအနေ — crash-free <99.5%၊ 5xx >2%၊ ledger reconcile မကိုက်၊ P1 queue >10 ခု၊ payment fail >5%။

## 17.7 War room

| Role | တာဝန် |
|---|---|
| IC (Incident Commander) | ဆုံးဖြတ်ချက်၊ halt/go |
| Metrics | ၃၀ မိနစ်တစ်ကြိမ် dashboard ဖတ် |
| Support | ticket၊ macro၊ escalation |
| Moderation | queue၊ P1 |
| Comms | status page၊ user စာ |

၆ နာရီပထမတွင် ၃၀ မိနစ်တစ်ကြိမ်၊ ထို့နောက် ၂ နာရီတစ်ကြိမ်။

## 17.8 Support

SLA — P1 ၁ နာရီ၊ P2 ၈ နာရီ၊ P3 ၄၈ နာရီ။

Macro များ — login/device issue၊ points မရောက်၊ post မပေါ်၊ report ပို့ပုံ၊ account ဖျက်ပုံ၊ verification status။

ဘာသာ — မြန်မာ အဓိက၊ အင်္ဂလိပ် အထောက်အပံ့။

## 17.9 ပထမ ၃၀ ရက်

| ရက် | အာရုံ |
|---|---|
| 1–7 | stability၊ crash၊ P1 queue |
| 8–14 | activation/retention signal၊ feed density |
| 15–21 | business conversion၊ verification flow |
| 22–30 | unit economics၊ support load၊ T+30 report |

တစ်ပတ်လျှင် ဆုံးဖြတ်ချက်တစ်ခု — metric တစ်ခုကို အာရုံစိုက်ပြီး ပြင်ဆင်မှု တစ်ခု လုပ်။

## 17.10 Cost model (ခန့်မှန်း)

| အရာ | လစဉ် (USD) |
|---|---|
| VPS 4vCPU/8GB | 40–80 |
| R2 storage + egress | 5–25 |
| Cloudflare Pro | 20–25 |
| Monitoring | 0–30 |
| Push | 0 |
| Pentest (တစ်ကြိမ်) | 1,500–4,000 |
| **စုစုပေါင်း (ပုံမှန်)** | **~70–160** |

ဤသည်မှာ ခန့်မှန်းချက်သာ။ Provider ဈေးနှုန်းကို အတည်ပြုရမည်။

## 17.11 Scaling trigger

| Signal | လုပ်ဆောင်ချက် |
|---|---|
| DAU >5k | DB tuning ပြန်၊ read replica |
| DAU >20k | BFF ၂ host၊ Redis cluster |
| DAU >50k | DB primary/replica ခွဲ၊ media CDN |
| Outbox lag >60s | Worker scale |
| Feed p95 >250ms | Index review |

## 17.12 T+30 report

အပိုင်းများ — အကျဉ်းချုပ်၊ KPI (activation/retention/monetization)၊ incident list၊ SLO burn၊ support load၊ cost၊ သင်ခန်းစာ ၅ ချက်၊ နောက် ၉၀ ရက် ဦးစားပေး။

## 17.13 90-day roadmap

1. Store payments `[O]-07`/`RD-021` `OPEN` ကို owner ဆုံးဖြတ်ချက်ဖြင့် ဖြေရှင်းခြင်း; `RD-027` အောက်မှ voucher/web sales ops (order → redeem code → ledger posting) ကို scope ပြန်ထည့်မှသာ စတင်; counsel အတည်ပြုချက် (guide-local `G-O11`)။ *(2026-12-16 D-021=B သည် unrecorded `PROPOSED`)*
2. Dating automated age verification vendor။
3. Feed ranking v2 (engagement + township density)။
4. Business self-serve analytics။
5. Multi-township expansion (data-driven)။

## 17.14 Handoff

Repo၊ rules၊ evidence၊ runbook၊ secret inventory (အမည်သာ)၊ escalation list၊ store account owner၊ domain/Cloudflare owner။ လက်မှတ်ထိုး လွှဲပြောင်း။
---

# အပိုင်း ၁၈ — Day-0 Guild: ပရောဂျက် စတင်တည်ဆောက်သည့် အခြေခံပုံစံမှ Production Guild အဖြစ်

ဤအပိုင်းသည် စာတမ်း တစ်ခုလုံး၏ **အသုံးချပုံ** အပိုင်း ဖြစ်သည်။ အပိုင်း ၁–၁၇ က "ဘာလုပ်ရမည်" ကို ဖော်ပြသည်။ ဤအပိုင်းက "မည်သည့်နေရာမှ စတင်မည်၊ မည်သည့်အစဉ်ဖြင့် တည်ဆောက်မည်၊ ဘယ်အချိန်တွင် production အတွက် အသုံးပြုနိုင်သည့် အခြေအနေ ရောက်မည်" ကို ဖော်ပြသည်။

## 18.1 "Guild" ဆိုသည်မှာ

ဤစာတမ်းတွင် **Guild** ဆိုသည်မှာ —

> ကုဒ်စုတစ်ခုတည် မဟုတ်ဘဲ၊ လူ၊ စည်းမျဉ်း၊ အထောက်အထား၊ ပတ်ဝန်းကျင်၊ gate နှင့် လုပ်ငန်းစဉ် အားလုံး ပေါင်းစည်းထားသော **ထုတ်လုပ်မှု အဖွဲ့အစည်း**။

ပရောဂျက် အစတွင် အများစု လုပ်သည့်ပုံစံ —

```text
folder ဖန်တီး → ကုဒ်ရေး → run → bug ရှာ → ပြင် → ထပ်
```

ထို ပုံစံသည် demo အတွက် ရသည်။ Production အတွက် မရ။ ဘာကြောင့်ဆိုသော် —

- ဘယ်အချိန်တွင် "ပြီးပြီ" ဟု ဆုံးဖြတ်မည်ကို မသတ်မှတ်ထား။
- ပြင်ဆင်မှုတိုင်း ဘာကြောင့် လုပ်ခဲ့သည်ကို ပြန်မသိ။
- ချိုးဖျက်မှုကို မည်သူ တားမည်ကို မသိ။
- ငွေ၊ privacy၊ လုံခြုံရေး ကို နောက်ဆုံးတွင် "ထည့်မယ်" ဟု ထားလိုက်။

Guild ပုံစံတွင် ပထမနေ့ကတည်းက ဤ ၆ ခု ရှိသည်။

| # | အရာ | မရှိလျှင် ဖြစ်သည့် ပြဿနာ |
|---|---|---|
| 1 | **စည်းမျဉ်း (rules)** | ဆုံးဖြတ်ချက် ပြန်လည် ဆွေးနွေးရ၊ ကွဲလွဲ |
| 2 | **အထောက်အထား (evidence)** | "စမ်းပြီး" ဟု ဆိုရာ မယုံနိုင် |
| 3 | **ပတ်ဝန်းကျင် (environments)** | local ရသည်၊ staging တွင် မရ |
| 4 | **Gate** | ဘယ်အချိန် ရှေ့ဆက် ရမည်ကို မသိ |
| 5 | **ပိုင်ဆိုင်မှု (ownership)** | တာဝန်ရှိသူ မရှိ |
| 6 | **အလိုအလျောက်စစ် (CI)** | လူက စစ်ရ၊ လွတ်သွား |

## 18.2 လိုအပ်ချက်များ (Prerequisites)

### OS နှင့် tool

| Tool | Version | စစ်ဆေးရန် |
|---|---|---|
| Windows 10/11 | — | WSL2 enabled |
| Git + Git Bash | 2.40+ | `git --version` |
| Docker Desktop | 24+ | `docker run hello-world` |
| WSL (Ubuntu 24.04) | — | `wsl -l -v` |
| Go | 1.27.x | `go version` |
| Node | 22 LTS | `node -v` |
| Flutter | 3.50.x (local) | `flutter --version` |
| GCC (winlibs/MinGW) | — | `gcc --version` (`-race` အတွက်) |
| psql client | 16 | `psql --version` |
| Redis | 7 (WSL) | `redis-cli ping` |
| gh | 2.x | `gh --version` |

GCC မရှိလျှင် `go test -race` က Windows တွင် fail သည်။ ၎င်းသည် environment ပြဿနာ၊ ကုဒ် ပြဿနာ မဟုတ်။

### အကောင့်နှင့် ဝင်ရောက်ခွင့်

- GitHub repo ဝင်ရောက်ခွင့် (write)။
- Cloudflare (DNS) ဝင်ရောက်ခွင့်။
- VPS SSH key (staging အတွက်)။
- Store developer account (နောက်ပိုင်း)။

Secret ကို chat၊ issue၊ commit တွင် မရေးရ။ Secret manager သို့မဟုတ် `.env` (gitignore) သာ။

## 18.3 Day-0 checklist (ပထမ ၁ ရက်)

ဤ ၁၂ ချက် ပြီးမှ ကုဒ် စရမည်။

- [ ] 1. Repo clone၊ branch protection ဖွင့် (main တွင် direct push ပိတ်၊ PR လိုအပ်၊ CI pass လိုအပ်)။
- [ ] 2. Guide set ကို repo ထဲ ထည့်။ *(မှတ်ချက် — `docs/production-guide/` တွင် လက်ရှိ `README.md` သာ ရှိပြီး Part 00–15 များသည် `docs/production-guide/` မဟုတ်ဘဲ `project-building/` guide set တွင် ရှိသည်။ `PROPOSED` ပြန်စီခြင်း — owner အတည်ပြုရန်။)*
- [ ] 3. Canonical rules set (`RULES.md`၊ `00`–`06`၊ `OWNER-DECISIONS.md`၊ `SHA256SUMS`) ကို `rules/` တွင် ထားရှိ။ *(မှတ်ချက် — `rules/` ကို owner အမိန့်အရ `b08a5cb` commit တွင် working tree မှ ဖယ်ထားပြီး git history တွင်သာ ရှိသည်။ `REPO-14` အရ archive ကို ထိန်းသိမ်းသည်။ ပြန်ထည့်လိုလျှင် owner အတည်ပြုချက် လိုသည် — `RULES.md` §8။ `NEXUS-RULES-v1.0.md`/`APPENDIX-MAP` သည် non-normative appendix သာ — archive `[H]` အကြံပြုသည်။)*
- [ ] 4. `evidence/` ဖန်တီး၊ `TEMPLATE.md` ထည့်။
- [ ] 5. `contracts/` ဖန်တီး (schema.graphql နေရာ)။
- [ ] 6. PR template + issue template ထည့်။
- [ ] 7. `go.work`၊ `backend/` module၊ `apps/mobile/` skeleton။
- [ ] 8. DB role script (`scripts/init-roles.sql`) run — **cluster တစ်ကြိမ်သာ**။
- [ ] 9. `docker-compose.dev.yml` (Postgres 5434၊ Redis)။
- [ ] 10. `.env.example` + `.env` (gitignore)။
- [ ] 11. CI workflow အနည်းဆုံး `verify` job။
- [ ] 12. `evidence/day0.md` တွင် အထောက်အထား မှတ်တမ်း။

## 18.4 Repo bootstrap အမိန့်များ

```bash
# 1. clone
cd /c/Users/<you>/Documents
git clone https://github.com/<org>/Nexus.git nexus-production
cd nexus-production

# 2. branch protection (gh)
gh api -X PUT repos/<org>/Nexus/branches/main/protection \
  -f required_status_checks.strict=true \
  -f enforce_admins=true \
  -f required_pull_request_reviews.required_approving_review_count=1 \
  -f restrictions=null

# 3. directory skeleton
mkdir -p docs/production-guide rules evidence contracts
mkdir -p backend/cmd/{bff,social,dating,worker,migrate,seed}
mkdir -p backend/internal backend/graph migrations scripts deploy
mkdir -p apps/mobile apps/admin

# 4. canonical rules files (owner အတည်ပြုချက်ဖြင့် restore — rules/ သည် b08a5cb တွင် git history သာ)
ls rules/
# RULES.md  00-*.md ... 06-*.md  OWNER-DECISIONS.md  SHA256SUMS

# 5. commit (main မဟုတ်သော branch)
git checkout -b docs/rules-restore
git add rules/RULES.md rules/OWNER-DECISIONS.md rules/SHA256SUMS
git commit -m "docs(rules): restore canonical rules set [GOV-08] [APPROVED]"
```

Commit message တွင် အပို trailer လိုအပ်လျှင် —

```text
docs(rules): restore canonical rules set [GOV-08] [APPROVED]

Co-authored-by: <name> <email>
```

PR ဖွင့်ပြီး CI pass မှ merge။

## 18.5 DB roles (တစ်ကြိမ်သာ)

```sql
-- scripts/init-roles.sql  — cluster တွင် တစ်ကြိမ်သာ run
CREATE ROLE nexus_owner     LOGIN PASSWORD :'owner_pw';
CREATE ROLE nexus_app       LOGIN PASSWORD :'app_pw';
CREATE ROLE nexus_social    LOGIN PASSWORD :'social_pw';
CREATE ROLE nexus_dating    LOGIN PASSWORD :'dating_pw';
CREATE ROLE nexus_moderator LOGIN PASSWORD :'mod_pw';
CREATE ROLE nexus_backup    LOGIN PASSWORD :'backup_pw';

GRANT nexus_owner TO nexus_app;
-- ကျန်တာ migration 019 တွင်
```

စည်းမျဉ်းများ။ Role သည် cluster-wide ဖြစ်သည် — DB အသစ်တိုင်းတွင် ပြန် run ရန် မလို၊ ရှိပြီးသားကို မဖန်တီးရ။ Password ကို `.env` မှ psql variable ဖြင့် ပို့၊ command line တွင် မရေးရ။

Development DB ကို **port 5434** တွင် ဖွင့်ရမည် (5432 တွင် local Postgres ရှိနိုင်သည်)။

```yaml
# docker-compose.dev.yml
services:
  db:
    image: postgis/postgis:16-3.4
    ports: ["5434:5432"]
    environment:
      POSTGRES_DB: nexus_local
      POSTGRES_PASSWORD: dev_only
    volumes: ["pgdata:/var/lib/postgresql/data"]
  redis:
    image: redis:7
    ports: ["6380:6379"]
volumes: { pgdata: {} }
```

## 18.6 Environment files

| ဖိုင် | ဘယ်သူ | ပါဝင်သည့် |
|---|---|---|
| `.env.example` | repo | key အားလုံး၊ တန်ဖိုး အလွတ် |
| `.env` | local | dev တန်ဖိုး (gitignore) |
| `/etc/nexus/api.env` | server | production၊ mode 600 |
| GitHub Secrets | CI | `NEXUS_TEST_DSN` စသဖြင့် |

`.env.example` တွင် key အမည်သာ၊ secret တန်ဖိုး လုံးဝ မရ။ CI တွင် `gitleaks` run။

## 18.7 CI အစ

`.github/workflows/ci.yml` အနည်းဆုံး —

```yaml
name: ci
on: [pull_request, push]
permissions: { contents: read }
jobs:
  verify:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<sha>
      - uses: actions/setup-go@<sha>
        with: { go-version: '1.27.1' }
      - run: gofmt -l backend | tee /tmp/fmt && test ! -s /tmp/fmt
      - run: go vet ./...
        working-directory: backend
      - run: go build ./...
        working-directory: backend
      - run: go test -race ./...
        working-directory: backend
  migrate-fresh:
    runs-on: ubuntu-24.04
    services:
      db:
        image: postgis/postgis:16-3.4
        ports: ["55432:5432"]
        env: { POSTGRES_PASSWORD: test }
    steps:
      - uses: actions/checkout@<sha>
      - run: ./scripts/migrate-fresh.sh
      - run: ./scripts/db-invariants.sh
```

နောက်ပိုင်း ထပ်တိုးရမည့် job — `schema-compat`၊ `generated`၊ `secret-scan`၊ `admin-build`၊ `golden`။

## 18.8 Staging

- Host တစ်ခု၊ `/opt/nexus` ဖွဲ့စည်းပုံ (အပိုင်း ၁၂)။
- `staging.nexus.mm` + Cloudflare Access (team သာ)။
- Synthetic seed — `nexus seed --profile staging`။
- Deploy — `deploy.yml` manual၊ branch `release/*` မှသာ။
- Staging တွင် production data မရ။ Store reviewer အတွက် synthetic account ကို ကြိုတင် ဖန်တီး။

## 18.9 Evidence log

`evidence/` ဖွဲ့စည်းပုံ။

```text
evidence/
├── TEMPLATE.md
├── day0.md
├── g0-foundations.md
├── g1-identity.md
...
├── restore-2026-12-01.md
├── load-2026-12-05.md
├── pentest-2026-12-08.md
└── launch-t0.md
```

စည်းမျဉ်း — evidence တိုင်းတွင် commit SHA၊ CI run URL၊ ရက်စွဲ၊ ရလဒ်၊ artifact link။ မရှိသော evidence ကို မရှိဟု သတ်မှတ်။

## 18.10 RACI (launch အချိန်)

| လုပ်ဆောင်ချက် | Owner | Eng | Product | T&S | Finance |
|---|---|---|---|---|---|
| Architecture | A | R | C | I | I |
| Schema/migration | A | R | I | I | C |
| Money/ledger | A | R | C | I | R |
| Security | **A/R** | R | I | C | I |
| Moderation | A | C | C | R | I |
| Store submission | **A/R** | C | C | C | I |
| Launch decision | **A/R** | C | C | C | C |
| Incident | A | R | I | C | I |
| Finance close | A | I | I | I | R |

အဖွဲ့ငယ်တွင် လူတစ်ဦးက role များစွာ ကိုင်နိုင်သည်။ သို့သော် **A (accountable)** သည် တစ်ခုတည်း ဖြစ်ရမည်။ တာဝန် မရှိသော အလုပ်ကို ဘယ်သူမှ မလုပ်ရ။

## 18.11 ပထမ ၇ ရက်

| ရက် | ရည်မှန်းချက် | ပြီးကြောင်း |
|---|---|---|
| 1 | Day-0 ၁၂ ချက် | `evidence/day0.md` |
| 2 | DB schema 012–022 run | `migrate-fresh` CI green |
| 3 | BFF boot + `appConfig` query | local curl ရ |
| 4 | Auth skeleton + device key | unit test |
| 5 | GraphQL codegen + mobile shell | app run |
| 6 | CI job ၅ ခု | PR တွင် green |
| 7 | G0 gate ပိတ် | `evidence/g0-foundations.md` |

၇ ရက်အတွင်း G0 မပိတ်လျှင် scope ကို ပြန် ဖြတ်၊ ရက်စွဲ မဆွဲရ။

## 18.12 ပထမ sprint (၂ ပတ်)

> **Canonical — `RD-027`:** Business & money/ledger/voucher သည် v1 မှ ချန်လှပ်ထားသည်။ အောက်ပါ Sprint 4 နှင့် ငွေဆိုင်ရာ အကြောင်းအရာများသည် `PROPOSED` (out of scope for v1) သာ။ Gate နာမည်များကို `RD-037` အတိုင်း ဖတ်ပါ။

- Sprint 1 — Identity (G1)။ Guest auth၊ onboarding၊ device binding၊ session၊ logout၊ deletion request။
- Sprint 2 — Social core (G2)။ Feed၊ post၊ media၊ comment၊ like၊ report။
- Sprint 3 — Chat (G3)။ Thread၊ message၊ offline queue၊ read state။
- Sprint 4 — Business & money (G4)။ *(v1 out of scope — `RD-027`)* Tier၊ composer၊ quote၊ ledger၊ voucher၊ reconciliation။
- Sprint 5 — Growth (G5) + Dating (G6)။
- Sprint 6 — Hardening (G7)။ Pentest၊ load၊ DR။
- Sprint 7 — Launch prep (G8)။ *(store payments `OPEN` `[O]-07`/`RD-021`; `O-11` `applicationId` `PENDING`/`APK-02` — ပိတ်ထား)*

Sprint တိုင်းတွင် — gate ပိတ်မှ နောက် sprint။ Gate မပိတ်ဘဲ ရှေ့တိုးလျှင် နောက်ပိုင်း တွင် နှစ်ဆ ကုန်သည်။

## 18.13 Gate မြေပုံ

> **Canonical — `RD-037`:** Gate နာမည် ၆ ခု = Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout။ အောက်ပါ `G0`–`G8` သည် guide-local legacy label များသာ ဖြစ်ပြီး G4 (money) သည် `RD-027` အရ v1 out of scope။

```text
G0 Foundations
 └─ G1 Identity
     ├─ G2 Social core
     │   ├─ G3 Chat ──┐
     │   ├─ G4 Money  │
     │   ├─ G5 Growth │
     │   └─ G6 Dating ┘ (defer နိုင်)
     └────────────► G7 Hardening
                        └─ G8 Launch
```

G4 (ငွေ) သည် G2 ပြီးမှသာ။ ငွေကို အစောပိုင်း တည်ဆောက်လျှင် schema ပြောင်းလဲမှုက နောက်ပိုင်း တွင် ကြီးမားသော ပြင်ဆင်မှု ဖြစ်စေသည်။

## 18.14 Agent/AI authority boundary

AI သို့မဟုတ် အလိုအလျောက် agent ဖြင့် လုပ်လျှင် —

| လုပ်နိုင် | လုပ်မရ |
|---|---|
| Branch ဖန်တီး၊ commit၊ PR ဖွင့် | `main` သို့ တိုက်ရိုက် push |
| Test ရေး၊ run | Merge |
| Doc/rules ရေး | Deploy |
| Migration ဖိုင် ရေး (PR တွင်) | Production DB တွင် run |
| Schema diff ပြ | Secret ဖတ်/ပြ |
| Bug fix (test နှင့်တကွ) | Force push |

PR တိုင်းတွင် — What/Why/Test/Evidence/Risk။ Test မပါသော PR ကို ပယ်။ Evidence မပါသော PR ကို merge မလုပ်ရ။

## 18.15 "Production-usable guild" ၏ အဓိပ္ပာယ်

အောက်ပါ ၁၀ ချက် ပြည့်လျှင် ဤပရောဂျက်ကို **production အတွက် အသုံးပြုနိုင်သည့် guild** ဟု သတ်မှတ်သည်။

- [ ] 1. `main` တွင် direct push မရ၊ CI pass + review လိုအပ်။
- [ ] 2. `rules/` တွင် canonical rules set (`RULES.md`၊ `00`–`06`၊ `OWNER-DECISIONS.md`၊ `SHA256SUMS`) အတည်ပြု၊ conflict register ရှိ။ *(လက်ရှိ `rules/` သည် `b08a5cb` တွင် git history သာ — restore လိုလျှင် owner အတည်ပြုချက်)*
- [ ] 3. Migration အားလုံး fresh DB တွင် run နိုင်သည်။
- [ ] 4. Invariant ၁၀ ချက် အလိုအလျောက် စစ်။
- [ ] 5. Gate များ (`RD-037` နာမည် ၆ ခု / guide-local G0–G8) တွင် evidence ဖိုင်ရှိ၊ SHA + CI URL ပါ။
- [ ] 6. staging နှင့် production ခွဲ၊ data မရော။
- [ ] 7. Secret အားလုံး env/secret manager၊ repo တွင် မရှိ။
- [ ] 8. Deploy/rollback/restore ကို စမ်းပြီး၊ အချိန် မှတ်တမ်း။
- [ ] 9. On-call + runbook + alert link ရှိ။
- [ ] 10. ငွေ reconciliation စိမ်းပြီး၊ P1 moderation SLA ထိန်းနိုင်။ *(`RD-027` အရ ငွေ/ledger သည် v1 out of scope; P1 moderation SLA သာ v1)*

ဤ ၁၀ ချက်သည် "ပရောဂျက် တစ်ခု ရှိသည်" နှင့် "ထုတ်လုပ်မှု တွင် သုံးနိုင်သည်" ကို ခွဲခြားသည့် မျဉ်း ဖြစ်သည်။

## 18.16 မကြာခဏ တွေ့ရသော အမှားများ

| အမှား | ရလဒ် | ပြင်နည်း |
|---|---|---|
| Gate မရှိဘဲ ရှေ့တိုး | နောက်ပိုင်း တွင် ပြန်လုပ်ရ | Gate တစ်ခုစီ ပိတ်မှ တိုး |
| Local green ကို evidence ဟု ယူ | staging/prod တွင် ကျိုး | CI run URL သာ evidence |
| ငွေကို နောက်ဆုံးတွင် ထည့် | schema ပြောင်း၊ invariant ကျိုး | G4 ကို G2 ပြီးချင်း |
| Secret ကို `.env.example` တွင် ထည့် | ယိုစိမ့် | key အမည်သာ |
| Port 5432 သုံး | local Postgres နှင့် တိုက် | 5434 |
| Golden ကို Windows တွင် ပြန်ဖန်တီး | CI fail | CI reference သာ |
| Role SQL ကို DB တိုင်းတွင် run | error | cluster တစ်ကြိမ်သာ |
| Migration ကို contract အဖြစ် တစ်ခါတည်း | rollback မရ | expand → migrate → contract |
| Backup မစမ်းဘဲ ယုံ | restore fail | လစဉ် restore drill |
| Agent ကို merge ခွင့်ပြု | မစစ်ရသော ကုဒ် | authority boundary |
---

# အပိုင်း ၁၉ — လုပ်ငန်းလည်ပတ်မှု (Operations)

## 19.1 SLO

| ဝန်ဆောင်မှု | SLI | SLO | ခွင့်ပြုသည့် ရပ်ချိန် (၃၀ ရက်) |
|---|---|---|---|
| API availability | 2xx+4xx / စုစုပေါင်း | 99.5% | ~၃ နာရီ ၃၆ မိနစ် |
| GraphQL latency | p95 | <400ms | — |
| Chat delivery | ပို့ပြီး → လက်ခံ p95 | <3s | — |
| Media serving | 2xx / စုစုပေါင်း | ≥98% | — |
| Feed availability | 2xx / စုစုပေါင်း | ≥99.5% | — |
| Auth success | မှန် credential အောင်မြင်မှု | ≥99% | — |
| Ledger integrity | reconcile pass | 100% | သုည |
| Backup success | နေ့စဉ် job အောင်မြင် | 100% | သုည |

## 19.2 Error budget

- Burn rate 14.4× (၁ နာရီ) → page။
- Burn rate 6× (၆ နာရီ) → ticket။
- ၂၄ နာရီအတွင်း budget ၅၀% ကုန်လျှင် **feature freeze** — reliability work သာ။
- Budget ကုန်လျှင် release ကို owner က အတည်ပြုမှ လွှတ်။

## 19.3 Alert catalog (A01–A30)

| ID | အခြေအနေ | Sev | Runbook |
|---|---|---|---|
| A01 | BFF `/readyz` fail ၂ မိနစ် | SEV1 | RB-01 |
| A02 | 5xx >5% (၅ မိနစ်) | SEV1 | RB-02 |
| A03 | p95 >400ms (၁၀ မိနစ်) | SEV3 | RB-01 |
| A04 | Postgres down | SEV1 | RB-03 |
| A05 | DB connection >85% | SEV2 | RB-04 |
| A06 | Disk >85% | SEV2 | RB-05 |
| A07 | Redis down | SEV2 | RB-06 |
| A08 | Outbox lag >5 မိနစ် | SEV2 | RB-07 |
| A09 | Migration version မကိုက် | SEV2 | RB-08 |
| A10 | TLS cert <14 ရက် | SEV3 | RB-09 |
| A11 | Backup fail | SEV1 | RB-10 |
| A12 | Ledger reconcile မကိုက် | SEV1 | RB-11 |
| A13 | Top-up ၃၀ မိနစ် မပြီး | SEV2 | RB-12 |
| A14 | Double charge detect | SEV1 | RB-13 |
| A15 | Suspicious login spike | SEV2 | RB-14 |
| A16 | Deletion job fail | SEV2 | RB-15 |
| A17 | CSAM/P1 report | SEV1 | RB-16 |
| A18 | Report rate ၃× spike | SEV2 | RB-17 |
| A19 | Crash-free <99% | SEV1 | RB-18 |
| A20 | Push failure >10% | SEV2 | RB-19 |
| A21 | Media error >5% | SEV2 | RB-20 |
| A22 | R2 4xx spike | SEV2 | RB-20 |
| A23 | NTP offset >2s | SEV3 | RB-23 |
| A24 | Rate limit false positive | SEV3 | RB-24 |
| A25 | Queue depth >10k | SEV2 | RB-07 |
| A26 | Memory >90% (၁၀ မိနစ်) | SEV2 | RB-01 |
| A27 | pgBackRest stale >26h | SEV1 | RB-10 |
| A28 | Admin login brute force | SEV2 | RB-14 |
| A29 | Feature flag fetch fail | SEV3 | RB-02 |
| A30 | Staging/prod SHA mismatch | SEV3 | RB-02 |

Alert တိုင်းတွင် runbook link၊ dashboard panel၊ owner ရှိရမည်။ Alert မဟုတ်သော အရာကို page မလုပ်ရ။

## 19.4 On-call

- Primary တစ်ဦး၊ secondary တစ်ဦး။
- Page ကို ၁၀ မိနစ်အတွင်း ack။ မရလျှင် secondary သို့ အလိုအလျောက်။
- Escalation — ၁၅ မိနစ် မရလျှင် Eng lead၊ ၃၀ မိနစ် မရလျှင် Owner။
- Handoff တွင် open incident၊ watch item၊ deploy မပြီးသော အလုပ် ကို စာဖြင့် လွှဲ။
- On-call တစ်ပတ်လျှင် တစ်ဦး၊ ၂၄/၇။ လူနည်းလျှင် owner က ကိုင်သည် — သို့သော် ဤအချက်ကို မှတ်တမ်းတင်ထားရမည်။

## 19.5 Runbook စာရင်း (RB-01 → RB-24)

| ID | အခြေအနေ | ပထမ ၅ မိနစ် |
|---|---|---|
| RB-01 | API ရပ် | `/readyz`၊ slot၊ log၊ rollback |
| RB-02 | Deploy မကောင်း | ယခင် SHA သို့ ပြန် |
| RB-03 | Postgres ရပ် | service၊ disk၊ log၊ failover |
| RB-04 | Pool ကုန် | connection စစ်၊ restart |
| RB-05 | Disk ပြည့် | log/partition/R2 |
| RB-06 | Redis ရပ် | service၊ restart၊ degrade mode |
| RB-07 | Outbox နောက်ကျ | worker log၊ scale |
| RB-08 | Migration မကိုက် | version စစ်၊ `migrate up` |
| RB-09 | TLS သက်တမ်း | renew၊ reload |
| RB-10 | Backup/restore | job log၊ R2၊ drill |
| RB-11 | Ledger မကိုက် | payout ရပ်၊ entry ရှာ၊ SEV1 |
| RB-12 | Top-up မပြီး | order state၊ voucher၊ manual fulfill |
| RB-13 | Double charge | refund၊ incident၊ test |
| RB-14 | Credential ယိုစိမ့် | rotate၊ session revoke၊ audit |
| RB-15 | Deletion မပြီး | job log၊ manual run၊ SLA |
| RB-16 | CSAM/imminent harm | escalation ၆ ချက် (အပိုင်း ၁၁) |
| RB-17 | Abuse spike | rate limit၊ pattern၊ suspend |
| RB-18 | Crash spike | symbol၊ version၊ halt rollout |
| RB-19 | Push fail | FCM key၊ token ရှင်း |
| RB-20 | Media/R2 | credential၊ quota၊ fallback |
| RB-23 | Clock skew | NTP၊ token tolerance |
| RB-24 | Rate limit မှား | threshold၊ per-user exception |

## 19.6 ပြုပြင်ထိန်းသိမ်းမှု

| အချိန် | အလုပ် |
|---|---|
| နေ့စဉ် | reconcile၊ backup စစ်၊ alert review၊ P1 queue |
| အပတ်စဉ် | dependency update၊ disk၊ log rotation၊ restore spot-check |
| လစဉ် | cost review၊ access review၊ secret rotation စာရင်း၊ SLO report |
| သုံးလတစ်ကြိမ် | DR drill၊ game day၊ permission audit |
| နှစ်စဉ် | pentest၊ policy review၊ key rotation |

## 19.7 Change management

- ပြောင်းလဲမှုတိုင်း PR + CI + review။
- Production ပြောင်းလဲမှုကို အ Quiet hours (မြန်မာ ၀၀:၀၀–၀၆:၀၀) တွင် မလုပ်ရ၊ အရေးပေါ် မှလွဲ၍။
- ပြောင်းလဲမှု တစ်ကြိမ်လျှင် တစ်ခုသာ။
- Freeze — launch ရက်၊ ပွဲရက်၊ budget ကုန်ချိန်။
- Emergency change — IC အတည်ပြု၊ နောက်ပိုင်း PR ဖြင့် မှတ်တမ်း။

## 19.8 Postmortem

၅ ရက်အတွင်း။ Blameless။ အပိုင်းများ — timeline (UTC)၊ အကျိုးသက်ရောက်မှု၊ root cause၊ ဘာကောင်းခဲ့၊ ဘာမကောင်း၊ action item (owner + ရက်စွဲ)။ Action item တိုင်းတွင် ticket နှင့် regression test။

## 19.9 ဆက်သွယ်ရေး ပုံစံ

**Status page** — Investigating / Identified / Monitoring / Resolved။ ဘာသာ နှစ်မျိုး။ အတွင်းအချက် (root cause အသေးစိတ်၊ လူအမည်) မပါရ။

**Incident update ပုံစံ။**

```text
[SEV2] Chat delivery delay
Status: Monitoring
Impact: Some users see delayed messages (up to 5 min).
Started: 2026-12-16 03:40 UTC
Update: Worker backlog cleared; monitoring 30 min.
Next update: 04:30 UTC
```

## 19.10 Game day

သုံးလတစ်ကြိမ်။ Scenario တစ်ခု —

1. DB primary ကို ရပ် (staging)။
2. Restore ကို အချိန်တိုင်။
3. On-call က runbook အတိုင်း လုပ်။
4. ပြီးလျှင် runbook ကို မွမ်းမံ။

ရလဒ်ကို `evidence/gameday-<date>.md`။

## 19.11 Command cheat sheet

```bash
# status
systemctl status nexus-bff@blue nexus-bff@green nexus-worker
cat /opt/nexus/state/active-bff-slot
curl -fsS https://api.nexus.mm/readyz

# logs
journalctl -u nexus-bff@blue -n 200 --no-pager
journalctl -u nexus-worker -f

# db
psql "$NEXUS_DB_DSN" -c "select version, dirty from schema_migrations;"
psql "$NEXUS_DB_DSN" -f /opt/nexus/tools/sql/reconcile.sql

# outbox
psql "$NEXUS_DB_DSN" -c "select count(*), min(created_at) from ops.outbox where processed_at is null;"

# redis
redis-cli -s /run/redis/redis.sock ping

# deploy / rollback
/opt/nexus/tools/deploy.sh <sha>
/opt/nexus/tools/rollback.sh

# backup
pgbackrest --stanza=nexus check
pgbackrest --stanza=nexus info
```

## 19.12 Ops DoD

- [ ] SLO ၈ ခု dashboard တွင်။
- [ ] Alert A01–A30 တွင် runbook link။
- [ ] On-call rotation + escalation စာဖြင့်။
- [ ] Runbook RB-01..RB-24 ရေးပြီး။
- [ ] Restore drill pass။
- [ ] Game day ၁ ကြိမ်။
- [ ] Postmortem template။
- [ ] Status page ဖွင့်နိုင်။
- [ ] Maintenance calendar။
- [ ] Cheat sheet ကို on-call လက်ထဲ။

---

# အပိုင်း ၂၀ — နောက်ဆက်တွဲများ

## 20.1 မူရင်း Part → ဤစာတမ်း အပိုင်း မြေပုံ

| မူရင်း | ခေါင်းစဉ် | ဤစာတမ်း |
|---|---|---|
| 00-INDEX | အညွှန်း | အပိုင်း ၀ |
| 01-PRODUCT-ARCHITECTURE | ထုတ်ကုန်၊ architecture၊ ဆုံးဖြတ်ချက် | ၁၊ ၂၊ ၅ |
| 02-DEVELOPMENT | dev workflow၊ tooling | ၁၈ |
| 03-DATABASE | schema၊ RLS၊ migration | ၆ |
| 04-BACKEND | service၊ domain logic | ၈ |
| 05-API-CONTRACT | GraphQL schema၊ error | ၇ |
| 06-FLUTTER-APP | mobile | ၉ |
| 07-SUPER-DASHBOARD | admin | ၁၀ |
| 08-SECURITY-PRIVACY | လုံခြုံရေး၊ T&S | ၁၁ |
| 09-INFRASTRUCTURE-CICD | infra၊ CI၊ deploy | ၁၂ |
| 10-OPERATIONS-RUNBOOKS | SLO၊ runbook | ၁၉ |
| 11-MONETIZATION-LEDGER | ငွေ | ၁၃ |
| 12-ANALYTICS-GROWTH | analytics | ၁၄ |
| 13-QA-RELEASE-GATES | QA၊ gate | ၁၅ |
| 14-APP-STORE-LAUNCH | store | ၁၆ |
| 15-LAUNCH-POSTLAUNCH | launch | ၁၇ |

## 20.2 Conflict register [PROPOSED]

မူရင်း စာတမ်းများအတွင်း တွေ့ရသော ကွဲလွဲမှုများ။ ဤဇယားသည် **guide-local register** ဖြစ်ပြီး canonical register (`rules/OWNER-DECISIONS.md`) မဟုတ်ပါ။ `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ်သဖြင့် ယခု ဇယားတွင် canonical state (`APPROVED`/`PROPOSED`/`OPEN`/`PENDING`/`[GAP]`) သာ သုံးထားသည်။ 2026-12-16 `[RATIFIED]` အဆိုများကို `OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15 အထိ) တွင် မတွေ့ရသောကြောင့် `PROPOSED — owner decision not recorded` အဖြစ်သာ မှတ်ထားသည် (`GOV-02`၊ `GOV-04`၊ `GOV-09`)။

| ID | ကွဲလွဲမှု | မူရင်း တွေ့ရှိရာ | ဤစာတမ်းတွင် သုံးသည့် တန်ဖိုး | အခြေအနေ |
|---|---|---|---|---|
| C-01 | Boost သက်တမ်း — ၂၄ နာရီ vs ၃ ရက် | Part 04 §7.3 ကုဒ်တွင် `interval '24 hours'`၊ Part 11 တွင် ၃ ရက် | **၂၄ နာရီ / ၅၀ PTS** — guide proposal သာ | `PROPOSED` — owner decision not recorded; v1 out of scope (`RD-027`: boosts) |
| C-02 | Business composer ငွေဝယ်ခြင်း | Part 06 L287 တွင် "Contact Nexus" သာ၊ in-app buy မရှိ | ကွဲလွဲမှု **မရှိ**။ သို့သော် canonical store payments `[O]-07`/`RD-021` = **`OPEN`**; 2026-12-16 `D-021=B` သည် register တွင် မရှိ — `PROPOSED`; G8/store submission ပိတ်; ဝယ်ယူမှု UI မရ | `OPEN` — canonical `[O]-07`/`RD-021` |
| C-03 | Dashboard stack | Part 07 §1 နှင့် 00-INDEX L83 — React 18 + TS + Vite သာ | **CONFLICT** — canonical `[O]-01` (2026-12-15, `RD-025`) = Go + GraphQL BFF + **Flutter Web dashboard** + GCP KMS; React 18 + TS + Vite သည် `PROPOSED` Part 07 proposal သာ | `[O]-01` APPROVED — guide proposal ကို လိုက်နာ |
| C-04 | D-022 ရှိမရှိ | မူရင်း စာတမ်း အားလုံးတွင် D-022 မရှိ (D-001..D-021 သာ) | D-022 ကို မရည်ညွှန်း | `PROPOSED` — local note; canonical record မရှိ |
| C-05 | Tier tab အရေအတွက် | Part 01 L47 နှင့် Part 06 §5.1 — tier အလိုက် ၃/၄ ဟု နှစ်ခုလုံး တူ | Free ၃၊ Business ၄ *(business tier သည် v1 out of scope `RD-027`)* | `PROPOSED` — local note; canonical record မရှိ |
| C-06 | Verification သက်တမ်း | Part 11 L21/L118 "one-time … no renewal in v1"၊ schema တွင် `verified_at` သာ | **တစ်ကြိမ် ၁၀,၀၀၀ MMK** — မပြောင်း | `PROPOSED` — owner decision not recorded; v1 out of scope (`RD-027`) |
| C-07 | Points သက်တမ်း | Part 11 L23 တွင် "expiry policy" သာ၊ ကာလ မပါ | **ချေးသွင်းရက်မှ ၁၂ လ**၊ ၃၀/၇ ရက် အလို အသိပေး၊ ledger posting ဖြင့် breakage (R-19) | `PROPOSED` — owner decision not recorded; points v1 out of scope (`RD-027`) |
| C-08 | `pointsPerTenthKm` config vs hardcode | Part 05 L362 `AppConfig` field၊ Part 04 §config၊ Part 09 L886 smoke က တန်ဖိုး 1 စစ်ခြင်းသာ | Config value | `PROPOSED` — local note; canonical record မရှိ; points v1 out of scope (`RD-027`) |
| C-09 | Chat delivery p95 — 2s vs 3s | NFR-04 တွင် ≤2s၊ Part 10 SLO တွင် <3s | **≤3 စက္ကန့်** — guide proposal သာ | `PROPOSED` — owner decision not recorded |
| C-10 | RPO — **≤5 မိနစ် vs ≤15 မိနစ်** | NFR-07 တွင် ≤5m (WAL archiving)၊ **Part 13 G7 gate တွင် "DR drill RPO 15m"**၊ Part 09 config တွင် `archive_timeout = 60`၊ Part 03 တွင် "continuous" | **RPO ≤5 မိနစ်** — `[O]-10` target (2026-12-15); target သာ၊ measurement မဟုတ် (`PERF-15`) | `APPROVED` — `[O]-10` (2026-12-15, `RD-025`) |
| C-11 | RTO — **၆၀ မိနစ် vs ၂ နာရီ** | NFR-08 မူလ ≤60m၊ Part 13 G7 တွင် 2h (Part 09 တွင် RTO မရှိ) | **RTO ≤60 မိနစ်** — `[O]-10` target (2026-12-15); guide ၏ ≤120 မိနစ် (2026-12-16) သည် register တွင် မရှိ — `PROPOSED` | `APPROVED` — `[O]-10` (target only; `PERF-15`) |
| C-12 | P1 moderation SLA | NFR-10 တွင် ≤4h (လူ)၊ Part 13 B5/Part 15 တွင် quarantine ≤30min (auto) | **auto ≤၃၀ မိနစ် + လူ ≤၄ နာရီ** | `PROPOSED` — owner decision not recorded |
| C-13 | Cold start | Part 06 §13 တွင် မက်ထရစ် နှစ်ခု (first frame ≤1.5s၊ cached feed ≤2.5s) | နှစ်ခုလုံး (`[O]-10` targets နှင့် ကိုက်) | `PROPOSED` — local note; `[O]-10` target များသာ |
| C-14 | Feed p95 | NFR-02 feed ≤300ms (server)၊ Part 10 non-media <400ms၊ alert >600ms | **feed 300ms ထိန်း** (`[O]-10` target p95 ≤300 ms)၊ alert 400ms (2026-12-16) သည် register တွင် မရှိ — `PROPOSED` | `APPROVED` — `[O]-10` target; alert `PROPOSED` |
| C-15 | Staged rollout အဆင့် | Part 13 L428 (ရှေးက ၃ ဆင့်)၊ Part 14 L181 `5% → 25% → 50% → 100%` | **လေးဆင့် (50% ပါ)** — `PROPOSED` သာ | `PROPOSED` — owner decision not recorded; `05` §10: rollout percentages/windows ကို owner က release plan တွင် ဆုံးဖြတ်; `RD-037` gate နာမည် "Staged rollout" |
| C-16 | Migration 012 အမည် | Part 03 L77 `012_ops_foundation.sql`၊ Part 02 §7 (ရှေးက `012_identity_core.sql`) | **`012_ops_foundation.sql`** — Part 03 အတိုင်း | `PROPOSED` — owner decision not recorded (local proposal) |

ဤဇယား၏ authority သည် `rules/RULES.md` §8 (change control) နှင့် `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`) ဖြစ်သည်။ `GOV-04` အရ agent သည် `PROPOSED` ကို `APPROVED` သို့ မိမိကိုယ်တိုင် မမြှင့်နိုင်ပါ။ 2026-12-16 အဆိုများကို authority ဖြစ်လာစေရန် owner က `GOV-02` record အသစ်ဖြင့် (`RD-044` စသည်) မှတ်တမ်းတင်ရမည်။ `rules/NEXUS-RULES-v1.0.md` တွင် ထပ်မံ ကိုးကားထားသော်လည်း ၎င်းသည် non-normative appendix သာ (`[H]` archive အကြံပြု)။

### C-09 → C-14 နှင့် 2026-12-16 အဆိုများ — canonical အခြေအနေ

NFR ဇယား (Part 01) နှင့် အသေးစိတ် Part များ (06၊ 10၊ 13၊ 15) ၏ တန်ဖိုး မကိုက်မှုများကို guide ရေးသူက ၂၀၂၆-၁၂-၁၆ တွင် `[RATIFIED]`/`[CLOSED]` ဟု မှတ်ခဲ့သည်။ သို့သော် canonical register (`OWNER-DECISIONS.md`၊ `RD-043` 2026-12-15 အထိ) တွင် ထိုအဆိုများ မရှိပါ။ ထို့ကြောင့် —

- **`APPROVED` (canonical ID ရှိ):** `[O]-01` stack; `[O]-07`/`RD-021` store payments `OPEN`; `[O]-08` Nearby + `RD-029`/`RD-031`–`RD-035`; `[O]-09` session + `RD-036`; `[O]-10` NFR/RPO/RTO **targets**; `RD-027` scope; `RD-028` no OTP; `RD-030` App Attest + Play Integrity; `RD-037` gate names ၆ ခု; `RD-043` retention matrix v2။
- **`PROPOSED` (owner decision not recorded):** `D-021=B` (2026-12-16) နှင့် C-01၊ C-06၊ C-07၊ C-09၊ C-11 (≤120 မိနစ်)၊ C-12၊ C-14 (alert 400ms)၊ C-15၊ C-16။
- **လက်ရှိ blocker များ:** store payments `OPEN` (`[O]-07`/`RD-021` — G8/store submission ပိတ်၊ ဝယ်ယူမှု UI မရ); canonical `O-11` `applicationId` `PENDING` (`APK-02` — Play Console app ဖန်တီးခြင်း/APK-AAB upload ပိတ်); `O-17`/`LEG-01`–`LEG-03` counsel `PENDING` (၃ နှစ် tier မတည်ဆောက်ရ); `T-21`…`T-35` `[GAP]`။

### ID အစုံ မှတ်ချက်

| အချက် | အခြေအနေ |
|---|---|
| `RB-21`၊ `RB-22` | မူရင်းတွင် **မရှိ**။ RB-01..20၊ RB-23၊ RB-24 သာ။ ကွက်လပ်ကို ဖြည့်ရန် မကြိုးစားရ။ |
| `N-01..N-10` | ဤစုစည်းမှု ကိုယ်တိုင် ဖွဲ့ထားသည်။ **မူရင်း ID မဟုတ်။** ယခု အပိုင်း ၃.၁ တွင် မူရင်း ID များဖြင့်သာ ကိုးကားသည်။ |
| `S-01..S-08` | ဤစုစည်းမှု ပေးသည်။ |
| `R-01..R-19` | ဤစုစည်းမှု ပေးသည်။ မူရင်း ID နှင့် တိုက်မရ။ |

## 20.3 ဖွင့်လက်ကျန်များ (Open items)

> **ID သတိ။** Canonical `O-xx` (ဥပမာ canonical `O-11` = `applicationId` `PENDING`၊ `APK-02` ဖြင့် Play Console app ဖန်တီးခြင်း/APK-AAB upload ပိတ်) နှင့် `RD-xxx`/`[O]-xx` တို့သည် `rules/OWNER-DECISIONS.md` မှ ဖြစ်သည်။ အောက်ပါ guide-local open item များကို ရှေးဟောင်း `O-01`…`O-11` အစား **`G-O01`…`G-O11`** ဟု ပြောင်းသုံးထားသည် — canonical ID များနှင့် မရောရ။

| ID | အကြောင်းအရာ | ဘယ်သူ ပိတ်မည် | အခြေအနေ |
|---|---|---|---|
| `[O]-07` / `RD-021` | **Store payments** (canonical) | Owner (`GOV-02` record; `GOV-10`) | **`OPEN`** — G8/store submission ပိတ်; ဝယ်ယူမှု UI မရ; 2026-12-16 `D-021=B` သည် unrecorded `PROPOSED` |
| canonical `O-11` | `applicationId` (canonical) | Owner + Play Console setup | **`PENDING`** — `APK-02` အရ ဆုံးဖြတ်ချက်မချမီ Play Console app ဖန်တီးခြင်း/APK-AAB upload မရ |
| canonical `O-17` / `LEG-01`–`LEG-03` | Retention legal caveat — ၃ နှစ် tier | counsel | **`PENDING`** — counsel စာဖြင့် ထင်မြင်ချက် မရမချင်း ၃ နှစ် tier မတည်ဆောက်ရ (`RD-043`) |
| `T-21`…`T-35` | Canonical tests | Eng | **`[GAP]`** — `REL-14`; `T-1`…`T-20` သာ authoritative; တီထွင်မရ |
| `G-O01` | D-021 ငွေပေးချေမှု | — | **ပိတ်မထား** — canonical `[O]-07`/`RD-021` `OPEN` ကိုကြ; `G-O01` ကို "ပိတ်ပြီး" ဟု မမှတ်ရ |
| `G-O02` | C-01 boost သက်တမ်း | Product | `PROPOSED`; v1 out of scope (`RD-027`: boosts) |
| `G-O03` | C-04 D-022 ရှိမရှိ | Owner | `PROPOSED` (local note) |
| `G-O04` | Township dataset အတည်ပြု | Product | `PROPOSED` (open) |
| `G-O05` | Myanmar font subsetting (APK size) | Eng | `PROPOSED` (open) |
| `G-O06` | Dating age verification vendor (Phase 2) | Product + T&S | `PROPOSED` (open) |
| `G-O07` | PSP adapter provider ရွေးချယ်မှု | Owner + Finance | `PROPOSED` — store payments `OPEN` (`[O]-07`/`RD-021`) ကိုကြ; points v1 out of scope (`RD-027`) |
| `G-O08` | မြန်မာ ဥပဒေ privacy/ငွေ လိုအပ်ချက် | counsel | `PROPOSED` (open; `O-17`/`LEG-*` counsel `PENDING` နှင့် ဆက်စပ်) |
| `G-O11` | Guide-local — `PROPOSED` D-021=B (2026-12-16) အတွက် counsel စာဖြင့် အတည်ပြုချက် (listing copy၊ review notes၊ anti-steering) | Owner + counsel (G8 မတိုင်မီ) | `PROPOSED` သာ — store payments သည် canonical `OPEN` (`[O]-07`/`RD-021`) |

## 20.4 ဝေါဟာရ အနှစ်ချုပ်

| ဝေါဟာရ | အဓိပ္ပာယ် |
|---|---|
| Tier | Free / Business အဆင့် |
| Points (PTS) | အတွင်း သုံးသည့် credit၊ refund မရ |
| Reach | business post ၏ အကွာအဝေး (tenths of km) |
| Boost | ပို့စ်ကို ထိပ်တင်သည့် ဝန်ဆောင်မှု |
| Township | မြို့နယ် — GPS မဟုတ်၊ user ရွေး |
| Gate | ရှေ့ဆက်ရန် လိုအပ်သော အထောက်အထား အစု |
| Evidence | SHA + CI URL + artifact ပါသော မှတ်တမ်း |
| Outbox | DB မှ event ကို async ပို့သည့် pattern |
| SLO | ဝန်ဆောင်မှု အဆင့် ရည်မှန်းချက် |
| RTO / RPO | ပြန်လည်ထူထောင်ချိန် / ဒေတာ ဆုံးရှုံးခွင့် |
| Blue/green | slot နှစ်ခုဖြင့် ချောမွေ့ deploy |
| Expand-only | column/table ထပ်သာ၊ မဖျက် — rollback အတွက် |

## 20.5 ဤစာတမ်းကို မည်သို့ သုံးမည်

1. **စတင်ရန်** — အပိုင်း ၁၈ (Day-0 Guild) ကို ဖတ်၊ ၁၂ ချက် လုပ်။
2. **တည်ဆောက်ရန်** — အပိုင်း ၅–၈ (architecture → DB → API → backend) အစဉ်လိုက်။
3. **Client** — အပိုင်း ၉၊ ၁၀။
4. **လုံခြုံရေး** — အပိုင်း ၁၁ ကို တစ်ခါတည်း ဖတ်၊ နောက်မှ မထားရ။
5. **ငွေ** — အပိုင်း ၁၃ ကို schema မတိုင်မီ ဖတ်။
6. **လွှင့်တင်ရန်** — ၁၅ (gate) → ၁၆ (store) → ၁၇ (launch)။
7. **လည်ပတ်ရန်** — ၁၉။

## 20.6 နိဂုံး

ဤစာတမ်းသည် မူရင်း Part ၁၆ ခုကို ပေါင်းစည်းထားသည်။ မူရင်း တန်ဖိုးများ (ဈေးနှုန်း၊ port၊ SLO၊ gate၊ runbook ID၊ schema အမည်) ကို မပြောင်းလဲဘဲ ထိန်းထားသည် — သို့သော် **v1.3.1 (canonical-aligned, 2026-12-16)** တွင် canonical rules (`rules/RULES.md` §3 အလွှာ ၁–၃ နှင့် `rules/OWNER-DECISIONS.md` `RD-025`…`RD-043`) နှင့် ကိုက်ညီအောင် ပြင်ဆင်ထားပြီး ဤစာတမ်းကို အလွှာ ၄ (`PROPOSED` technical guide proposal) အဖြစ် သတ်မှတ်သည်။ ကွဲလွဲမှု တွေ့ရှိသည့်အခါ ဖျောက်မထားဘဲ **conflict register** တွင် မှတ်တမ်းတင်ပြီး canonical state (`APPROVED`/`PROPOSED`/`OPEN`/`PENDING`/`[GAP]`) ဖြင့် သတ်မှတ်သည်။

ထုတ်လုပ်မှု အဆင့် ရောက်ရန် အဓိက မှာ ကုဒ် မဟုတ်။ **ဆုံးဖြတ်ချက် တစ်ခုစီတွင် အထောက်အထား ရှိခြင်း** ဖြစ်သည်။ အပိုင်း ၁၈ ၏ ၁၀ ချက် ပြည့်လျှင် ဤပရောဂျက်သည် production guild ဖြစ်သည်။
