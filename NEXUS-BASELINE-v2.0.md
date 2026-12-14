# NEXUS-BASELINE-v2.0 — Baseline of Record (Rev B — PARTIAL)

**Baseline ID:** `NEXUS-BASELINE-v2.0` · **Revision:** **Rev B (DRAFT — PARTIAL)**
**အခြေခံ:** Owner ကိုယ်တိုင် ပေးထားသော corpus ဖိုင် ၈ ခု + Owner Decisions `[O]` ၇ ခု
**အစားထိုးသည်:** `NEXUS-BASELINE-v1.0.md` (Rev A–E) နှင့် `NEXUS-BASELINE-v2.0.md` (English, ၇၀၇ လိုင်း) — နှစ်ခုလုံး `[H]`
**နေ့စွဲ:** 2026-12-14 · **အခြေအနေ:** **`PARTIAL — Owner Decisions Recorded, Outstanding Inputs Required`**

> **FROZEN မဟုတ်။** `PARTIAL — DRAFT — Not Frozen`။ §15 လက်မှတ်ဇယား မပြည့်မချင်း ဤစာရွက်ကို အတည်ပြုပြီးဟု မကိုးကားရ။ Session TTL၊ NFR၊ Test Scope၊ Legal၊ Host Region၊ applicationId နှင့် Location A1–A3 တို့ မရှင်းလင်းမချင်း §15 ကို လက်မှတ် မထိုးရ။

---

## §0. ဖတ်နည်းနှင့် ID စည်းမျဉ်း

| Prefix | အဓိပ္ပာယ် | ဥပမာ |
|---|---|---|
| `D-01…D-16` | **Owner ဆုံးဖြတ်ချက်** (Building Documents အပိုင်း ၀) | `D-03` logout = session သာ |
| `RD-xx` | ယခင် recorded decisions (R2 corpus `D-001…D-024`) — အများစု `[H]` | `RD-001` Go |
| `[O]` | **Owner Decision — DECIDED** (Owner ကိုယ်တိုင် အတည်ပြုပြီး) | `[O]-01` Go + GraphQL BFF + Flutter Web + GCP KMS |
| `[P]` | **Proposal** — မူရင်း corpus တွင် မပါ၊ အတည်ပြုရန် လို — **Ratified မဟုတ်** | `[P]` refresh TTL ၃၀ ရက် |
| `[Q]` | **Open Question** — Owner/Legal/Product ဖြေရန် ကျန် — **Ratified မဟုတ်** | `[Q]` Refresh TTL |
| `[GAP]` | မူရင်းအဓိပ္ပာယ် မရှိ — ဖန်တီး၍ မရ | T-21…T-35 |
| `[H]` | Historical / superseded — ကိုးကားခွင့် မရ | Build Guide v1.0 Draft |
| `INV-xx` | ချိုးဖောက်လို့ မရသော စည်းမျဉ်း (မူရင်းမှ ဆင်းသက်သည်) | `INV-01` phone column မရှိ |
| `UX-xx` | အတည်ပြုပြီး UX စည်းမျဉ်း | `UX-03` carousel |
| `C-xx` | ကွဲလွဲမှု — `OPEN` / `DECIDED` / `PARTIAL` | `C-01` stack |
| `O-xx` | ပွင့်နေသော မေးခွန်း (`[Q]`) | `O-4` legal |

### §0.1 အခွင့်အာဏာ အဆင့်

1. **ဤစာရွက်** — Owner လက်မှတ်ပြီးမှ။ လက်မှတ်မပြီးမချင်း `PARTIAL — DRAFT — Not Frozen`။
2. **Owner corpus** — အောက်ပါအစီအစဥ်ဖြင့်:
   - `Nexus Identity v1.2` — **base** (device၊ provider၊ session၊ logout/resume၊ delete/cooldown၊ abuse၊ T-1…T-20)
   - `Detailed Technical Summary` — **v1.2 base + v1.3 addendum**။ **v1.3 addendum သည် QR Phone Transfer၊ Premium နှင့် Guest အကောင့် စည်းမျဉ်းအတွက် အုပ်ချုပ်**သည်။ တစ်ခုတည်းကို မဖတ်ရ၊ နှစ်ခုတွဲဖတ်ရ။
   - `ဆုံးဖြတ်ချက် အတည်ပြုချက်` — image/feed UX (အတည်ပြု)
   - `Abuse Logging & Offline-First` — logging နှင့် offline (အတည်ပြု)
   - `Location / Nearby` — location မူဝါဒ A1–A3 (design level)
   - `Building Documents v1.0` — D-01…D-16၊ navigation၊ lifecycle (အတည်ပြု)၊ **tech stack အပိုင်း မပါ**
   - `[H]`: `Master Engineering Instructions`၊ `Build Guide v1.0 Draft`
3. **R2 numbered corpus** — နည်းပညာ အဆိုပြုချက်။ Owner corpus နှင့် ကွဲလျှင် Owner corpus က အနိုင်ရ။
4. **ကုဒ်** — သက်သေ (evidence) သာ။

---

## §1. Corpus အခြေအနေ

