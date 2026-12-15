# NEXUS — Data Deletion & Retention Matrix (v2, `RD-043`)

**အခြေအနေ:** Owner Decision Approved — `RD-043` (KOMAW / Owner, 2026-12-15)။ ဤ matrix ၏ ကာလများကို အတည်ပြုထားသည်; ၃ နှစ် tier သည် written legal opinion မရမီ `[Q]` အတိုင်း မဆောက်ရ။ Legacy label `[O]-15` သည် owner register ထဲ မရှိပါ — binding decision မှာ `RD-043` ဖြစ်သည်။
**ရည်ရွယ်ချက်:** ① ဖျက်ခံရမည့် ကာလ အတိအကျ ② ရှိပြီးသား သီးခြားသတ်မှတ်ချက် (`FIN-01`, `LEG-06`) ကို **မဖျက်ဘဲ** ကာကွယ် ③ Developer အတွက် Implementation Checklist။
**အခြေခံ:** Rev D §13.1 / §16 / §17 · `08-SECURITY-PRIVACY.md` §10.1, §10.3, `SEC-10` · `D-09`, `D-11`, `D-13` · `INV-11`, `INV-23` · `COOL-02`, `COOL-03`.
**မှတ်ချက်:** ဒီစာရွက်က *governance decision* အသစ် မထုတ်ပါ။ Category အမည်များ (DC-01…DC-13) မပြောင်း။

---

## ၁။ အထက်မှ အောက်သို့ — ကာလ ၃ မျိုး

| ID | သတ်မှတ်ချက် | ကာလ | သဘာဝ |
|---|---|---|---|
| `RD-043` | Personal Data purge | **T0 + 30 ရက်** အတွင်း ပြီးစီး | Owner Decision ✅ |
| `RD-043` | Backup purge | **T0 + 35 ရက်** ထက် နောက်မကျ | Owner Decision ✅ |
| `RD-043` | 3-year tier | **မဆောက်ရ** | `[Q]` — written legal opinion မရမီ |
| `RD-043` | Aggregate (DC-13) | ကာလ မသတ်မှတ်ရ | ဆုံးဖြတ်စရာ မဟုတ် |
| **`FIN-01`** | Financial records (orders, ledger, receipts) | **၅ နှစ်**၊ pseudonymous ID | **သီးခြားသတ်မှတ်ချက်** — 08 §10.1 |
| **`LEG-06`** | Legal hold | **completion ရပ်ဆိုင်း**၊ owner မြင်နိုင် | **သီးခြားသတ်မှတ်ချက်** — 08 §10.1 |

**T0 = Account deletion request အချိန်။** Grace = T0 → T0+30 (cancel လုပ်ခွင့်)။ **နောက်ထပ် ၃၀ ရက် ထပ်မရ**။

---

## ၂။ `LEG-03` နှင့် `FIN-01` / `LEG-06` — မရောထွေးရ

| အချက် | `LEG-03` (3-year) | `FIN-01` (5-year) | `LEG-06` (hold) |
|---|---|---|---|
| မူရင်း | `LEG-03` — ဥပဒေက "၃ နှစ်အထိ" ဆိုသည့် **အပြောအဆို** (အထောက်အထား မပါ) | `08-SECURITY-PRIVACY` §10.1 "Financial records retained 5 years with a pseudonymous ID" + `SEC-10` | `08-SECURITY-PRIVACY` §10.1 "Legal holds block completion and are visible to the owner" |
| အတည်ပြုထားလား | ❌ **မရှိ** — `[Q]`, `LEG-W1` | ✅ **ရှိပြီး** (source ထဲ ရှိ) | ✅ **ရှိပြီး** (source ထဲ ရှိ) |
| ဒါကြောင့် | tier မဆောက်ရ၊ ဒေတာ မသိမ်းရ | **ဖျက်ပစ်လို့ မရ** — ကာလ ၅ နှစ် အတိုင်း | **ဖျက်ပစ်လို့ မရ** — hold လွှတ်သည်အထိ ရပ်ထား |
| ဘယ် category | (ဗလာ) | `DC-07`, `DC-08` + ledger/order | `DC-10` (evidence) + တိုင်ကြားမှု အားလုံး |

> **ဒါကြောင့် "LEG-03 မလိုဘူး" ဆိုတာ `FIN-01`/`LEG-06` ကို ဖျက်တာ မဟုတ်ပါ။** ၃ နှစ် *အသစ်* မဆောက်ရ — ၅ နှစ် *ရှိပြီးသား* ဆက်ရှိ။

---

## ၃။ ဒေတာ Category ၁၃ ခု (ကာလ)

