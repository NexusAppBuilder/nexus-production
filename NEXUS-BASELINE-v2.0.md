# NEXUS-BASELINE-v2.0 — Baseline of Record (Rev D)

**Baseline ID:** `NEXUS-BASELINE-v2.0` · **Revision:** **Rev D (consolidated)** · **အခြေအနေ:** `DRAFT`
**အခြေခံ:** Owner ကိုယ်တိုင် ပေးထားသော corpus ဖိုင် ၈ ခု (`Baseline/`)
**အစားထိုးသည်:** `NEXUS-BASELINE-v1.0.md` (Rev A–E) · `NEXUS-BASELINE-v2.0.md` (English, ၇၀၇ လိုင်း) · Rev C.1–C.8 drafts — အားလုံး `[H]`
**နေ့စွဲ:** 2026-12-15

> **အခြေအနေ:** `DRAFT` — ဆုံးဖြတ်ချက် `[O]-01…12` လက်မှတ်ပြီး။ `FROZEN` **မဟုတ်** — ဖြေရန် ၈ ခု (`§18`) နှင့် Legal (`§14`, `LEG-01…05`) ကျန်။
> **Rev D သည် Rev C.1–C.8 ၏ content အားလုံးကို တစ်စာရွက်တည်း ပေါင်းစည်းထားသည်** — အပိုင်း နံပါတ်များကို အစမှ ပြန်စီထားသည်။

---

## §1. ဖတ်နည်းနှင့် ID စည်းမျဉ်း

| Prefix | အဓိပ္ပာယ် | ဥပမာ |
|---|---|---|
| `D-01…D-16` | **Owner ဆုံးဖြတ်ချက်** (Building Documents §2) | `D-03` logout = session သာ |
| `RD-xx` | ယခင် recorded decisions (R2 corpus `D-001…D-024`) — အများစု `[H]` | `RD-001` Go |
| `INV-xx` | ချိုးဖောက်လို့ မရသော စည်းမျဉ်း (မူရင်းမှ ဆင်းသက်သည်) | `INV-01` phone column မရှိ |
| `UX-xx` | အတည်ပြုပြီး UX စည်းမျဉ်း | `UX-03` carousel |
| `C-xx` | ကွဲလွဲမှု (Owner ဆုံးဖြတ်ရန်) | `C-01` stack |
| `O-xx` | ပွင့်နေသော မေးခွန်း | `O-4` legal |
| `[O]` | **Owner Decision — recorded** (လက်မှတ်/နေ့စွဲ ပါမှ binding) | `[O]-01` Go + GraphQL BFF + Flutter Web + GCP KMS |
| `[Q]` | **Open Question** — ဖြေရန် ကျန်၊ အတည်ပြုပြီး မဟုတ် | `[Q]` Refresh TTL |
| `[P]` | **Proposal** — မူရင်း corpus တွင် မပါ၊ အတည်ပြုရန် လို | `[P]` refresh TTL ၃၀ ရက် |
| `[GAP]` | မူရင်းအဓိပ္ပာယ် မရှိ — ဖန်တီး၍ မရ | T-21…T-35 |
| `[H]` | Historical / superseded — ကိုးကားခွင့် မရ | Build Guide v1.0 Draft |

> **`[O]-nn` နှင့် `O-n` ကို ရောနှောလို့ မရ။** `[O]-11` (owner decision — host region) နှင့် `O-11` (open question — applicationId) သည် **မတူညီသော အရာ** ဖြစ်သည်။ ရှာဖွေရာတွင် `[O]-` ကို escape လုပ်ပါ။

### §1.1 အခွင့်အာဏာ အဆင့်

1. **ဤစာရွက်** — Owner လက်မှတ်ပြီးမှ။ လက်မှတ်မပြီးမချင်း `DRAFT`။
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

## §2. Corpus အခြေအနေ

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

## §3. Owner Decisions — SIGNED (`[O]`, KOMAW / Owner, 2026-12-15)

| ID | ကိစ္စ | ဆုံးဖြတ်ချက် | လက်မှတ် |
|---|---|---|---|
| `[O]-01` | Stack (`C-01`) | **Go + GraphQL BFF + Flutter Web + GCP KMS** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-02` | Personal Profile Location (`C-02` အစိတ်အပိုင်း) | **Township-only** — persistent precise coordinates မသိမ်း | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-03` | Platform (`C-03`) | **Android + iOS, Global** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-04` | Attestation (`C-06`) | **Risk Signal** (hard gate မဟုတ်) | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-05` | `RD-023` hard-gate clause | **Supersede** — အောက်ပါ ရှင်းလင်းချက်အတိုင်း | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-06` | ID namespace (`C-08`) | **`RD-` prefix** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-07` | Store payments (`RD-021`) | **OPEN ဆက်ထား** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-08` | Nearby Discovery (`O-12`, `C-02`) | **ဆက်ထားမည်** — A1–A3 (`INV-18…25`) binding | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-09` | Session policy (`O-13`) | access **၁၅ မိနစ်** / refresh **၃၀ ရက်** / absolute **၉၀ ရက်** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-10` | NFR + RTO/RPO (`O-14`, `C-04`) | §16 ဇယားအတိုင်း (p95 300 ms၊ 99.5%၊ RPO 5 min၊ RTO 60 min) | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-11` | Host region (`O-9`) | **Singapore (`asia-southeast1`)** — Bangkok (`asia-southeast3`) ကို latency option အဖြစ် နောက်ပိုင်း စစ်ဆေးနိုင် | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-12` | iOS attestation (`O-16`) | **Apple App Attest ကို risk signal အဖြစ် ထည့်** — hard gate မဟုတ် (`ATT-01…03`) | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-14` | Device limit (Owner policy 2026-12-15) | **အကောင့်တစ်ခုလျှင် Active Device အများဆုံး ၃ ခု** | ✅ KOMAW (Owner) 2026-12-15 |
| `[O]-15` | `O-2` / `LEG-03` Deletion & Retention | Personal data purge **≤ T0+30**, backup **≤ T0+35**, **no 3-year tier**, aggregate = not a tier, `FIN-01` 5y + `LEG-06` legal hold kept separate | ✅ KOMAW (Owner) 2026-12-15 |

**ဤ ၁၁ ခုသည် `RULES.md §4.1` အရ `APPROVED` အခြေအနေသို့ ရောက်ပြီ။** `[O]-01…07` ကို Rev B မှ ဆက်ခံပြီး ၂၀၂၆-၁၂-၁၅ တွင် Owner က အတည်ပြုသည်။

**`[O]-08` ရှင်းလင်းချက်:** Personal profile location သည် **township-only** (`[O]-02`) ဆက်ဖြစ်သည်။ Nearby Discovery သည် **သီးခြား module** ဖြစ်ပြီး geohash-7 (၁၅၃ မီတာ) + jitter ၂၀၀–၅၀၀ မီတာ + `ST_SnapToGrid` + band/bearing သာ client သို့ ပို့သည်။ **raw GPS သည် memory-only၊ DB သို့ မရောက်။** ဤနှစ်ခုကို ရောနှောလို့ မရ။

**`[O]-05` ရှင်းလင်းချက်:** Play Integrity ကို Risk Signal အဖြစ် သုံးခြင်းသည် **GCP KMS သို့မဟုတ် Play Integrity ကို ဖယ်ရှားခြင်း မဟုတ်ပါ**။ ပြောင်းလဲသည်မှာ **attestation မအောင်မြင်တိုင်း အကောင့်အသစ် ဖွင့်ခြင်းကို အလိုအလျောက် ပိတ်ပင်သည့် hard gate ကိုသာ**။ GCP KMS နှင့် Play Integrity ကို ဆက်သုံးသည်။