| ဖိုင် | အဆင့် | မှတ်ချက် |
|---|---|---|
| `Nexus Identity v1.2` | **Authoritative (base)** | T-1…T-20 ပါ၊ O-1…O-3 ပွင့် |
| `Detailed Technical Summary` | **Authoritative (base + v1.3)** | ၁၅ rules၊ QR၊ Premium၊ Guest။ **T-21…T-35 `[GAP]`** |
| `Building Documents v1.0` | **အစိတ်အပိုင်းသာ** | UX/nav/lifecycle/D-01…D-16 အတည်၊ **NestJS/AWS အပိုင်း `[H]`** |
| `Location / Nearby` | **Authoritative (design)** | A1–A3၊ geohash-7၊ O-1…O-7 |
| `Abuse & Offline-First` | **Authoritative** | device hash သာ၊ 90d၊ Drift + outbox |
| `ဆုံးဖြတ်ချက် အတည်ပြုချက်` | **Authoritative (UX)** | image layout |
| `Master Engineering Instructions` | **`[H]`** | source priority တွင် code ကို #1 ထား — ကိုယ်ပိုင် hierarchy နှင့် မကိုက် |
| `Build Guide v1.0 (Draft)` | **`[H]`** | Phone OTP must-have |
| `NEXUS-BASELINE-v1.0.md` (731) | **`[H]`** | worktree ဟောင်း ၃ ခုကို anchor ပြု |
| `NEXUS-BASELINE-v2.0.md` (English, 707) | **`[H]`** | phone column ခွင့်ပြု၊ HMAC scheme အစားထိုး၊ test ၁–၂၀ ကို ဖန်တီး — **မကိုးကားရ** |

---

## §1A. Owner Decisions Recorded (`[O]` — DECIDED)

| ID | ကိစ္စ | Owner အတည်ပြုချက် |
|---|---|---|
| `[O]-01` | Stack (`C-01`) | **Go + GraphQL BFF + Flutter Web + GCP KMS** |
| `[O]-02` | Personal Profile Location (`C-02`) | **Township-only** — persistent precise coordinates မသိမ်းဆည်း |
| `[O]-03` | Platform (`C-03`) | **Android + iOS, Global** |
| `[O]-04` | Attestation (`C-06`) | **Risk Signal** (hard gate မဟုတ်) |
| `[O]-05` | `RD-023` Hard Gate clause | **Supersede** — အောက်ပါ ရှင်းလင်းချက်အတိုင်း |
| `[O]-06` | ID namespace (`C-08`) | **`RD-` prefix** အတည်ပြု |
| `[O]-07` | Store payments (`RD-021`) | **OPEN ဆက်ထား** |

**`[O]-05` ရှင်းလင်းချက်:** Play Integrity ကို Risk Signal အဖြစ် အသုံးပြုခြင်းသည် **GCP KMS သို့မဟုတ် Play Integrity ကို ဖယ်ရှားခြင်း မဟုတ်ပါ**။ Attestation မအောင်မြင်တိုင်း **အလိုအလျောက် Account Creation ကို ပိတ်ပင်ရမည့် Hard Gate ကိုသာ** ပြောင်းလဲခြင်းဖြစ်သည်။ GCP KMS နှင့် Play Integrity ကို ဆက်လက်အသုံးပြုသည်။

- **App Attest** — Owner အတည်ပြုသည်မှာ **Risk Signal** မူဝါဒသာ။ App Attest ကို provider အဖြစ် သီးခြားအတည်ပြုထားခြင်း မရှိ → **`[Q]`**။
- `RD-023` ၏ hard-gate clause ကို superseded အဖြစ် မှတ်တမ်းတင်သည် — ယခင် decision ကို တိတ်ဆိတ် ဖျက်မပစ်ရ။

---

## §2. Identity — အတည်ပြု (Authoritative)

### §2.1 Invariants

