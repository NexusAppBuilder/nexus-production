# NEXUS — Master Execution Roadmap (v1)

**ရက်စွဲ:** 2026-12-15 · **အခြေခံ:** Rev D (§1–§22) · `NEXUS-RETENTION-MATRIX.md` v2 · `NEXUS-VPNFREE-TEST-PROTOCOL.md` · R2 guide `00`–`16` · `rules/00`–`06`
**သဘာဝ:** Execution plan — governance decision အသစ် မဟုတ်။
**အနှစ်ချုပ်:** လက်ရှိ = **Stage 1 (Prototype/Spec) အတည်ပြုဆဲ**။ Code မရေးခင် Stage 1→2→3 ကို ပြီးရမည်။ VPN-free test = **Stage 5** မှာသာ။

---

## ၁။ အဆင့် ၆ ဆင့် (Stage Model)

| Stage | အမည် | လက်ရှိ | Gate |
|---|---|---|---|
| **1** | Prototype / Spec အတည်ပြုစစ်ဆေး | 🔶 ဆဲ | `G1` |
| **2** | Architecture & Technical Design | ⬜ မစရသေး | `G2` |
| **3** | Implementation Preparation | ⬜ မစရသေး | `G3` |
| **4** | **Code Implementation** | ⛔ ခွင့်ပြုချက် မရသေး | `G4` |
| **5** | Integration & Testing | ⬜ — VPN-free test ဒီမှာ | `G5` |
| **6** | Production Readiness | ⬜ | `G6` |

**အထွက်အချက်:** Stage တစ်ခုဟာ exit criteria မပြည့်ရင် နောက်တစ်ခု မစရ။

---

## ၂။ Stage 1 — Prototype / Spec အတည်ပြု (`G1`)

| ID | လုပ်ရမည့်အရာ | ဘယ်သူ | ပြီးကြောင်း သက်သေ |
|---|---|---|---|
| `S1-01` | Owner ဆုံးဖြတ်ချက် ပိတ်ရ — `O-6` (billing/store payments) · `O-11` (applicationId) · `O-1` (grace) · `O-5` (Nearby ကျန် ၄ ချက်) | သင် | ဆုံးဖြတ်ချက် ရက်စွဲပါ |
| `S1-02` | `[P]-O13` cooldown `COOL-01…08` အတည်ပြု (အတည်ပြုရင် `O-3` ပိတ်) | သင် | `[O]` သို့ ပြောင်း |
| `S1-03` | Rev D ကို repo canonical အဖြစ် သတ်မှတ် (C.* ဖျက်) | သင့်ခွင့်ပြုချက် | commit hash |
| `S1-04` | v16 prototype ကို spec နှင့် တိုက်စစ် — demo ကိန်းများ (cooldown toast, `MIG_HOURS`) သည် rule မဟုတ်ကြောင်း သေချာ | ကျွန်တော် + သင် | စစ်ဆေးမှတ်တမ်း |
| `S1-05` | 08-SECURITY-PRIVACY §10.1/§10.3 ကို repo ထဲမှ ပြန်စစ် (`FIN-01` ၅ နှစ် · `LEG-06` legal hold · audit ၂၄ လ) | ကျွန်တော် (read-only) | ကိုးကား လိုင်းနံပါတ် |
| `S1-06` | `O-7` — T-21…T-35 မူရင်းရှာရန် (မရရင် `[GAP]` အတိုင်း ဆက်) | သင် / ကျွန်တော် | ရလဒ် |
| `S1-07` | `LEG-03` (`LEG-W1`) + `LEG-01…05` — written legal opinion | ရှေ့နေ (`O-17`) | opinion စာ |

**`G1` Exit:** `S1-01`/`S1-02` ပိတ် **+** `S1-03` commit **+** ကျန် item များသည် `[Q]`/`[GAP]` အဖြစ် ရှင်းလင်းစွာ မှတ်ထား (blocker မဟုတ်)။

> **မှတ်ချက်:** `S1-07` (ဥပဒေ) ကို `G1` မှာ မထိန်းရ — Stage 2/3 နှင့် တွဲလုပ်၊ launch (`G6`) ကိုသာ ပိတ်သည်။

---

## ၃။ Stage 2 — Architecture & Technical Design (`G2`)