**`[O]-11` ရှင်းလင်းချက်:** Singapore ရွေးခြင်းသည် **data residency ကတိ မဟုတ်**။ မြန်မာ Cybersecurity Law သည် ယခု data localization ကို မတောင်းသေးသည် (§14)၊ သို့သော် ဌာနက သတ်မှတ်ချက် ထုတ်ပြန်လာလျှင် **ပြန်စစ်ရမည်** (`LEG-02`)။

- **App Attest** — `[O]-12` (2026-12-15) အရ **risk signal အဖြစ် ထည့်မည်** ဟု အတည်ပြုပြီ။ သို့သော် **hard gate မဟုတ်** (`[O]-04`/`[O]-05` အတိုင်း) → §5။
- `RD-023` ၏ hard-gate clause ကို superseded အဖြစ် **မှတ်တမ်းတင်**သည် — ယခင် decision ကို တိတ်ဆိတ် မဖျက်ပစ်ရ (`REPO-14`)။


---

## §4. Identity — အတည်ပြု (Authoritative)

### §2.1 Invariants

| ID | စည်းမျဉ်း | မူရင်း |
|---|---|---|
| `INV-01` | **Phone OTP၊ SMS၊ phone login၊ phone change၊ phone visibility လုံးဝ မရှိ။** `users.phone` အပါအဝင် phone column အားလုံး မရှိ။ | v1.2 §12 |
| `INV-02` | `/auth/otp/send`, `/auth/otp/verify` → **404**။ SMS provider၊ OTP hash table၊ OTP env/budget အားလုံး ဖယ်။ | v1.2 §12, T-20 |
| `INV-03` | Login method = **Google**၊ **Apple** (iOS)၊ **Guest** သာ။ | v1.2 §6 |
| `INV-04` | Email သည် identity မဟုတ်။ **Hide-My-Email relay ကို identity အဖြစ် မသုံး**။ Notification အတွက် လိုအပ်မှသာ သိမ်း။ | v1.2 §6 (line 88) |
| `INV-05` | Identity သုံးလွှာ: **Device binding** / **Provider identity** / **Nexus Account**။ | Summary |
| `INV-06` | `H = HMAC-SHA256(server_pepper, raw_device_id)`။ Raw D ကို client၊ log၊ analytics၊ API response တွင် မထည့်။ Pepper သည် Secret Manager တွင်သာ၊ rotate ရန် migration plan ရှိရမည်။ | v1.2 §4 (line 27) |
| `INV-07` | **Device hash သည် pseudonymous sensitive data — ownership proof မဟုတ်။** ၎င်းတစ်ခုတည်းဖြင့် sign-in / "ဒီအကောင့်က ငါ့ဟာ" ကို သက်သေပြ၍ မရ။ Ownership proof = provider `sub` (verified)။ | v1.2 §4, §15 |
| `INV-08` | ဖုန်း ၁ = active binding ၁ (`device_bindings` PK)။ Provider identity ၁ = အကောင့် ၁ (`auth_identities` PK)။ `UNIQUE(account_id, provider)`။ | v1.2 §4 |
| `INV-09` | **Logout = session ဖျက်သာ၊ binding မထိ။** | `D-03` |
| `INV-10` | "အခြား device မှ ထွက်" = session revoke + အခြား binding များ `resume_allowed=false`။ Google/Apple ချိတ်ထားသူသာ ရ။ | `D-04` |
| `INV-11` | အကောင့်ဖျက် = session revoke + identity/binding ဖြုတ် + **ထိုဖုန်းတွင် အကောင့်အသစ် ၃၀ ရက် ပိတ်**။ ရှိပြီးသား provider အကောင့်ဖြင့် ဝင်ခြင်းကို မထိခိုက်။ | `D-05`, v1.2 §9 |
| `INV-12` | iOS တွင် Google ပါလျှင် **Sign in with Apple မဖြစ်မနေ**။ | v1.2 §6 |
| `INV-13` | Identity ဆုံးဖြတ်ချက်အားလုံး **server-side**။ Flutter client ကို မယုံ။ | v1.2 rule 15 |
| `INV-14` | **Guest ကန့်သတ်ချက်:** Premium မဝယ်နိုင်၊ link မပို့နိုင်၊ stranger DM မရ၊ sign-out-others မရ၊ **account transfer ကို independent recovery အဖြစ် မသုံးနိုင်ဘဲ ဖုန်းအသစ်တွင် ineligible Guest ရှိလျှင် transfer ပယ်ခံရသည်**။ Guest မှ Google/Apple သို့ ကူးခြင်းသည် **link/upgrade လမ်းကြောင်း** ဖြင့်သာ (အကောင့်အသစ် ဖွင့်ခြင်းမဟုတ်)။ Guest ကို accidental deletion / account switching မှ ကာကွယ်ရမည်။ | v1.2 §18, Summary §2.3, §5.4 |
| `INV-15` | Cooldown သည် **သက်သေ မဟုတ်၊ friction** သာ။ Factory reset ဖြင့် ကျော်နိုင်သည်။ | v1.2 §9 |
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
- Attestation (Play Integrity) ကို အကောင့်အသစ်၊ sign-out-others၊ အကောင့်ဖျက် တွင် **risk signal** အဖြစ် ခေါ်သည် — `[O]-04` (လက်မှတ် စောင့်)။ Account creation ကို attestation failure ဖြင့် အလိုအလျောက် ပိတ်သည့် hard gate (`RD-023`) ကို `[O]-05` ဖြင့် **supersede**။ **App Attest** provider အဖြစ် အတည်မပြုရသေး → **`[Q]`**။

---

## §5. Attestation — `[O]-04` · `[O]-12`

| ID | စည်းမျဉ်း |
|---|---|
| `ATT-01` | Android = **Play Integrity**၊ iOS = **App Attest**။ နှစ်ခုလုံး **risk signal** သာ — မအောင်မြင်လျှင် အကောင့်ဖွင့်ခွင့် အလိုအလျောက် ပိတ်ပင်လို့ မရ (`[O]-04`)။ |
| `ATT-02` | Verify ကို **server-side** လုပ်ရမည်။ Client က "attested" လို့ ပြောတာကို မယုံရ။ Verification key / nonce ကို server က ထုတ်ရမည်။ |
| `ATT-03` | မအောင်မြင်လျှင် **risk score တင် + rate limit** သာ။ UI တွင် အကြောင်းပြချက် မဖော်ရ (attack surface)။ |
| `ATT-04` | Android + iOS နှစ်ခုလုံးတွင် တူညီသော risk policy ကို သုံးရမည် — OS အလိုက် ကွဲပြားသော ခွင့်ပြုချက် မရ။ |


---

## §6. QR Phone Transfer (v1.3) — အတည်ပြု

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

## §7. Premium — အတည်ပြု

| စည်းမျဉ်း | အနှစ်ချုပ် |
|---|---|
| ပိုင်ဆိုင်မှု | **`account_id`** (device_hash မဟုတ်) |
| အတည်ပြု | Store receipt ကို **server-side** စစ်၊ client success တစ်ခုတည်းဖြင့် မဖွင့် |
| Guest | မဝယ်နိုင် |
| ထပ်မံ | subscription တစ်ခုကို အကောင့် ၂ ခုတွင် မတွဲရ |
| ရွှေ့ပြောင်း | QR transfer ပြီးနောက် Premium ဆက်ရှိ |
| Refund / cancel | entitlement status update |
| Store policy | `RD-021` (legacy) — **OPEN** (`O-6`), `[O]-07` အတိုင်း ပိတ်မပစ် → **`[Q]`** |

---

## §8. Session & Token

**မူရင်းတွင် ပြတ်သားသည် (v1.2 §15):**