| ID | စည်းမျဉ်း | မူရင်း |
|---|---|---|
| `INV-01` | **Phone OTP၊ SMS၊ phone login၊ phone change၊ phone visibility လုံးဝ မရှိ။** `users.phone` အပါအဝင် phone column အားလုံး မရှိ။ | v1.2 §8 |
| `INV-02` | `/auth/otp/send`, `/auth/otp/verify` → **404**။ SMS provider၊ OTP hash table၊ OTP env/budget အားလုံး ဖယ်။ | v1.2 §8, T-20 |
| `INV-03` | Login method = **Google**၊ **Apple** (iOS)၊ **Guest** သာ။ | v1.2 §3 |
| `INV-04` | Email သည် identity မဟုတ်။ **Hide-My-Email relay ကို identity အဖြစ် မသုံး**။ Notification အတွက် လိုအပ်မှသာ သိမ်း။ | v1.2 §3 (line 88) |
| `INV-05` | Identity သုံးလွှာ: **Device binding** / **Provider identity** / **Nexus Account**။ | Summary |
| `INV-06` | `H = HMAC-SHA256(server_pepper, raw_device_id)`။ Raw D ကို client၊ log၊ analytics၊ API response တွင် မထည့်။ Pepper သည် Secret Manager တွင်သာ၊ rotate ရန် migration plan ရှိရမည်။ | v1.2 §2 (line 27) |
| `INV-07` | **Device hash သည် pseudonymous sensitive data — ownership proof မဟုတ်။** ၎င်းတစ်ခုတည်းဖြင့် sign-in / "ဒီအကောင့်က ငါ့ဟာ" ကို သက်သေပြ၍ မရ။ Ownership proof = provider `sub` (verified)။ | v1.2 §2, §10 |
| `INV-08` | ဖုန်း ၁ = active binding ၁ (`device_bindings` PK)။ Provider identity ၁ = အကောင့် ၁ (`auth_identities` PK)။ `UNIQUE(account_id, provider)`။ | v1.2 §2 |
| `INV-09` | **Logout = session ဖျက်သာ၊ binding မထိ။** | `D-03` |
| `INV-10` | "အခြား device မှ ထွက်" = session revoke + အခြား binding များ `resume_allowed=false`။ Google/Apple ချိတ်ထားသူသာ ရ။ | `D-04` |
| `INV-11` | အကောင့်ဖျက် = session revoke + identity/binding ဖြုတ် + **ထိုဖုန်းတွင် အကောင့်အသစ် ၃၀ ရက် ပိတ်**။ ရှိပြီးသား provider အကောင့်ဖြင့် ဝင်ခြင်းကို မထိခိုက်။ | `D-05`, v1.2 §6 |
| `INV-12` | iOS တွင် Google ပါလျှင် **Sign in with Apple မဖြစ်မနေ**။ | v1.2 §3 |
| `INV-13` | Identity ဆုံးဖြတ်ချက်အားလုံး **server-side**။ Flutter client ကို မယုံ။ | v1.2 rule 15 |
| `INV-14` | **Guest ကန့်သတ်ချက်:** Premium မဝယ်နိုင်၊ link မပို့နိုင်၊ stranger DM မရ၊ sign-out-others မရ၊ **account transfer ကို independent recovery အဖြစ် မသုံးနိုင်ဘဲ ဖုန်းအသစ်တွင် ineligible Guest ရှိလျှင် transfer ပယ်ခံရသည်**။ Guest မှ Google/Apple သို့ ကူးခြင်းသည် **link/upgrade လမ်းကြောင်း** ဖြင့်သာ (အကောင့်အသစ် ဖွင့်ခြင်းမဟုတ်)။ Guest ကို accidental deletion / account switching မှ ကာကွယ်ရမည်။ | v1.2 §12, Summary §2.3, §5.4 |
| `INV-15` | Cooldown သည် **သက်သေ မဟုတ်၊ friction** သာ။ Factory reset ဖြင့် ကျော်နိုင်သည်။ | v1.2 §6 |
| `INV-16` | Abuse log = `device_hash` သာ၊ `account_id` မပါ၊ raw device ID မပါ။ | `D-13` |

### §2.2 ဇယား ၇ ခု (Summary §4.2)

| ဇယား | တာဝန် | အဓိက constraint |
|---|---|---|
| `accounts` | Nexus Account | `status: active \| guest \| deleted` |
| `auth_identities` | Google/Apple identity | PK = provider identity; `UNIQUE(account_id, provider)` |
| `device_bindings` | ဖုန်း ↔ အကောင့် | PK = 1 phone = 1 binding; `resume_allowed` |
| `sessions` | access/refresh | `family_id` |
| `device_cooldowns` | ၃၀ ရက် တားဆီး | `device_hash`, `until` |
| `entitlements` | Premium ပိုင်ဆိုင်မှု | key = `account_id` |
| `transfer_tokens` | QR transfer | `token_hash` သာ (raw token မသိမ်း) |

### §2.3 `resolve_sign_in` — ခြောက်ခု (Building Documents §4.3)

```
1. identity မရှိ + binding မရှိ  → အကောင့်အသစ် (cooldown စစ်)
2. identity ရှိ  + binding မရှိ  → ဖုန်းချိတ် (binding ဖန်တီး)
3. identity မရှိ + binding ရှိ  → binding ထဲက **guest ကို identity ချိတ်**
4. နှစ်ခုရှိ၊ တူ               → ဝင်
5. နှစ်ခုရှိ၊ မတူ၊ binding က identity-linked အကောင့်
                               → **binding ရွှေ့** (အဟောင်းအကောင့်ကို provider ဖြင့် ပြန်ရနိုင်)
6. နှစ်ခုရှိ၊ မတူ၊ binding က guest
                               → **REJECT** ("guest ကို ဖျက်ပြီးမှ ဝင်")
```

- Guest ဖျက်ခြင်း = Settings > Account > အကောင့်ဖျက်ခြင်း (ကိုယ်တိုင်)၊ binding ဖြုတ်ပေး၊ cooldown စတင်။
- Binding တွင် `app_version`၊ `platform`၊ `device_model` သိမ်းခြင်းသည် **`[P]`** — မူရင်းတွင် မပါ။ Support အတွက် လိုအပ်ပါက owner အတည်ပြုရမည်။
- Attestation (Play Integrity) ကို အကောင့်အသစ်၊ sign-out-others၊ အကောင့်ဖျက် တွင် risk signal အဖြစ် ခေါ်သည် — **`[O]-04` DECIDED**။ Account creation ကို attestation failure ဖြင့် အလိုအလျောက် ပိတ်သည့် hard gate (`RD-023`) ကို **`[O]-05` ဖြင့် supersede**။ **App Attest** ကို provider အဖြစ် သီးခြားအတည်ပြုထားခြင်း မရှိ → **`[Q]`**။