| ID | လုပ်ရမည့်အရာ | အခြေခံ ရှိပြီးသား |
|---|---|---|
| `S2-01` | **System architecture** — App · Backend · DB · API · CDN/R2 (တစ်ခုတည်း diagram) | R2 `01-PRODUCT-ARCHITECTURE`, `02-DEVELOPMENT`, `04-BACKEND` |
| `S2-02` | **Data model** — ဇယား ၇ ခု (Session, Device binding, Cooldown, …) + migration မူဝါဒ | Rev D §4/§2.2 · R2 `03-DATABASE` |
| `S2-03` | **API contract** — endpoint, error code, rate limit; **OTP/SMS endpoint မရှိ** (`INV-01`) | R2 `05-API-CONTRACT` |
| `S2-04` | **Infra & hosting** — Singapore `asia-southeast1` (`[O]-11`), single-VPS + blue/green, RPO 5/RTO 60, backup ≤35 | `[O]-10` §16 · R2 `09` |
| `S2-05` | **Security design** — KMS · Play Integrity + App Attest (risk signal) · IP HMAC ၃၀ ရက် · audit ၂၄ လ | `[O]-04`, `[O]-05`, `[O]-12` · R2 `08` |
| `S2-06` | **Deletion & purge design** — T0 / T0+30 job · backup ≤T0+35 · tombstone · verifier · `FIN-01`/`LEG-06` ချိတ်ဆက် | `RD-043` · Matrix v2 |
| `S2-07` | **Naming** — `applicationId`/bundle ID (upload မတိုင်မီ) | `O-11` |
| `S2-08` | **R2 `00`–`16` ကို လက်ခံ/ပယ်** — တစ်ဖိုင်ချင်း disposition | Rev D Appendix B |

**`G2` Exit:** architecture စာရွက် ၁ စောင် (သို့) ဖိုင် ၄ ခု အတည်ပြု **+** data model & API contract freeze **+** `applicationId` ရ **+** security/deletion design စစ်ပြီး။

---

## ၄။ Stage 3 — Implementation Preparation (`G3`)

| ID | လုပ်ရမည့်အရာ | ရလဒ် |
|---|---|---|
| `S3-01` | Work breakdown — feature → task → estimate | Development task list |
| `S3-02` | Dependencies — package, SDK, GCP project, domain, R2/CDN, store account | Dependency register |
| `S3-03` | Acceptance criteria — feature တစ်ခုချင်း DoD (Rev D §17 test baseline နှင့် ချိတ်) | DoD |
| `S3-04` | Verification plan — unit · integration · device matrix (Android+iOS) · e2e | Test plan |
| `S3-05` | Environment & secrets — dev/staging/prod, `.env`, KMS | Env checklist |
| `S3-06` | Repo rules — branch, commit, PR, `rules/00`–`06` | အတည်ပြု |
| `S3-07` | **VPN-free protocol** ကို "Future Testing Preparation" အဖြစ် `docs/` ချိတ် (Stage 5 အထိ မစမ်းရ) | ဖိုင် link |

**`G3` Exit:** task list + DoD + test plan + env ပြီး **+ Owner ရဲ့ Code စတင်ခွင့်ပြုချက် (`G4` gate)**။

---

## ၅။ Stage 4 — Code Implementation (`G4` မှ စ)

| ID | လုပ်ရမည့်အရာ |
|---|---|
| `S4-00` | **`G4` — Owner ၏ တိကျသော ခွင့်ပြုချက်** (ရက်စွဲ + scope) |
| `S4-01` | Backend — auth/session · profile · nearby · premium · moderation |
| `S4-02` | Database + migration + retention job (T0 / T0+30 / T0+35) |
| `S4-03` | Flutter app — Android first, iOS နောက် |
| `S4-04` | Admin / super dashboard |
| `S4-05` | CDN / R2 media pipeline |
| `S4-06` | Observability — metric §16, audit log |
| **ဥပဒေ** | `LEG-03`/`LEG-W1` ရလာလျှင် 3-year tier ပြန်သုံးသပ် — **မရမချင်း မဆောက်ရ** |

---

## ၆။ Stage 5 — Integration & Testing (`G5`) — VPN-free ဒီမှာ