| # | Category | Hot / ကာလ | Backup | ဖျက်ပြီးနောက် |
|---|---|---|---|---|
| `DC-01` | Identity binding | သက်တမ်းတလျှောက် → T0 | ≤ T0+35 | T0 တွင် ဖျက် |
| `DC-02` | Profile (township သာ) | သက်တမ်းတလျှောက် → T0 | ≤ T0+35 | T0 တွင် ဖျက် |
| `DC-03` | Session / token | ၁၅မိ / ၃၀ရက် / ၉၀ရက် | မပါ | T0 တွင် revoke |
| `DC-04` | Device binding + `device_hash` | binding = သက်တမ်း · hash = **၉၀ ရက်** | ≤ T0+35 | hash → aggregate count |
| `DC-05` | Location presence | Redis ၅–၁၀ မိ · PostGIS **၃၀ ရက်** | ≤ T0+35 | T0+30 hard purge |
| `DC-06` | Nearby interaction | **၃၀ ရက်** | ≤ T0+35 | T0+30 |
| `DC-07` | Premium entitlement | သက်တမ်း + ကုန်ပြီး ၉၀ ရက် · **`FIN-01`** | ≤ T0+35 | ၉၀ ရက် (၅ နှစ် မှတ်တမ်း ကျန်) |
| `DC-08` | Store receipt | ကုန်ပြီး ၉၀ ရက် · **`FIN-01`** | ≤ T0+35 | **၅ နှစ်** (pseudonymous ID) |
| `DC-09` | QR transfer token | ၁၂၀ စက္ကန့် | မပါ | ချက်ချင်း ဖျက် |
| `DC-10` | Report evidence | vault **၃၀ ရက်** + appeal ၃၀ · **`LEG-06`** | ≤ T0+35 | legal hold ရှိရင် ရပ်ဆိုင်း |
| `DC-11` | Abuse / cooldown log | **၉၀ ရက်** → aggregate | ≤ T0+35 | aggregate count သာ |
| `DC-12` | Audit log | **၂၄ လ** (08 §10.3) | မပါ | ဖျက် |
| `DC-13` | Aggregate | အကန့်အသတ်မဲ့ | — | PII မပါ |

---

## ၄။ Source မှ တိုက်စစ်တွေ့ရှိချက် — `08-SECURITY-PRIVACY.md`

| အချက် | 08 တွင် ပါသည် | ဒီ matrix နှင့် ညှိပြီး |
|---|---|---|
| `SEC-10` | "removes or anonymizes personal data within 30 days, **except legally retained financial records**" | ✅ T0+30 · `FIN-01` ခြွင်းချက် |
| §10.1 | 30-day grace · cancel anytime before completion | ✅ grace = T0→T0+30 |
| §10.1 | Financial 5 years, pseudonymous ID | ✅ `FIN-01` |
| §10.1 | Legal holds block completion, visible to owner | ✅ `LEG-06` |
| §10.3 | IP hashes 30 ရက် · logs 30 ရက် (security 90) · **audit 24 လ** · reports 12 လ · financial 5 နှစ် | ✅ DC-12 ကို **၁၈၀ ရက် → ၂၄ လ** ပြင်ပြီး (အရင် `[P]`) |
| §10.1 | completion anonymizes; posts/messages → `[deleted]` | ⏳ ကုဒ် အလုပ်ရှာ — Restore/export စာပိုဒ် နှင့် တွဲစစ် |
| Deletion export | signed URL, 7 ရက် | ⏳ Test row အသစ် (သတ်မှတ် ထားသလား စစ်) |

**မှတ်ချက်:** ၁၈၀ ရက် သည် ကျွန်တော် အစပိုင်း ထည့်လိုက်သည့် `[P]` ဖြစ်သည်; source က ၂၄ လ ဟု တိတိကျကျ ပြောသည် → source ကို လိုက်。

---

## ၅။ Developer Implementation Checklist (ဗလာ — ဖြည့်ရန်)

| Category | Table / Column | Storage (R2 · Redis · backup) | Trigger | Purge Job | Backup Purge ≤T0+35 | Evidence |
|---|---|---|---|---|---|---|
| `DC-01` | | | | | | |
| `DC-02` | | | | | | |
| `DC-03` | | | | | | |
| `DC-04` | | | | | | |
| `DC-05` | | | | | | |
| `DC-06` | | | | | | |
| `DC-07` | | | | | | |
| `DC-08` | | | | | | |
| `DC-09` | | | | | | |
| `DC-10` | | | | | | |
| `DC-11` | | | | | | |
| `DC-12` | | | | | | |
| `DC-13` | | | | | | |
| **`FIN-01`** | | | | *(ဖျက်ရမည် မဟုတ် — ၅ နှစ်)* | | |
| **`LEG-06`** | | | | *(hold ရှိလျှင် ရပ်ဆိုင်း)* | | |

---

## ၆။ ချိန်းဆင့် စစ်ဆေးစရာ

| # | စစ်ရမည့်အချက် | အောက်ခံ |
|---|---|---|
| 1 | T0 → purge ပြီးစီး ≤30 ရက် (job audit) | §16 metric |
| 2 | backup မှ ဖျက်မှု ≤T0+35 | §16 metric အသစ် |
| 3 | `DC-08` receipt ၅ နှစ် ကျန်ကြောင်း (ဖျက်မနေကြောင်း) | `FIN-01` |
| 4 | legal hold ရှိလျှင် completion မဖြစ်ကြောင်း + owner မြင်နိုင်ကြောင်း | `LEG-06` |
| 5 | 3-year tier မရှိကြောင်း (ကုဒ်ထဲ `retention_3y` မပါ) | `RD-043` |
| 6 | aggregate တွင် PII မပါကြောင်း | §16 |