---

## §3. QR Phone Transfer (v1.3) — အတည်ပြု

| အင်္ဂါရပ် | သတ်မှတ်ချက် |
|---|---|
| ရည်ရွယ်ချက် | ဖုန်းအဟောင်းမှ အသစ်သို့ **Nexus Account ရွှေ့ခြင်း** (SMS/OTP မပါ) |
| Token သက်တမ်း | **၁၂၀ စက္ကန့်** |
| အသုံးပြုမှု | **single-use** |
| အတည်ပြုချက် | **Biometric သို့မဟုတ် Device Passcode** (ဖုန်းအဟောင်းတွင်) |
| ဖုန်းအဟောင်း | ခွင့်ပြုချက် မဖြစ်မနေ |
| ဖုန်းအသစ် | **eligible** ဖြစ်ရမည် |
| ဖုန်းအသစ်တွင် Guest ရှိ | **ပယ်** |
| Token သိမ်းပုံ | server တွင် `token_hash` သာ၊ cryptographically random၊ **atomic consume** |
| မအောင်မြင်လျှင် | failed/expired ပြီးနောက် သတ်မှတ်ချက်အရ invalidate |
| အောင်မြင်လျှင် (transaction တစ်ခု) | token used → အဟောင်း binding ဖျက် → အသစ် binding ဖန်တီး → **အဟောင်း session အားလုံး revoke** → ဖုန်းအသစ် session အသစ် |
| Premium | account တွင် ဆက်ရှိ (ရွှေ့စရာ မလို) |
| QR တွင် ပါဝင်ရမည် | opaque short-lived credential သာ — password၊ provider token၊ long-lived session token မပါ |
| ထပ်ဆောင်း | ပြသချိန် `FLAG_SECURE` (Android) / secure screen (iOS)၊ ဖန်တီးမှု rate limit ၃ မိနစ်တွင် ၂ ကြိမ် |

**§3.1 ဖုန်းအဟောင်း ပျောက်ဆုံးလျှင် (Summary §5.5):** App အသစ်တင် → Google/Apple ဖြင့် authenticate → server က ရှိပြီးသား အကောင့်ကို resolve → account + device eligibility စစ် → **အတည်ပြုထားသော recovery flow** ဖြင့် binding အသစ်။ ၎င်းသည် QR နှင့် သီးခြားလမ်း၊ **ownership verification ကို တိတ်တဆိတ် ကျော်လို့ မရ**။

---

## §4. Premium — အတည်ပြု

| စည်းမျဉ်း | အနှစ်ချုပ် |
|---|---|
| ပိုင်ဆိုင်မှု | **`account_id`** (device_hash မဟုတ်) |
| အတည်ပြု | Store receipt ကို **server-side** စစ်၊ client success တစ်ခုတည်းဖြင့် မဖွင့် |
| Guest | မဝယ်နိုင် |
| ထပ်မံ | subscription တစ်ခုကို အကောင့် ၂ ခုတွင် မတွဲရ |
| ရွှေ့ပြောင်း | QR transfer ပြီးနောက် Premium ဆက်ရှိ |
| Refund / cancel | entitlement status update |
| Store policy | `RD-021` (legacy) — **OPEN** (`O-6`) — `[O]-07` အတိုင်း ပိတ်မပစ် (`[Q]`) |

---

## §5. Session & Token

**မူရင်းတွင် ပြတ်သားသည် (v1.2 §10):**

| အချက် | သတ်မှတ်ချက် |
|---|---|
| Access token | **၁၅ မိနစ်** |
| Refresh | **rotation + reuse detection (`family_id`)** |
| Reuse တွေ့လျှင် | **family တစ်ခုလုံး revoke** |
| သိမ်းပုံ | iOS Keychain / Android Keystore သာ၊ code/log တွင် မထည့် |
| Transport | HTTPS/TLS သာ |
| Google token | `aud` ကို client ID နှင့် စစ် |

**`[Q]`/`[P]` — မူရင်းတွင် မပါ၊ မဆုံးဖြတ်ရသေး:**

- **Refresh TTL (`O-13`, `[Q]`):** Owner corpus တွင် မပါ။ ၃၀ ရက်ဟုဆိုသည်မှာ `RD-019`/R2 အဟောင်းမှသာ။
- **အကြံပြုချက် (`[P]` သာ — decision မဟုတ်):** ၃၀ ရက်ကို rotation + reuse detection (`family_id`) + revocation + session policy နှင့် တွဲဖက်သတ်မှတ်မှသာ စဉ်းစားသင့်သည်။
- JWT algorithm (EdDSA)၊ refresh ကို opaque ၃၂ bytes ဖြင့် သိမ်း၊ `sid` denylist၊ reuse တွေ့လျှင် user ကို အသိပေး — `[P]` ဆက်ထား။

---

## §6. Location & Nearby — split (`C-02` PARTIAL)

### §6.1 Personal Profile Location — `[O]-02` DECIDED

| ID | စည်းမျဉ်း |
|---|---|
| `[O]-02` | **Township-only** — persistent precise coordinates မသိမ်းဆည်း၊ lat/lng မသိမ်း။ |