| အချက် | သတ်မှတ်ချက် |
|---|---|
| Access token TTL | **၁၅ မိနစ်** |
| Refresh | **rotation + reuse detection (`family_id`)** |
| Reuse တွေ့လျှင် | **family တစ်ခုလုံး revoke** |
| သိမ်းပုံ | iOS Keychain / Android Keystore သာ၊ code/log တွင် မထည့် |
| Transport | HTTPS/TLS သာ |
| Google token | `aud` ကို client ID နှင့် စစ် |

**`[O]-09` (2026-12-15) — အတည်ပြုပြီး:**

| အချက် | တန်ဖိုး | ရှင်းလင်းချက် |
|---|---|---|
| Refresh TTL | **၃၀ ရက်** | single-use၊ တစ်ကြိမ်သုံးပြီး အသစ်ထုတ် |
| Idle expiry | ၃၀ ရက် | refresh မသုံးဘဲ ကုန်လျှင် သက်တမ်းကုန် |
| Absolute cap | ၉၀ ရက် | မည်မျှ rotate လုပ်လုပ် ၉၀ ရက်ပြည့်လျှင် ပြန်ဝင်ရမည် |
| Reuse | family revoke + user အသိပေး | ခိုးယူခံရမှုကို ချက်ချင်း ဖြတ် |
| Sign-out-others | session revoke + `resume_allowed=false` | `INV-10` |

**`[P]` — မူရင်းတွင် မပါ၊ အတည်မပြုရသေး:** JWT algorithm (EdDSA)၊ refresh ကို opaque ၃၂ bytes ဖြင့် store၊ `sid` denylist။

---

## §9. Location & Nearby — DECIDED (`C-02`)

### §9.1 Personal Profile Location — `[O]-02`

| ID | စည်းမျဉ်း |
|---|---|
| `INV-17` | **Township-only** — persistent precise coordinates (lat/lng) ကို မသိမ်းရ၊ profile တွင် မြို့နယ်အဆင့်သာ ပြ။ |

### §9.2 Nearby Discovery — `[O]-08` (2026-12-15, binding)

| ID | စည်းမျဉ်း |
|---|---|
| `INV-18` | Location/Discovery = **သီးခြား module**။ Dating ပိတ်လျှင် Social user ထံမှ GPS မတောင်း။ (A1) |
| `INV-19` | **Raw GPS = memory-only**၊ DB သို့ မရောက်။ breach တစ်ချက်ဖြင့် တည်နေရာ history မပေါက်ကြားရ။ (A2) |
| `INV-20` | Client သို့ **band** (`under_1km / 1–3 / 3–5 / 5–10 / 10km+`) + **bearing bucket** (၈ မျက်နှာ) သာ။ မီတာ/ဒီဂရီ အတိအကျ ဘယ်တော့မှ မပြ။ (A3) |
| `INV-21` | Jitter = deterministic weekly၊ ၂၀၀–၅၀၀ မီတာ၊ ထပ်ခါမေး၍ ပျမ်းမျှယူ၍ မရ။ |
| `INV-22` | Cell = **geohash-7 (၁၅၃ မီတာ)**၊ `ST_SnapToGrid`၊ အိမ်နီးချင်း ၈ cell ပါရှာ။ |
| `INV-23` | Read path: Redis GEO (TTL ၅–၁၀ မိနစ်) → cell cache → PostGIS (၃၀ ရက်)၊ **စုစုပေါင်း timeout ၂၀၀ ms**။ |
| `INV-24` | GPS မရ / accuracy ညံ့ → နောက်ဆုံး cell ကို ၁၀ မိနစ်အထိ သုံး၊ UI တွင် "တည်နေရာ အနည်းငယ် မတိကျပါ"။ |
| `INV-25` | Consent နှင့် purpose ကို တိကျစွာ ဖော်ပြရမည်။ ငြင်းပယ်လျှင် Discovery ပိတ်သွားရုံ၊ app တစ်ခုလုံး မပိတ်ရ။ |

**ပုံစံ:** `LocationSnapshot(userId, cell_h7, band, bearingBucket, accuracyM, capturedAt, expiresAt)` — **lat/lng မပါ**။ `LiveLocation` (Redis) = jittered point၊ TTL ၅–၁၀ မိနစ်။

---

## §10. Offline-First & Abuse Logging — အတည်ပြု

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

## §11. Cooldown Policy — `D-12` / `O-3` (`[P]` — အတည်ပြုရန် စောင့်)

**အခြေအနေ:** corpus `CONSOLIDATED-BUILD.md` လိုင်း ၂၁၈ တွင် `D-12` ကို **ဆိုင်းငံ့** ထားသည် ("abuse data ရှိမှ ဆုံးဖြတ်")။ ဤကဏ္ဍသည် ဆိုင်းငံ့မှုကို **မဖျက်ဘဲ** v1 မူဝါဒကို သတ်မှတ်သည်။ `[O]-13` ကို ဤကိစ္စအတွက် ချန်ထားသည် — **၂၀၂၆-၁၂-၁၅ စစ်ဆေးချက်အရ အခြားနေရာတွင် မသုံးရသေး။**

| ID | စည်းမျဉ်း | အဆင့် |
|---|---|---|
| `COOL-01` | **v1 = device hash သာ** (ရွေးချယ်စရာ က)။ Provider sub မပါ၊ IP မပါ။ | `[P]` |
| `COOL-02` | Device hash သိမ်းကာလ **၉၀ ရက်**၊ ကုန်လျှင် aggregated count သို့ ပြောင်း (corpus `ABUSE-OFFLINE.md` လိုင်း ၇)။ | `[P]` |
| `COOL-03` | Cooldown **၃၀ ရက်**၊ **အကောင့်အသစ် ဖွင့်ခြင်းကိုသာ** ပိတ်။ ရှိပြီးသား Google/Apple အကောင့်ဖြင့် ဝင်ခြင်း မထိခိုက်။ | `[P]` |
| `COOL-04` | **Factory reset ဖြင့် ကျော်နိုင်သည်** — cooldown သည် friction သာ၊ သက်သေ မဟုတ် (corpus `IDENTITY-DESIGN-GUIDE-v1.2` လိုင်း ၁၀၀)။ | `[P]` |
| `COOL-05` | **Provider sub ကို ချက်ချင်း မသိမ်းရ။** Delete flow နှင့် `LEG-03` (ဥပဒေဆိုင်ရာ သိမ်းဆည်းမှု) ကို အတူ စစ်ပြီးမှ။ | `[P]` |
| `COOL-06` | **IP ကို မထည့်ရ။** မြန်မာ CGNAT ကြောင့် သက်ဆိုင်မှုမရှိသူပါ ပိတ်ခံရနိုင်။ | `[P]` |
| `COOL-07` | **ပြန်လည်သုံးသပ်ရန် trigger:** launch ပြီး **ရက် ၃၀**။ မက်ထရစ် = "ဖျက်ပြီး guest အသစ်ဖွင့်" အကြိမ်ရေ (`ABUSE-OFFLINE` ဇယား)။ | `[P]` |
| `COOL-08` | `D-12` ၏ **ဆိုင်းငံ့ အခြေအနေကို မဖျက်ရ**။ ရွေးချယ်စရာ ခ/ဂ ကို ဒေတာ + Privacy/Legal review အပေါ် မူတည်ပြီး **နောက်မှ** ဆုံးဖြတ်။ | `[P]` |

### §11.1 Prototype စစ်ဆေးမှု (၂၀၂၆-၁၂-၁၅, `attach/v16.html`)