| Trigger | ဘယ်အချိန် |
|---|---|
| `<API_HOST>` | `S2-03` API contract ပြီး → staging host ရ |
| `<CDN_HOST>` | `S4-05` CDN/R2 တည်ဆောက်ပြီး |
| `N1`–`N6` စမ်းသပ် | app + backend ချိတ်ဆက်ပြီး (`S5-01` ပြီး) |
| **VPN-free PASS** | Evidence ရမှသာ — ကြိုတင် မရေးရ |

| ID | လုပ်ရမည့်အရာ |
|---|---|
| `S5-01` | Integration test — API ↔ app |
| `S5-02` | Device matrix — Android ၂ / iOS ၁ |
| `S5-03` | **VPN-free run** — `NEXUS-VPNFREE-TEST-PROTOCOL.md` အတိုင်း N1–N6 |
| `S5-04` | Load / p95 · crash-free · upload success (§16) |
| `S5-05` | Deletion drill — T0/T0+30/T0+35 evidence |
| `S5-06` | Security test — auth, replay, attestation signal |

---

## ၇။ Stage 6 — Production Readiness (`G6`)

| ID | လုပ်ရမည့်အရာ |
|---|---|
| `S6-01` | Security review — OWASP, secret scan, pen test (ရွေးချယ်) |
| `S6-02` | Performance — §16 ၁၇ မက်ထရစ် အားလုံး ပြည့် |
| `S6-03` | Store readiness — Data Safety, privacy policy, delete-account URL |
| `S6-04` | Runbooks — incident, backup restore drill (၃၀ ရက်အတွင်း) |
| `S6-05` | Legal sign-off — `LEG-01…05`, `LEG-W1` |
| `S6-06` | **Release (`FROZEN`)** |

---

## ၈။ Gate အနှစ်ချုပ်

| Gate | ဘာလိုမှ ဖြတ်မလဲ | ဆုံးဖြတ်သူ |
|---|---|---|
| `G1` | Owner decision ပိတ် + Rev D commit | သင် |
| `G2` | architecture · data model · API freeze · appId | သင် |
| `G3` | task · DoD · test plan · env | သင် |
| `G4` | **Code စတင် ခွင့်ပြုချက်** | သင် |
| `G5` | integration + VPN-free evidence + deletion drill | Engineering |
| `G6` | security · NFR · store · legal | သင် + ရှေ့နေ |

---

## ၉။ ယခု လုပ်ရမည့် — အစဉ်အတိုင်း ၅ ခု

| # | လုပ်ရမည့်အရာ | ဘယ်သူ |
|---|---|---|
| 1 | `S1-01` — `O-6`, `O-11`, `O-1`, `O-5` ဆုံးဖြတ် | သင် |
| 2 | `S1-02` — `[P]-O13` cooldown အတည်ပြု | သင် |
| 3 | `S1-03` — Rev D ကို repo ထဲ သိမ်း + commit (ခွင့်ပြုချက်) | သင် |
| 4 | `S1-05` — 08 §10.1/§10.3 ကို repo မှ ပြန်စစ် | ကျွန်တော် |
| 5 | `S2-01` — architecture စာရွက် စတင်ရေး | ကျွန်တော် |

**`S1-04`, `S1-05`, `S2-01` ကို ကျွန်တော် ယခု စလုပ်နိုင်သည်** — `S1-01`/`S1-02`/`S1-03` က သင့်ဆီမှ။

---

## ၁၀။ မလုပ်ရ (ကြိုတင် မလုပ်ရ)

| အရာ | ဘာကြောင့် |
|---|---|
| VPN-free test / host ဖြည့်ခြင်း | Stage 5 — app/backend မရှိသေး |
| 3-year retention tier | `RD-043` — ဥပဒေ အထောက်အထား မရှိ |
| T-21…T-35 ဖန်တီးခြင်း | `[GAP]` — `O-7` |
| Code ရေးခြင်း | `G4` — ခွင့်ပြုချက် မရသေး |
| Repo write/commit/push | သင့်ခွင့်ပြုချက် မရသေး |

**အခြေအနေ:** Roadmap v1 — ဤစာရွက်က လုပ်ငန်းစဉ်သာ။ ဆုံးဖြတ်ချက် အသစ် မထုတ်ပါ။