### §6.2 Nearby Discovery — `[Q]` (မဆုံးဖြတ်ရသေး)

> အောက်ပါ A1–A3 နှင့် ယန္တရားများသည် **Owner ဆုံးဖြတ်ချက် မရသေးသော အဆိုပြုဒီဇိုင်း (`[Q]`)** ဖြစ်သည်။ binding requirement မဟုတ်။ A1–A3 ကို ဆက်ထားမလား ဆိုသည်မှာ **`O-12`** — Owner ဆုံးဖြတ်ချက် လိုအပ်ဆဲ။ ဆက်ထားလျှင် GPS purpose၊ consent၊ memory-only processing၊ client band+bearing တို့ကို သီးခြားသတ်မှတ်ရမည်။

| ID (အဆိုပြု) | စည်းမျဉ်း | အခြေအနေ |
|---|---|---|
| `INV-17` | Location/Discovery = **သီးခြား module**။ Dating ပိတ်လျှင် Social user ထံမှ GPS မတောင်း။ (A1) | `[Q]` |
| `INV-18` | **Raw GPS = memory-only**၊ DB သို့ မရောက်။ (A2) | `[Q]` |
| `INV-19` | Client သို့ **band** + **bearing bucket** သာ။ မီတာ/ဒီဂရီ အတိအကျ ဘယ်တော့မှ မပြ။ (A3) | `[Q]` |
| `INV-20` | Jitter = deterministic weekly၊ ၂၀၀–၅၀၀ မီတာ၊ ထပ်ခါမေး၍ ပျမ်းမျှယူ၍ မရ။ | `[Q]` |
| `INV-21` | Cell = **geohash-7 (၁၅၃ မီတာ)**၊ `ST_SnapToGrid`၊ အိမ်နီးချင်း ၈ cell ပါရှာ။ | `[Q]` |
| `INV-22` | Read path: Redis GEO (TTL ၅–၁၀ မိနစ်) → cell cache → PostGIS (၃၀ ရက်)၊ **စုစုပေါင်း timeout ၂၀၀ ms**။ | `[Q]` |

အဆိုပြုပုံစံ: `LocationSnapshot(userId, cell_h7, band, bearingBucket, accuracyM, capturedAt, expiresAt)` — **lat/lng မပါ**။

**`C-02` အခြေအနေ:** Personal Profile Location — `[O]-02` **DECIDED** (township-only)။ Nearby Discovery A1–A3 — **`[Q]` OPEN** (`O-12`)။

---

## §7. Offline-First & Abuse Logging — အတည်ပြု

| အကြောင်းအရာ | သတ်မှတ်ချက် | မူရင်း |
|---|---|---|
| Local store | **Drift (SQLite)** = source of truth | `D-14` |
| Outbox | `id(UUIDv7), entity, op, payload_json, attempts, next_retry_at, status(pending\|sent\|failed)` | `D-14` |
| Retry | exponential backoff + jitter၊ idempotency = `client_msg_id` / UUIDv7 | `D-14` |
| Online-only | Premium ဝယ်ခြင်း၊ match၊ QR transfer၊ အကောင့်ဖျက် | `D-14` |
| Abuse table | `abuse_events(device_hash, event_type, created_at)` | `D-13` |
| event_type | `guest_created`၊ `account_deleted` | `D-13` |
| Retention | **၉၀ ရက်**၊ ကုန်လျှင် aggregated count | `D-13` |
| Threshold | ၁ လ ဒေတာကြည့်ပြီးမှ (`D-12` အတွက်) | `D-13` |

---

## §8. UX — အတည်ပြု

| ID | စည်းမျဉ်း |
|---|---|
| `UX-01` | ပုံ ၀ → text + background gradient |
| `UX-02` | ပုံ ၁ → **full-width card**၊ aspect 4:5 – 1.91:1 |
| `UX-03` | ပုံ ၂+ → **swipe carousel**၊ dot ≤ ၁၀၊ ၁၀ ကျော်လျှင် `၁/၁၂` counter |
| `UX-04` | **Peek** ကို composer template + preview တွင်သာ၊ feed ထဲ မသုံး |
| `UX-05` | Crossfade **၂၀၀–၃၀၀ ms**၊ auto-play တွင်သာ၊ reduced-motion ဆိုလျှင် ပိတ် |
| `UX-06` | Swipe = ပုံပြောင်း၊ **tap = post detail**၊ auto-play = detail တွင်သာ |
| `UX-07` | Dot semantic label၊ overlay contrast ≥ 4.5:1 + scrim၊ alt text ရွေးနိုင် |
| `UX-08` | Preload = လက်ရှိ + ဘေး ၂ ပုံ၊ မမြင်ရသော ပုံကို memory မှ ဖြုတ်၊ thumbnail/full ၂ မျိုး |
| `UX-09` | Bottom tabs **၅**: Home / Discover / Create / Chat / Profile |
| `UX-10` | Dating ကို bottom tab မထား — **Profile > Privacy > Dating** |
| `UX-11` | Dating ပိတ်လျှင် discovery + Chat ၏ Dating folder မပြ (ဆက်တင် ဝင်နိုင်) |
| `UX-12` | Chat folders: All / Personal / Groups / Channels / Dating / Unread |
| `UX-13` | Feed ကျန်အပိုင်း = Facebook **interaction pattern** သာ၊ visual/brand မကူးယူရ |
| `UX-14` | Myanmar-first UI၊ English fallback၊ string အားလုံး ARB (`RD-013`/`RD-020`)။ Font/line-height ရွေးချယ်မှုက **`[P]`** (Noto Sans 1.75 က မူရင်းတွင် မပါ)။ |