| တွေ့ရှိချက် | သက်သေ |
|---|---|
| Prototype တွင် cooldown ကို **device-scoped UX** အဖြစ် ပြထားသည် ("Cooldown applies only to new accounts on this device") | `data-auth-view="cooldown"` + toast စာသား |
| `device_hash` / `provider_sub` / `HMAC` သည် client တွင် **မပါ** | ၀ ကြိမ် (မျှော်မှန်းအတိုင်း — server-side ဖြစ်ရမည်) |
| "30 days" ၉ ကြိမ် ပါသည် — **`COOL-03` နှင့် ကိုက်** | `grep -c` |
| `MIG_HOURS` ထဲက `cooldown` တန်ဖိုးသည် **နမူနာ (demo) သာ** — သဘောတရားကို သာ အခြေခံရမည်။ ကိန်းဂဏန်းကို requirement အဖြစ် **မယူရ**၊ စည်းမျဉ်းအဖြစ် **မှတ်တမ်းမတင်ရ**။ | `MIG_HOURS` |
| **`GAP-P1`:** `nexus-v15-production-blueprint.md` တွင် "cooldown" **၀ ကြိမ်** — blueprint သည် identity cooldown ကို လုံးဝ မဖော်ပြ | `grep -c` = 0 |

> `COOL-01…08` သည် **`[P]`** ဖြစ်သည်။ `[O]-13` အဖြစ် အတည်ပြုရန် Owner ၏ ပြတ်သားသော အတည်ပြုချက် လိုသည် — ဤစာရွက်တွင် အလိုအလျောက် `APPROVED` မပြောင်းရ။


---

## §12. UX — အတည်ပြု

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
| `UX-14` | Myanmar-first UI၊ English fallback၊ string အားလုံး ARB (`D-13`/`D-14`)။ Font/line-height ရွေးချယ်မှုက **`[P]`** (Noto Sans 1.75 က မူရင်းတွင် မပါ)။ |

---

## §13. Data Lifecycle

| ID | ကိစ္စ | အခြေအနေ |
|---|---|---|
| `D-09` | Purge = T0+30၊ backup ≤ T0+35 | ✅ `[O]-15` (Owner, 2026-12-15) |
| `D-10` | Drive backup = client-encrypted၊ key ကို server သို့ မပို့ | ✅ (Drive scope ကျန်) |
| `D-11` | Report evidence = restricted vault၊ ၃၀ ရက် | ⏳ **Legal hold `[Q]`** ကျန် |
| `D-12` | Cooldown = device သာ | ⏳ ဆိုင်းငံ့ |
| `D-13` | Abuse log ၉၀ ရက်၊ device hash သာ | ✅ |
| `D-14` | Offline-first (Drift + outbox) | ✅ |
| `D-15` | **Dating chat = match ဖြစ်မှသာ ဖွင့်၊ opener limit၊ dormant၊ forward ပိတ်** | ✅ |
| `D-16` | Dating nav — Profile > Privacy > Dating | ✅ |

> **`D-15` ပြင်ဆင်ချက်:** Rev A တွင် `D-15` ကို "Location A1–A3" လို့ မှားရေးခဲ့သည်။ `Baseline/CONSOLIDATED-BUILD.md` လိုင်း ၂၇ အရ **`D-15` = Dating chat** ဖြစ်သည်။ ဤနေရာတွင် မှန်ကန်စွာ ပြင်ထားသည်။

---

### §13.1 `[O]-15` — O-2 / LEG-03 Personal Data Deletion & Retention

**Owner Decision: Approved** (KOMAW / Owner, 2026-12-15)

1. **Personal Data Deletion**
   - **T0** = အကောင့်ဖျက်ရန် တောင်းဆိုသည့် အချိန် (deletion request)။
   - သက်ဆိုင်ရာ Personal Data အားလုံးကို **T0 + 30 days** အတွင်း purge ပြီးစီးရမည်။
   - Backup ထဲရှိ သက်ဆိုင်ရာ Personal Data ကို **T0 + 35 days** ထက် နောက်မကျဘဲ purge ပြီးစီးရမည်။
   - Purge job သည် သတ်မှတ် deadline အတွင်း အလိုအလျောက် လုပ်ဆောင်နိုင်ရမည်။
   - **Grace window:** cancel လုပ်ခွင့်သည် T0 မှ purge ပြီးစီးသည့်အထိ (T0+30) ဖြစ်သည်။ ထို ၃၀ ရက်သည် grace ကာလပင် — **နောက်ထပ် ၃၀ ရက် purge window မထပ်ရ**။ (08-SECURITY-PRIVACY §10.1 "30-day grace; cancel anytime before completion" နှင့် ကိုက်ညီသည်။)
2. **Three-year Retention**
   - ယခုအချိန်တွင် သီးခြား **3-year retention tier ကို အကောင်အထည် မဖော်ရ**။ ထိုအတွက် ဒေတာ မသိမ်းရ။
   - ရှေ့နေက သက်ဆိုင်ရာ Data Category နှင့် မူရင်းဥပဒေအထောက်အထား တင်ပြမှသာ ပြန်လည် သုံးသပ်မည်။
   - ထိုအတည်ပြုချက် မရမီ 3-year statutory exception ရှိသည်ဟု မယူဆရ။
3. **Aggregate / Non-PII**
   - လူတစ်ဦးချင်းကို ပြန်လည်ဖော်ထုတ်၍မရသော Aggregate Data ကို Personal Data Retention Tier အဖြစ် မသတ်မှတ်ရ။
   - ထို Data အတွက် Personal Data Retention Period သီးခြား မသတ်မှတ်ရ။
4. **Legal Exception**
   - `LEG-03` အောက်တွင် 3-year statutory exception ကို ယခုအချိန်တွင် အတည်ပြုထားခြင်း **မရှိ**။
   - ရှေ့နေ၏ **Written Legal Opinion** မရမီ ထိုသို့သော exception ကို အသစ် မထည့်ရ။
   - **သို့သော်** ရှိပြီးသား သီးခြားသတ်မှတ်ချက်များကို `LEG-03` နှင့် မရောထွေးရ — `FIN-01` နှင့် `LEG-06` ကို သက်ဆိုင်ရာ Data Category အလိုက် သီးခြား စစ်ဆေးရမည်။ **ဖျက်ပစ်ခြင်း မပြုရ။**
5. **Implementation**
   - Data Category ၁၃ ခုကို **Developer Implementation Checklist** အဖြစ်သာ ထိန်းသိမ်းမည် — governance decision အသစ် မဟုတ်။
   - Category တစ်ခုချင်းစီအတွက် Database Table, Storage Location, Purge Trigger, Deletion Job, Verification Evidence ကို ချိတ်ဆက်မည်။
   - 3-year retention tier ကို ကြိုတင် တည်ဆောက်ခြင်း မပြုရ။

| ID | ကိစ္စ | ဇာတ်မြစ် |
|---|---|---|
| `FIN-01` | **Financial records** (orders, ledger entries, receipts) ကို **၅ နှစ်** သိမ်း၊ pseudonymous ID ဖြင့် | `08-SECURITY-PRIVACY` §10.1, §10.3, `SEC-10` — သီးခြားသတ်မှတ်ချက်၊ `LEG-03` မဟုတ် |
| `LEG-06` | **Legal hold** ရှိလျှင် deletion completion ကို ရပ်ဆိုင်း၊ owner မြင်နိုင်ရမည် | `08-SECURITY-PRIVACY` §10.1 ("Legal holds block completion and are visible to the owner") |

**Status:** Owner Policy Approved. Legal Exception Review remains conditional on written legal evidence.

---

## §14. ဥပဒေ သက်ရောက်မှု — မြန်မာ Cybersecurity Law No. 1/2025

ပြဋ္ဌာန်း ၂၀၂၅-၀၁-၀၁၊ အာဏာတည် **၂၀၂၅-၀၇-၃၀**။ **မြန်မာ user များသို့ ဝန်ဆောင်မှုပေးသမျှ သက်ရောက်သည် — host ဘယ်မှာထားထ။**