---

## §9. Data Lifecycle

| ID | ကိစ္စ | အခြေအနေ |
|---|---|---|
| `D-09` | Purge = T0 နှင့် T0+30၊ backup ၃၅ ရက် | ⏳ **Legal `[Q]`** (`O-4`) — အဆိုပြုချက်သာ |
| `D-10` | Drive backup = client-encrypted၊ key ကို server သို့ မပို့ | ✅ (Drive scope ကျန်) |
| `D-11` | Report evidence = restricted vault၊ ၃၀ ရက် | ⏳ **Legal hold `[Q]`** ကျန် |
| `D-12` | Cooldown = device သာ | ⏳ ဆိုင်းငံ့ |
| `D-13` | Abuse log ၉၀ ရက်၊ device hash သာ | ✅ |
| `D-14` | Offline-first | ✅ |
| `D-15` | Dating chat = match ဖြစ်မှသာ၊ opener limit၊ dormant၊ forward ပိတ် | ✅ |
| `D-16` | Dating nav | ✅ |

---

## §10. ကွဲလွဲမှု မှတ်တမ်း

| ID | ကွဲလွဲမှု | အခြေအနေ |
|---|---|---|
| `C-01` | **Stack**: Building Documents = NestJS/TS + Socket.IO + BullMQ + AWS vs Master Eng = Flutter + Go + PG + Redis + React vs ယခင် `RD-001` Go/`RD-003` BFF/`RD-022` Flutter Web/`RD-023` GCP KMS | **DECIDED** — `[O]-01` Go + GraphQL BFF + Flutter Web + GCP KMS |
| `C-02` | **Location**: `RD-006` township-only vs Location doc geohash-7/PostGIS | **PARTIAL** — Personal `[O]-02` DECIDED (township-only) / Nearby A1–A3 `[Q]` (`O-12`) |
| `C-03` | **Platform**: "Android First" vs iOS ၃ ခလုတ် (v1.2) vs `RD-024` Android+iOS | **DECIDED** — `[O]-03` Android + iOS, Global |
| `C-04` | **NFR / RTO / RPO**: Master Eng p95 ≤300ms / cold ≤2.5s၊ v1.0 corpus p95 250ms / 99.9%၊ R2 corpus p95 <400ms / 99.5% / RPO 5min / RTO 60min | **`[P]`/`[Q]`** — မရွေးရသေး (`O-14`) |
| `C-05` | **T-21…T-35** — "authoritative" ဟုဆိုသော်လည်း group ၁၉ ခုသာ | **`[GAP]`** — မဖန်တီးရ (`O-15`) |
| `C-06` | **Attestation**: v1.2 = risk signal vs `RD-023` = production off-mode မရှိ၊ radar/dating `403` | **DECIDED** — `[O]-04` Risk Signal; `RD-023` hard-gate clause superseded (`[O]-05`); Play Integrity ဆက်ရှိ; App Attest provider `[Q]` |
| `C-07` | **`018` migration**: Part 03 ၏ `018_functions_triggers` vs repo `001`–`017` | **`[H]`** — repo အသစ်တွင် migration မရှိ။ archive ထဲက အဟောင်း ကိုးကားချက်သာ |
| `C-08` | **ID namespace**: Owner `D-01…D-16` vs ယခင် `D-001…D-024` | **DECIDED** — `[O]-06` ယခင်ကို **`RD-`** prefix ဖြင့် ခွဲပြီး |

**`C-04` အကြံပြုချက် (`[P]` သာ — decision မဟုတ်):** Option (၁) ကို Product Performance Target အဖြစ် ဦးစားပေးသုံးသပ်ရန် — p95 ≤ 300ms၊ cold start ≤ 2.5s၊ chat ≤ 100ms၊ crash-free ≥ 99.8%။ **RTO/RPO** ကို သီးခြား `[Q]` အဖြစ် သတ်မှတ်ရန် (RPO 5 min / RTO 60 min သည် R2 အဆိုပြုချက်သာ)။ ကိန်းစုတစ်ခုတည်း ရွေးရမည် — Owner ဆုံးဖြတ်ချက် လိုအပ်သည်။

---

## §11. Test Baseline