| ID | အချက် | သက်ရောက်မှု | အခြေအနေ |
|---|---|---|---|
| `LEG-01` | **User ၁၀၀,၀၀၀** ကျော်လျှင် မြန်မာကုမ္ပဏီ အဖြစ် မှတ်ပုံတင်ပြီး **service registration** (၃–၁၀ နှစ်) လိုသည်။ မတင်လျှင် ဒဏ်ငွေ **MMK ၁ ဘီလီယံ (≈ USD ၅၀၀,၀၀၀)** အနည်းဆုံး | **ကြီးမားသည်** — ၁၀၀k မတိုင်ခင် ကြိုတင် စီစဉ်ရမည် | `[Q]` — ရှေ့နေ |
| `LEG-02` | Data storage device ကို **data classification အလိုက်** ထိန်းရမည်။ အသေးစိတ် **မသတ်မှတ်ရသေး** → နောက်ပိုင်း **localization** ဖြစ်လာနိုင် | `[O]-11` (Singapore) ကို ပြန်စစ်ရနိုင်သည့် trigger | `[Q]` — စောင့်ကြည့် |
| `LEG-03` | Personal data + usage record ကို ဌာန သတ်မှတ်ချက်အတိုင်း **၃ နှစ်အထိ** သိမ်းရန် | §13 deletion (၃၀ ရက်) နှင့် **ပဋိပက္ခ ဖြစ်နိုင်** — ဘယ်အချက်အလက်ကို ဘယ်ခက် သိမ်းမလဲ ခွဲရမည် | `[Q]` — Legal |
| `LEG-04` | VPN **ဝန်ဆောင်မှု ပေးခြင်း** ကို ခွင့်ပြုချက် လိုသည် (သုံးခြင်း မဟုတ်) | သင့် app သည် VPN မဟုတ် → သက်ရောက်မှု မရှိ | ✅ ရှင်းပြီး |
| `LEG-05` | ဥပဒေတွင် **hosting location** တောင်းဆိုချက် မပါ | မြန်မာ/နိုင်ငံခြား ဘယ်မှာမဆို ထားနိုင် | ✅ ရှင်းပြီး |

**အရေးကြီးသည့် နိဂုံး:** VPN မလိုအပ်ရေး ဆိုသည်မှာ **host ရွေးချယ်မှုနှင့် မဆိုင်ပါ**။ သင့် API သည် geo-block မရှိသော HTTPS ဖြစ်လျှင် Singapore ဖြစ်စေ Bangkok ဖြစ်စေ **user သည် VPN မခံရ**။


---

## §15. ကွဲလွဲမှု မှတ်တမ်း

| ID | ကွဲလွဲမှု | အခြေအနေ |
|---|---|---|
| `C-01` | **Stack**: NestJS/AWS vs Go/Flutter Web/GCP KMS | **DECIDED** — `[O]-01` |
| `C-02` | **Location**: `RD-006` township-only vs Location doc geohash-7 | **DECIDED** — `[O]-02` (personal) + `[O]-08` (Nearby) |
| `C-03` | **Platform**: "Android First" vs iOS ၃ ခလုတ် vs `RD-024` | **DECIDED** — `[O]-03` (Android + iOS, Global) |
| `C-04` | **NFR / RTO / RPO**: ကိန်းစု ၃ ခု ကွဲ | **DECIDED** — `[O]-10` (§16) |
| `C-05` | **T-21…T-35** — group ၁၉ ခုသာ | **`[GAP]`** — မဖန်တီးရ (`O-15`) |
| `C-06` | **Attestation**: risk signal vs hard gate | **DECIDED** — `[O]-04`, `[O]-05` |
| `C-07` | **`018` migration** အမည် ထပ်နေ | **`[H]`** — repo အသစ်တွင် migration မရှိ |
| `C-08` | **ID namespace**: `D-01…16` vs `D-001…024` | **DECIDED** — `[O]-06` (`RD-` prefix) |
| `C-09` | `O-12` Nearby A1–A3 — အခြား register တွင် `[Q]`၊ ဤ baseline တွင် `[O]-08` | **`[C]` — `[O]-08` ကို ကိုင်** |
| `C-10` | `O-13` Refresh TTL — register တွင် `[Q]`၊ ဤ baseline တွင် `[O]-09` = ၁၅ မိ / ၃၀ ရက် / ၉၀ ရက် | **`[C]` — `[O]-09` ကို ကိုင်** |
| `C-11` | `O-14` NFR — register တွင် `[P]/[Q]`၊ ဤ baseline တွင် `[O]-10` = §16 ၁၇ မက်ထရစ် | **`[C]` — `[O]-10` ကို ကိုင်** |

---

## §16. Performance & Reliability Targets — `[O]-10` (2026-12-15)

ကိန်းစု ၃ ခု ကွဲနေရာမှ တစ်ခုတည်း ရွေးသည်။ **ဤတန်ဖိုးများသည် ပစ်မှတ် (TARGET) ဖြစ်သည်၊ တိုင်းတာပြီး မဟုတ်သေး** — `PERF-15` အရ artifact မရှိဘဲ PASS မသတ်မှတ်ရ။

| အလွှာ | မက်ထရစ် | ပစ်မှတ် | တိုင်းတာပုံ |
|---|---|---|---|
| API | GraphQL p95 (media မပါ) | **≤ 300 ms** | edge + service percentile |
| API | Auth p95 (provider exchange) | **≤ 500 ms** | service percentile |
| API | Availability (30 ရက်) | **99.5%** | 5xx + connection failure ratio |
| Feed | For You / Nearby server p95 | **≤ 300 ms** | query + serialization |
| Feed | feed ပထမ content ပြချိန် | **≤ 1.5 s** | device trace |
| App | cold start → ပထမ frame | **≤ 1.5 s** | profile build |
| App | cold start → cached feed | **≤ 2.5 s** | mid-range Android |
| App | frame rate | **60 FPS**၊ jank **< 1%** frames > 16 ms | DevTools |
| App | chat local echo | **≤ 100 ms** | instrumented |
| Chat | delivery p95 (online) | **≤ 2 s** in-app / **≤ 3 s** SLO | synthetic probe |
| App | crash-free sessions | **≥ 99.8%** (halt floor 99.5%) | Play vitals / Sentry |
| App | APK size (arm64) | **≤ 30 MB** | `--analyze-size` |
| Media | upload success (presign→complete) | **≥ 99%** | metrics |
| Data | **RPO** | **≤ 5 min** | WAL archiving / PITR |
| Data | **RTO** | **≤ 60 min** | restore drill |
| Moderation | first response | P1 **≤ 4 h** / P2 ≤ 24 h | SLA timer |
| Privacy | deletion completion (T0 → purge) | **≤ 30 ရက်** | job audit |
| Privacy | backup purge (T0 → backup) | **≤ 35 ရက်** | backup expiry audit |

**အခြေခံကျကျ ရှင်းလင်းချက်:** 99.5% သည် single-VPS + blue/green အဆင့်အတွက် ရနိုင်သော်လည်း 99.9% မဟုတ်။ HA မရှိဘဲ 99.9% ကတိမပေးရ။ RPO 5 မိနစ်သည် PITR အပေါ် မူတည်သည် — backup မစစ်ဆေးရင် ဤကတိ မတည်ဘူး။

---

## §17. Test Baseline

| အစု | အခြေအနေ |
|---|---|
| **T-1…T-20** (v1.2 §19) | ✅ ရှိ — `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` §၁၃ ဇာတ်ကွက်အတိုင်း အတိအကျ။ ဤစာရွက်တွင် ပြန်မရေးပါ |
| **T-21…T-35** (v1.3) | **`[GAP]` + `[Q]` (`O-15`)** — နံပါတ်မပါ၊ အဓိပ္ပာယ်လည်း မပါ။ **မဖန်တီးရ။** မူရင်းရလာမှ ထည့်မည် |
| QR (v1.3 corpus) | expiry / replay / old-device confirm fail / new device guest → reject |
| **Premium** | **`[P]`/`[Q]`** — `RD-021` OPEN ဖြစ်သောကြောင့် **အတည်ပြုထားသော requirement အဖြစ် မဖော်ပြ**။ `[P]` = receipt server validate / restore / duplicate account / refund / cancel |
| Identity DoD | T-1…T-20 အားလုံး၊ HMAC hash စစ်၊ Google/Apple token verify၊ privacy policy |
| **Deletion & Retention** (`[O]-15`) | T0 → purge ≤ T0+30 · backup ≤ T0+35 · financial ၅ နှစ် ကျန် · legal hold ရပ်ဆိုင်း · 3-year tier မရှိ |

---

## §18. ပွင့်နေသော မေးခွန်း

| ID | မေးခွန်း | အခြေအနေ |
|---|---|---|
| `O-1` | Premium restore | `[Q]` — **ကျန်: grace period** (§18.2) |
| `O-2` | Data purge ကာလ | `[Q]` — **ကျန်: `D-09` legal** (§18.2) |
| `O-3` | Cooldown ကို provider identity အပေါ် ထည့်မလား (`D-12`) | `[Q]` — **ဆိုင်းငံ့**၊ `[P]-O13` (§11) အတည်ပြုရန် စောင့် |
| `O-4` | `D-09` ကာလ ၃ ခု | `[Q]` — **ကိန်း ထုတ်ပြီး၊ legal စစ်ရန်** (§18.2) |
| `O-5` | Location residual | `[Q]` — **ကျန် ၄ ခု** (§18.2) |
| `O-6` | Store payments | `[Q]` — **ကျန်: billing path** (§18.2) |
| `O-7` | T-21…T-35 | `[GAP]` — **corpus တွင် မရှိ** (§18.2) |
| `O-8` | Dashboard runtime | ✅ `[O]-01` |
| `O-9` | Host region | ✅ **`[O]-11`** — Singapore |
| `O-10` | iOS ထွက်ရှိချိန် | `[O]-03` အရ scope ပြီး၊ **အစီအစဥ်သာ** ကျန် |
| `O-11` | `applicationId` ↔ Play Console | `[Q]` — Owner၊ **domain ချိတ်ပြီးမှ** |
| `O-12` | Nearby Discovery A1–A3 | ✅ `[O]-08` — ဆက်ထားမည် |
| `O-13` | Session refresh TTL | ✅ `[O]-09` — ၃၀ ရက် / absolute ၉၀ ရက် |
| `O-14` | NFR + RTO/RPO | ✅ `[O]-10` — §16 |
| `O-15` | T-21…T-35 scope | `[GAP]` — **`O-7` နှင့် တူညီသည်**၊ ပေါင်းစည်းထား |
| `O-16` | App Attest ကို provider အဖြစ် အတည်ပြုမလား | ✅ **`[O]-12`** — ထည့်မည် (risk signal) |
| `O-17` | မြန်မာ Cybersecurity Law မှတ်ပုံတင်ခြင်း (`LEG-01`) | `[Q]` — ရှေ့နေ |

### §18.1 `applicationId` ဆိုင်ရာ စည်းမျဉ်း (`O-11`)