| အစု | အခြေအနေ |
|---|---|
| **T-1…T-20** (v1.2 §၁၃) | ✅ ရှိ — `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` §၁၃ ဇယားအတိုင်း အတိအကျ။ ဤစာရွက်တွင် ပြန်မရေးပါ (corpus + `Baseline/SHA256SUMS` ကို ကိုးကား) |
| **T-21…T-35** (v1.3) | **`[GAP]` + `[Q]` (`O-15`)** — နံပါတ်မပါ၊ အဓိပ္ပာယ်လည်း မပါ။ **မဖန်တီးရ။** မူရင်းရလာမှ ထည့်မည် |
| T-21…T-35 မူရင်းများ (ရလာလျှင်) | `[P]` အကြံပြုချက် — evidence အဖြစ် ထိန်းသိမ်း၊ register ထဲ ထည့်မည့် scope ကို သီးခြားဆုံးဖြတ်ရန် |
| QR (v1.3 corpus) | expiry / replay / old-device confirm fail / new device guest → reject |
| **Premium** | **`[P]`/`[Q]`** — `RD-021` OPEN ဖြစ်သောကြောင့် **အတည်ပြုထားသော Requirement အဖြစ် မဖော်ပြ**။ `[P]` = receipt server validate / restore / duplicate account / refund / cancel စသည့် အဆိုပြုစစ်ဆေးချက်များ; `[Q]` = store payment policy မူတည်၍ ဆိုင်းငံ့ |
| Identity DoD | T-1…T-20 အားလုံး၊ HMAC hash စစ်၊ Google/Apple token verify၊ privacy policy |

---

## §12. ပွင့်နေသော မေးခွန်း

| ID | မေးခွန်း | ပိုင်ရှင် |
|---|---|---|
| `O-1` | Premium restore ↔ ဖုန်းပြောင်းခြင်း ဆက်စပ်မှု | Product |
| `O-2` | Data purge ကာလ + evidence ထိန်းသိမ်းမှု | Legal |
| `O-3` | Cooldown ကို provider identity အပေါ် ထည့်မလား | Owner |
| `O-4` | `D-09` ကာလ ၃ ခု legal အတည်ပြုချက် (`[Q]`) | Legal |
| `O-5` | Location doc O-1…O-7 (cell size၊ radius၊ refresh၊ band၊ dating-only) — Nearby `[Q]` | Product + Eng |
| `O-6` | Store payments (Play Billing / StoreKit သို့မဟုတ် counsel B/C) — OPEN ဆက်ထား (`[O]-07`) | Owner + Legal |
| `O-7` | T-21…T-35 မူရင်း ရှိမရှိ (`[Q]`/`[GAP]` — `O-15`) | Owner |
| `O-8` | Dashboard runtime (Flutter Web — `[O]-01` အရ အတည်ပြုပြီး) | Owner |
| `O-9` | Host region (`[Q]` — Myanmar latency, data residency, service availability, cost နှိုင်းယှဉ်ပြီးမှ ရွေးရန်) | Owner + Eng |
| `O-10` | iOS ထွက်ရှိချိန် | Owner |
| `O-11` | `applicationId` (`[Q]` — Play Console ownership နှင့် package binding စစ်ဆေးပြီးမှ အတည်ပြုရန်; archive R1 `mm.nexushub.nexus_app`) | Owner |
| `O-12` | Location A1–A3 — Nearby Discovery ကို ဆက်ထားမလား (`[Q]`) | Owner + Product |
| `O-13` | Session Refresh TTL (`[Q]`) — access ၁၅ မိနစ် အတည်၊ refresh TTL မရှိ | Owner |
| `O-14` | NFR + RTO/RPO (`[Q]`) — `C-04` | Owner + Eng |
| `O-15` | T-21…T-35 scope (`[Q]`/`[GAP]`) | Owner |

---

## §13. Repository အခြေအနေ (commit #1 — 2026-12-14)

| အချက် | အခြေအနေ |
|---|---|
| `main` | **commit #1** — `docs(baseline): establish NEXUS BASELINE v2.0 Rev A (Owner corpus grounded)` (`37e0f99`) |
| Baseline (working tree) | `NEXUS-BASELINE-v2.0.md` — **Rev B (PARTIAL — DRAFT — Not Frozen)**, uncommitted |
| Owner corpus | `Baseline/` — `owner-corpus-8-files.zip` (SHA-256 `e5fb52cb173b7a9d83aca703897320783e055d0bc423daf69d2bb322c2049cc5`) မှ ဖိုင် ၈ ခု + `SHA256SUMS` |
| Superseded | `Baseline/[H]/NEXUS-BASELINE-v1.0.md` (Rev D, 1,189 လိုင်း / 82,620 bytes, SHA-256 `d4ef3d45…e7f96`) — ဖျက်မပစ်၊ `[H]` |
| မူကြမ်းဟောင်းများ | 731-line v1.0 Rev E၊ English v2.0 (707)၊ v2.0 (1) (344) — commit မတိုင်မီ directory မှ ဖယ်ရှားခံရပြီး ဤ commit တွင် မပါ |
| Archive (old repo) | `C:\Users\KoMaw\Documents\nexus-archive\nexus-production_1def493_2026-12-14` — မထိရ |

**နောက်အဆင့် (Owner ခွင့်ပြုပြီးမှသာ):**

1. Rev B ပြင်ဆင်မှုကို commit ပြုလုပ်ခြင်း (commit/push သီးခြားခွင့်ပြုရန်)
2. `[Q]` များ (O-9, O-11, O-12…O-15, Legal) ဖြေပြီးမှ §15 လက်မှတ် → `FROZEN`

---

## §14. Owner ဆုံးဖြတ်ချက် လိုအပ်ဆဲ (freeze မတိုင်မီ)

| # | ကိစ္စ | အခြေအနေ |
|---|---|---|
| 1 | Stack (`C-01`) | ✅ `[O]-01` — Go + GraphQL BFF + Flutter Web + GCP KMS |
| 2 | Location (`C-02`) | ⚠️ PARTIAL — Personal `[O]-02` ✅ / Nearby A1–A3 `[Q]` (`O-12`) |
| 3 | Platform (`C-03`) | ✅ `[O]-03` — Android + iOS, Global |
| 4 | Session refresh TTL | `[Q]` → `O-13` (access ၁၅ မိနစ် အတည်) |
| 5 | Attestation (`C-06`) | ✅ `[O]-04` Risk Signal (`RD-023` hard gate superseded `[O]-05`); **App Attest provider `[Q]`** |
| 6 | NFR (`C-04`) | `[Q]` → `O-14` |
| 7 | `RD-021` store payments | OPEN ဆက်ထား (`[O]-07`) |
| 8 | T-21…T-35 | `[GAP]`/`[Q]` → `O-15` |
| 9 | Legal | `[Q]` — `D-09` ကာလ ၃ ခု၊ `D-11` hold (`O-4`) |
| 10 | ID namespace | ✅ `[O]-06` — `RD-` prefix |
| 11 | Host region / `applicationId` | `[Q]` — `O-9`, `O-11` |
| 12 | `O-12` Location A1–A3 | `[Q]` |
| 13 | `O-13` Session Refresh TTL | `[Q]` |
| 14 | `O-14` NFR + RTO/RPO | `[Q]` |
| 15 | `O-15` T-21…T-35 scope | `[Q]`/`[GAP]` |

---

## §15. Ratification

| ကဏ္ဍ | အတည်ပြုသူ | နေ့စွဲ |
|---|---|---|
| Identity / Security | | |
| UX / Product | | |
| Stack (`C-01`) | | |
| Location (`C-02`) | | |
| Platform (`C-03`) | | |
| Legal (`D-09`, `D-11`) | | |

**လက်မှတ် မပြည့်မချင်း `PARTIAL — DRAFT — Not Frozen`။** Session TTL၊ NFR၊ Test Scope၊ Legal၊ Host Region၊ applicationId နှင့် Location A1–A3 တို့ မရှင်းလင်းမချင်း §15 ကို လက်မှတ် မထိုးရ။

---

## Appendix A — ဖိုင် disposition

| ဖိုင် | ဆက်လက် | မှတ်ချက် |
|---|---|---|
| Identity v1.2 | ✅ base | T-1…T-20 |
| Detailed Technical Summary | ✅ base + v1.3 | QR/Premium/Guest အုပ်ချုပ် |
| Building Documents v1.0 | ⚠️ အစိတ်အပိုင်း | UX/nav/lifecycle/D-01…D-16 |
| Location / Nearby | ✅ design / Nearby `[Q]` | A1–A3 — Nearby Discovery အတွက် `[Q]` (`O-12`) |
| Abuse & Offline | ✅ | — |
| ဆုံးဖြတ်ချက် အတည်ပြုချက် | ✅ UX | — |
| Master Engineering Instructions | `[H]` | — |
| Build Guide v1.0 Draft | `[H]` | — |
| `Baseline/[H]/NEXUS-BASELINE-v1.0.md` | `[H]` | Owner မဆုံးဖြတ်ရသေးသည့် အရာများ (Go/Flutter Web/D-019/“D-021 closed”) ကို အတည်ပြုပြီးဟု တင်၊ R1/R2 SHAs ကို anchor၊ email magic-link ပါ၊ ကုဒ်/backlog အဟောင်း — မကိုးကားရ |
| မူကြမ်းဟောင်းများ (731-line v1.0 Rev E၊ v2.0 English 707၊ v2.0 (1) 344) | `[H]` | commit မတိုင်မီ directory မှ ဖယ်ရှားခံရပြီး ဤ commit တွင် မပါ |

## Appendix B — R2 corpus မှ လက်ခံ / ပယ်

| အကြောင်းအရာ | ဆုံးဖြတ်ချက် |
|---|---|
| Gates G0–G8၊ evidence ပုံစံ | ✅ လက်ခံ (နည်းပညာ) |
| NFR ကိန်းဂဏန်း | ⚠️ **`[P]`/`[Q]`** — `C-04` အတွက် Option (၁) Product Performance Target အကြံပြုချက်သာ၊ Owner မရွေးရသေး (`O-14`) |
| Migration `012`–`019` အမည် | `[H]` — repo အသစ်တွင် migration မရှိ |
| `RD-023` attestation hard gate | **Superseded — `[O]-05`** (`[O]-04` Risk Signal)။ Play Integrity ဆက်ရှိ။ App Attest provider `[Q]`။ |
| NestJS/AWS | ❌ `[H]` |
| Phone OTP / SMS | ❌ လုံးဝ မရ (`INV-01`/`INV-02`) |
| Cloudflare email OTP (admin) | ❌ ဖျက်၊ Google SSO သာ |
| "Phone ↔ account" (`RD-010`) | ❌ `INV-01`/`INV-07` အရ ပယ် |

---

**Next:** Owner အတည်ပြုချက်ဖြင့် Rev B ကို commit → `[Q]` များ ဖြေ → §15 လက်မှတ် → `FROZEN`။