**Domain ချိတ်ဆက်မှု မလိုအပ်ပါ** — Google သည် package name အတွက် domain ပိုင်ဆိုင်မှု မစစ်ပါ။ လိုအပ်သည်မှာ **ကမ္ဘာ့အဆင့် uniqueness** နှင့် **developer identity verification** သာ။ [Registering Play package names](https://support.google.com/googleplay/android-developer/answer/16984799?hl=en)

| ID | စည်းမျဉ်း |
|---|---|
| `APK-01` | Play Console သို့ **ပထမဆုံး upload** လုပ်ပြီးနောက် `applicationId` ကို **ပြောင်းလို့ မရ**၊ ပြန်လည် အသုံးချလို့လည်း မရ။ |
| `APK-02` | `O-11` မဆုံးဖြတ်မချင်း **Play Console တွင် app မဖန်တီးရ၊ APK/AAB မတင်ရ**။ ကုဒ်ထဲ ပြောင်းလဲနိုင်သည့် အဆင့်တွင်သာ ရှိရမည်။ |
| `APK-03` | ၂၀၂၆-၀၉-၃၀ မှစ၍ Play ပေါ်ရှိ package အားလုံး register ဖြစ်ရမည် — အသစ်တင်သည့် app သည် auto-register ဖြစ်သည်။ |


---

### §18.2 Corpus Reconciliation — ဖြေပြီးသားကို ပြန်မမေးရ

**မူဝါဒ:** အောက်ပါ ၆ ခုကို **အစမှ ပြန်မေးမည် မဟုတ်**။ Corpus က ဖြေပြီးသားကို အခြေခံပြီး **ကျန်တာသာ** ဖော်ပြသည်။

| ID | Corpus က ဖြေပြီး (အထောက်အထား) | ကျန်တာ (residual) | ဘယ်သူ |
|---|---|---|---|
| `O-1` | `D-07` (entitlement = `account_id`၊ receipt ကို server verify)။ `IDENTITY-TECH-SUMMARY.md` §6.5 Restore Purchases။ `CONSOLIDATED-BUILD.md` လိုင်း ၂၃၄ — `appAccountToken` / `obfuscatedAccountId`၊ `UNIQUE (store, store_txn_hash)`၊ "merge မလုပ်"။ လိုင်း ၆၇ — cross-platform Premium **v1 တွင် မပါ** | **Grace period ပြန်ရုပ်သိမ်းခွင့်** တစ်ခုသာ (လိုင်း ၂၃၄ အဆုံးတွင် "ဆုံးဖြတ်ရန် ကျန်") | Product |
| `O-2` | `D-05` (binding + identity ဖြုတ်၊ ထိုဖုန်းတွင် ၃၀ ရက် ကန့်သတ်)။ §5.2 purge အဆင့်: T0 / T0+30 / backup ≤ 35 ရက်။ `D-11` evidence vault ၃၀ + appeal ၃၀ | `D-09` ကို **Legal အတည်ပြုချက်** သာ | Legal |
| `O-4` | ကာလ ၃ ခု **မူရင်းမှ ထုတ်ယူပြီး**: ① T0 (ချက်ချင်း) ② T0+30 (hard purge) ③ backup ≤ 35 ရက် — `CONSOLIDATED-BUILD.md` လိုင်း ၂၁ နှင့် ၂၅၁–၂၅၂ | ကိန်း ၃ ခုကို **Legal စစ်** သာ | Legal |
| `O-5` | `[O]-08` က `LOCATION-NEARBY.md` §12 ကွက် ၁ (geohash vs H3)၊ ၂ (jitter ၁ ပတ်)၊ ၄ (band ၅ ခု) ကို **ဖြေပြီး** | **ကွက် ၃၊ ၅၊ ၆၊ ၇** — background location၊ P2P "10 GB" ကတိ၊ transfer history သိမ်းမလား၊ Radar ကို Social တွင် မြင်စေမလား | Owner |
| `O-6` | `D-07` + လိုင်း ၂၃၄: server verify၊ `appAccountToken`/`obfuscatedAccountId`၊ UNIQUE txn၊ cross-platform မပါ၊ cancel ကို **user ကိုယ်တိုင်** လုပ် | **billing path** (Play Billing vs StoreKit) + business policy | Owner + counsel |
| `O-7` | **corpus ၈ ဖိုင်ထဲ T-21…T-35 မရှိ** (စစ်ပြီး)။ `IDENTITY-TECH-SUMMARY.md` လိုင်း ၅၃၃ တွင် **ရည်ညွှန်းချက်သာ** ရှိ | မူရင်းဖိုင်။ **မရှိလျှင် ဖန်တီးလို့ မရ** (`REL-14`) | Owner |

**`RD-021` မှတ်ချက်:** ဤ ID သည် corpus ၈ ဖိုင်ထဲ **မပါ** (စစ်ပြီး) — R2 corpus တွင်သာ ရှိသည်။ ကိုးကားရာတွင် ထို corpus ကို စစ်ရမည်။


---

## §19. Repository အခြေအနေ (2026-12-15 10:54)

| အချက် | အခြေအနေ |
|---|---|
| Repo | `C:\Users\KoMaw\Documents\nexus-production` |
| `main` | commit ၄ ခု — `37e0f99` (Rev A establish) → `150b52a` (Rev B PARTIAL, tag `v2.0-revB-partial`, `origin/main`) → `df80aea` (corpus) → `4dbfa78` (rules) → `6fd84bf` (aliases) |
| `origin/main` | `150b52a` — ဒါကြောင့် **local က ၄ commit ကျော်နေသည်၊ push မလုပ်ရသေး** |
| Rules | `rules/` — ဖိုင် ၉ ခု (`RULES.md`, `SHA256SUMS`, `00`…`06`)၊ hash စစ်ပြီး အားလုံး OK |
| Plan | `docs/COMMIT-PLAN.md` (Rev 3)၊ `docs/archive/` ထဲ duplicate |
| Owner corpus | `Baseline/` — `.md` ၈ ခု + `SHA256SUMS` (၈ ခုအတွက်သာ ပြန်တွက်ပြီး) + `[H]/` |
| Recovery zip | `Baseline/[H]/recovery/owner-corpus-8-files.zip` — SHA-256 `e5fb52cb…c2049cc5` |
| Archive | `Baseline/[H]/NEXUS-BASELINE-v1.0.md` (Rev D၊ ၁,၁၈၉ လိုင်း / ၈၂,၆၂၀ bytes၊ SHA-256 `d4ef3d45…8e7f96`) |
| Archive | `Baseline/[H]/` — v1.0, Rev A, Rev C, Rev C.1 (၄ ဖိုင်) + `recovery/` zip |
| Archive (old repo) | `C:\Users\KoMaw\Documents\nexus-archive\nexus-production_1def493_2026-12-14` — မထိရ |

**နောက်အဆင့် (ခွင့်ပြုပြီးမှသာ):** Rev C ကို `NEXUS-BASELINE-v2.0.md` အဖြစ် commit → Rev A/Rev B ကို `[H]` → `[Q]` များ ဖြေ → §21 လက်မှတ် → `FROZEN` → push (သီးခြားခွင့်ပြုချက်)။

---

## §20. ဆုံးဖြတ်ချက် အခြေအနေ

| # | ကိစ္စ | အခြေအနေ |
|---|---|---|
| 1 | Stack (`C-01`) | ✅ `[O]-01` — Go + GraphQL BFF + Flutter Web + GCP KMS |
| 2 | Location (`C-02`) | ✅ `[O]-02` + `[O]-08` — township-only profile / Nearby geohash-7 |
| 3 | Platform (`C-03`) | ✅ `[O]-03` — Android + iOS, Global |
| 4 | Session (`O-13`) | ✅ `[O]-09` — ၁၅ မိနစ် / ၃၀ ရက် / ၉၀ ရက် absolute |
| 5 | Attestation (`C-06`) | ✅ `[O]-04` + `[O]-05` + `[O]-12` (§5) |
| 6 | NFR (`C-04`) | ✅ `[O]-10` — §16 |
| 7 | Store payments (`RD-021`) | `[Q]` — OPEN ဆက် (`[O]-07`) |
| 8 | T-21…T-35 | `[GAP]` — `O-15` |
| 9 | Legal (`D-09`, `D-11`) | `[Q]` — `O-4` |
| 10 | ID namespace (`C-08`) | ✅ `[O]-06` — `RD-` prefix |
| 11 | Host region (`O-9`) | ✅ `[O]-11` — Singapore (`asia-southeast1`) |
| 12 | `applicationId` (`O-11`) | `[Q]` — **Play upload မလုပ်ရ** ဆဲ (`APK-02`) |
| 13 | App Attest provider | ✅ `[O]-12` — risk signal |
| 14 | မြန်မာ Cyber Law မှတ်ပုံတင်ခြင်း | `[Q]` — `LEG-01` / `O-17` |
| 15 | Cooldown (`O-3` / `D-12`) | `[Q]` ဆိုင်းငံ့ — `[P]-O13` (§11) |

**`[O]-01…12` လက်မှတ်ထိုးပြီး (`KOMAW / Owner`, 2026-12-15)။** ဖြေရန် ၉ ခု ကျန် (`O-10` အစီအစဥ်အပါ) — အားလုံး ဖြေပြီးမှ `FROZEN`။


---

## §21. Ratification

| ကဏ္ဍ | ဆုံးဖြတ်ချက် | အတည်ပြုသူ | နေ့စွဲ |
|---|---|---|---|
| Identity / Security | `INV-01…25` | KOMAW (Owner) | 2026-12-15 |
| UX / Product | `UX-01…14` | KOMAW (Owner) | 2026-12-15 |
| Stack | `[O]-01` | KOMAW (Owner) | 2026-12-15 |
| Location — profile | `[O]-02` | KOMAW (Owner) | 2026-12-15 |
| Platform | `[O]-03` | KOMAW (Owner) | 2026-12-15 |
| Attestation | `[O]-04`, `[O]-05` | KOMAW (Owner) | 2026-12-15 |
| ID namespace | `[O]-06` | KOMAW (Owner) | 2026-12-15 |
| Store payments | `[O]-07` | KOMAW (Owner) | 2026-12-15 |
| Nearby Discovery | `[O]-08` | KOMAW (Owner) | 2026-12-15 |
| Session | `[O]-09` | KOMAW (Owner) | 2026-12-15 |
| NFR / RTO / RPO | `[O]-10` | KOMAW (Owner) | 2026-12-15 |
| Host region | `[O]-11` | KOMAW (Owner) | 2026-12-15 |
| Device limit | `[O]-14` | KOMAW (Owner) | 2026-12-15 |
| iOS attestation | `[O]-12` | KOMAW (Owner) | 2026-12-15 |
| Legal | `D-09`, `D-11` | — | — |

**လက်မှတ် ပြီးသမျှ:** `[O]-01…12`၊ `INV-01…25`၊ `UX-01…14`။ **ကျန်သည်:** Legal (`O-4`), `O-11`, `O-15` (= `O-7`), `O-17`, premium/store payments။


---

## §21.1 Revision Log

| Rev | အကြောင်းအရာ | အခြေအနေ |
|---|---|---|
| Rev A–C.8 | drafts — `[O]-01…12`၊ §5 attestation၊ §11 cooldown၊ §14 legal၊ §16 NFR၊ §18.1/18.2 | `[H]` |
| **Rev D** | **consolidated** — section အားလုံး အစမှ ပြန်စီ၊ content မပြောင်း | **current** |
| 2026-12-15 12:58 | `[O]-15` — O-2/LEG-03 Deletion & Retention (Owner). §13.1 အသစ် · `D-09` ✅ · §16 backup purge row · §17 test row · §22.1/§22.2 ပြင်ဆင် · `FIN-01` ၅ နှစ် + `LEG-06` legal hold သီးခြားထား |

> Rev C.1–C.8 ဖိုင်များကို `Baseline/[H]/` ထဲတွင် ထားနိုင်သည်၊ သို့မဟုတ် ဖျက်နိုင်သည် — **ကိုးကားရမည့်အရာက Rev D သာ**။

---

## §22. အတည်ပြုချက် အမျိုးအစား — Owner / Legal / Source / Technical

**မူဝါဒ:** ဤ ၄ မျိုး မတူညီပါ။ Owner ဆုံးဖြတ်ပြီးသားကို ထပ်မမေးရ။ Legal အထောက်အထား မရှိသေးတာကို အတည်ပြုပြီးဟု မရေးရ။ Source မရှိတာကို ဖန်တီးရ မဟုတ် — `[GAP]` သာ။

### §22.1 Owner အတည်ပြုပြီး — ထပ်မံ အတည်ပြုခိုင်းရန် မလို

| ID | အတည်ပြုပြီး အကြောင်းအရာ | အခြေခံ |
|---|---|---|
| `O-1` | Premium = `account_id`၊ **Active ၃ device**၊ QR ၁၂၀ စက္ကန့် single-use + biometric၊ server receipt validate၊ subscription တစ်ခု အကောင့် ၂ ခု မတွဲ၊ refund → revoke၊ cancel → verified expiry | `[O]-07`, `[O]-14` |
| `O-2` | Personal location = **township-level** သာ | `[O]-02` |
| `O-5` | Township-only + Myanmar-first/Global-ready + Android/iOS + Radar privacy message | `[O]-02`, `[O]-03` |
| `O-6` | Android = Google Play၊ iOS = App Store၊ server validation၊ `account_id` | `[O]-07` (RD-021 OPEN ဆက်) |
| `O-9` | Singapore `asia-southeast1` | `[O]-11` |
| `O-12` | Nearby A1–A3 ဆက်ထားမည် | `[O]-08` |
| `O-13` | ၁၅ မိနစ် / ၃၀ ရက် / ၉၀ ရက် | `[O]-09` |
| `O-14` | NFR ၁၇ မက်ထရစ် (§16) | `[O]-10` |
| `O-16` | App Attest = risk signal | `[O]-12` |
| `O-2` / `O-4` | Personal Data purge T0+30, backup ≤ T0+35, 3-year tier မရှိ | `[O]-15` |

### §22.2 Legal ကျန် — Owner ထံ မတင်ရ

| ID | လိုအပ်သည် | ဘယ်သူ |
|---|---|---|
| `O-17` | `LEG-01…05` — မူရင်းဥပဒေ + နည်းဥပဒေ | ရှေ့နေ |
| `LEG-W1` | **3-year exception** ရှိမရှိ — written legal opinion (data category + legal basis + period) | ရှေ့နေ — မရမချင်း 3-year tier မဆောက်ရ |

**`O-2` နှင့် `O-4` ပိတ်ပြီ** — `[O]-15` (Owner, 2026-12-15)။ Legal ကျန်သည် **အသစ်ထည့်လိုလျှင်** လိုအပ်သည့် အထောက်အထားသာ။

### §22.3 Source ကျန် — ဖန်တီးလို့ မရ

| ID | လိုအပ်သည် | အခြေအနေ |
|---|---|---|
| `O-7` | T-21…T-35 မူရင်း (file + version + date + provenance) | `[GAP]` — corpus ၈ ဖိုင်တွင် မရှိ (စစ်ပြီး) |

### §22.4 Technical ကျန်

| ID | လိုအပ်သည် | Gate |
|---|---|---|
| `O-11` | `applicationId` / bundle ID — uniqueness + conflict စစ်ပြီး **ပထမ upload မတိုင်မီ** Owner ဆုံးဖြတ်ရမည် | `APK-01`, `APK-02` |

### §22.5 ကွဲလွဲမှု — အခြား register vs လက်မှတ်ပါ `[O]`

အခြား register တွင် `O-12`/`O-13`/`O-14` ကို မဖြေရသေးဟု ပြသည်။ ဤ baseline တွင် ၃ ခုလုံး `[O]-08/09/10` ဖြင့် **2026-12-15 လက်မှတ်တပ်ပြီး** → `C-09`/`C-10`/`C-11`။ **လက်မှတ်ပါ baseline ကို ကိုင်သည်။** သင့်ညွှန်ကြားချက် ရှိမှ ပြောင်းမည်။

### §22.6 Premium Owner Policy — ၁၃ ချက်

1. Entitlement = `account_id` · 2. Active device ≤ ၃ · 3. Phone OTP/SMS/phone-login/phone-change လုံးဝ မပါ · 4. Google / Apple / Guest (platform အလိုက်) · 5. ဖုန်းပြောင်း = QR transfer · 6. QR token single-use၊ ၁၂၀ စက္ကန့် · 7. ဖုန်းဟောင်းမှ biometric/passcode authorization · 8. transfer ပြီး ဖုန်းဟောင်း binding + sessions ပယ်၊ ဖုန်းအသစ် binding · 9. Android = Play၊ iOS = App Store · 10. server-side receipt validation · 11. subscription တစ်ခု အကောင့် ၂ ခု မတွဲ · 12. refund/revocation → entitlement ရုပ် · 13. cancel → renewal ရပ်၊ verified expiry အထိ သုံးခွင့်

---

## Appendix A — ဖိုင် disposition

| ဖိုင် | ဆက်လက် | မှတ်ချက် |
|---|---|---|
| Identity v1.2 | ✅ base | T-1…T-20 |
| Detailed Technical Summary | ✅ base + v1.3 | QR/Premium/Guest အုပ်ချုပ် |
| Building Documents v1.0 | ⚠️ အစိတ်အပိုင်း | UX/nav/lifecycle/D-01…D-16 |
| Location / Nearby | ✅ design | A1–A3 |
| Abuse & Offline | ✅ | — |
| ဆုံးဖြတ်ချက် အတည်ပြုချက် | ✅ UX | — |
| Master Engineering Instructions | `[H]` | — |
| Build Guide v1.0 Draft | `[H]` | — |
| `v1.0` Rev A–E (731) | `[H]` | worktree ဟောင်း anchor |
| `v2.0` English (707) | `[H]` | phone column၊ HMAC အစားထိုးမှု၊ ဖန်တီး test |

## Appendix B — R2 corpus / အဟောင်း မှ လက်ခံ / ပယ်

| အကြောင်းအရာ | ဆုံးဖြတ်ချက် |
|---|---|
| Gates G0–G8၊ evidence ပုံစံ | ✅ လက်ခံ (နည်းပညာ) |
| NFR ကိန်းဂဏန်း | ⚠️ **`[P]`/`[Q]`** — `C-04` အတွက် Option (၁) အကြံပြုချက်သာ (`O-14`) |
| Migration `012`–`019` အမည် | `[H]` — repo အသစ်တွင် migration မရှိ |
| `RD-023` attestation hard gate | **Superseded — `[O]-05`** (`[O]-04` Risk Signal)။ Play Integrity ဆက်ရှိ။ App Attest `[Q]` |
| NestJS/AWS | ❌ `[H]` (`[O]-01` နှင့် ဆန့်ကျင်) |
| Phone OTP / SMS | ❌ လုံးဝ မရ (`INV-01`/`INV-02`) |
| Cloudflare email OTP (admin) | ❌ ဖျက်၊ Google SSO သာ |
| "Phone ↔ account" (`RD-010`) | ❌ `INV-01`/`INV-07` အရ ပယ် |

---

**Next:** `[P]-O13` အတည်ပြု → ဖြေရန် ကျန် ၈ ခု (`O-1`,`O-2`,`O-4…O-7`,`O-11`,`O-17`) → Legal `LEG-01…05` → `FROZEN`။
