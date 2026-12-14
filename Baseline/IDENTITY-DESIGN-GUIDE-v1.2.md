# Nexus Identity စနစ် Design & System Guide (v1.2)

**အခြေအနေ:** Approved Decisions အပေါ် အခြေခံသော Final Revision | **အစားထိုးရန်:** Build Guide §၁၀ (Identity အပိုင်း) နှင့် Preparing Guide §၇.၂ (Account/Privacy အပိုင်း) | **ဖြုတ်ရန်:** Phone OTP နှင့် SMS provider အားလုံး

---

**၁။ ရည်ရွယ်ချက်နှင့် နယ်ပယ်**

ဤစာရွက်သည် Nexus app ၏ အကောင့်ဝင်ရောက်ခြင်း၊ ဖုန်းနှင့် အကောင့်ချိတ်ဆက်ခြင်း၊ logout၊ resume၊ အခြား device မှ ထွက်ခြင်းနှင့် အကောင့်ဖျက်ခြင်း အပိုင်းများကို စနစ်တကျ သတ်မှတ်ထားပါသည်။ စနစ်၏ အခြေခံသဘောတရားမှာ **ဖုန်းသည် ဝင်ပေါက် (device = entry point)** ဖြစ်ပြီး **Gmail သို့မဟုတ် Apple သည် ပိုင်ရှင်သက်သေ (provider identity = key)** ဖြစ်ပါသည်။ အကောင့်၏ တန်ဖိုးသည် ဖုန်းပေါ်တွင် မမှီခိုစေရပါ။

နယ်ပယ်အတွင်း ပါဝင်သော အရာများမှာ device identity၊ provider sign-in (Google၊ Apple)၊ guest အကောင့်၊ session နှင့် token၊ logout/resume၊ အခြား device မှ ထွက်ခြင်း၊ အကောင့်ဖျက်ခြင်းနှင့် cooldown၊ guest ကန့်သတ်ချက်၊ security hardening နှင့် test matrix တို့ ဖြစ်ပါသည်။ နယ်ပယ်အပြင်တွင် Social/Chat/Dating ၏ feature logic များ ဖြစ်ပါသည်။

---

**၂။ ဖွင့်ဆိုချက်နှင့် အခြေခံ စည်းမျဉ်း**

စနစ်တွင် အမှတ်အသား အလွှာသုံးခု ရှိပါသည်။ **Device hash** သည် "ဤဖုန်းက ဘယ်အကောင့်လဲ" ကို ဖြေသော ဝင်ပေါက်ဖြစ်ပါသည်။ **Provider identity** (Google sub သို့မဟုတ် Apple sub) သည် "ဤအကောင့်က ဘယ်သူ့လဲ" ကို ဖြေသော သော့ဖြစ်ပါသည်။ **Account** သည် Nexus အတွင်းရှိ ကိုယ်စားပြုသူ ဖြစ်ပြီး Social၊ Chat နှင့် Dating ဒေတာအားလုံး၏ ပိုင်ရှင်ဖြစ်ပါသည်။

စည်းမျဉ်းအဓိက ၈ ချက်မှာ အောက်ပါအတိုင်းဖြစ်ပါသည်။ ပထမ ဖုန်း ၁ လုံးတွင် binding ၁ ခုသာ ရှိသည်။ ဒုတိယ Provider identity ၁ ခုသည် အကောင့် ၁ ခုသာ ညွှန်သည်။ တတိယ အကောင့် ၁ ခုတွင် provider တစ်မျိုးလျှင် identity တစ်ခုသာ ရှိသည်။ စတုတ္ထ Logout သည် session ကိုသာ ဖျက်ပြီး binding ကို မထိပါ။ ပဉ္စမ "အခြား device မှ ထွက်" သည် resume ခွင့်ကို ပိတ်ပါသည်။ ဆဋ္ဌမ အကောင့်ဖျက်ခြင်းသည် binding နှင့် identity ကို ဖြုတ်ပြီး ထိုဖုန်းတွင် အကောင့်အသစ် ဖွင့်ခွင့်ကို ၃၀ ရက် ကန့်သတ်သည်။ သတ္တမ Phone OTP နှင့် SMS အားလုံးကို အသုံးမပြုပါ။ အဋ္ဌမ iOS တွင် Google ရှိသောအခါ Sign in with Apple ကိုပါ ထည့်ရမည်။

---

**၃။ Device Identity**

Device hash ကို client ဘက်တွင် platform အလိုက် ထုတ်ပါသည်။ Android တွင် `ANDROID_ID` ကို အသုံးပြုပါသည်။ App ကို uninstall ပြီး ပြန်တင်သောအခါ ပြောင်းလဲခြင်း မရှိပါ။ Factory reset တွင်သာ ပြောင်းပါသည်။ iOS တွင် `identifierForVendor` သည် vendor ၏ app အားလုံး ဖျက်သောအခါ ပြောင်းနိုင်သဖြင့် Keychain ထဲတွင် UUID တစ်ခု သိမ်းပြီး အသုံးပြုပါသည်။ Keychain item ကို `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` ဖြင့် သိမ်းပါက iCloud backup မှ အခြားစက်သို့ မကူးပါ။

Server သို့ raw ID ကို TLS ဖြင့်သာ ပို့ပြီး server တွင် `HMAC-SHA256(server_pepper, raw_id)` ကို ထုတ်၍ သိမ်းပါသည်။ ANDROID_ID သည် 64-bit ဖြစ်သဖြင့် pepper မရှိပါက ဒေတာပေါက်ကြားမှုတွင် ပြန်ရှာဖွေနိုင်ပါသည်။ Pepper ကို Secret Manager တွင်သာ ထားပါ။ Pepper ပြောင်းရန် လိုပါက migration plan ကို ကြိုတင်ရေးထားပါ။

---

**၄။ ဒေတာဇယား**

ဇယား လေးခုနှင့် cooldown ဇယား တစ်ခု ရှိပါသည်။ `accounts` တွင် အကောင့် အခြေအနေကို သိမ်းပါသည်။ `auth_identities` တွင် Google သို့မဟုတ် Apple identity ကို အကောင့်တစ်ခုသို့ ချိတ်ပါသည်။ `device_bindings` တွင် device hash နှင့် အကောင့်ကို ချိတ်ပြီး resume ခွင့်ကို သိမ်းပါသည်။ `sessions` တွင် logout ဖြင့် ဖျက်ရသော session များကို သိမ်းပါသည်။ `device_cooldowns` တွင် အကောင့်အသစ် ဖွင့်ခွင့် ပိတ်ထားသည့် အချိန်ကို သိမ်းပါသည်။

`device_bindings` ၏ PK သည် "ဖုန်း ၁ = binding ၁" ကို ပြဋ္ဌာန်းပါသည်။ `auth_identities` ၏ PK သည် "Gmail/Apple ၁ = အကောင့် ၁" ကို ပြဋ္ဌာန်းပါသည်။ `UNIQUE (account_id, provider)` သည် အကောင့်တစ်ခုတွင် Gmail နှစ်ခု မချိတ်နိုင်ကြောင်း ကာကွယ်ပါသည်။ Phone column သည် မည်သည့်ဇယားတွင်မှ မရှိတော့ပါ။

---

**၅။ ဝင်ရောက်ခြင်း ဆုံးဖြတ်ချက် Logic**

App ဖွင့်သည့်အခါ device hash ဖြင့် ဆုံးဖြတ်ပါသည်။

Sign-in ပြုလုပ်သည့်အခါ provider identity ဖြင့် ဆုံးဖြတ်ပြီး device hash ကို ညှိပါသည်။

အခြေအနေ ၁၀ တွင် guest ကို ဖျက်ပြီးမှ ဝင်ရခြင်းသည် Settings > Account > အကောင့်ဖျက်ခြင်း မှတစ်ဆင့် ကိုယ်တိုင် လုပ်နိုင်ပါသည်။ Cooldown သည် **အကောင့်အသစ် ဖွင့်ခြင်းကိုသာ** ပိတ်ပြီး ရှိပြီးသား အကောင့်သို့ ဝင်ခြင်းကို မထိခိုက်ပါ။

---

**၆။ Logout၊ Resume နှင့် အခြား Device မှ ထွက်ခြင်း**

**Logout** သည် `sessions.revoked_at` ကို သတ်မှတ်ပြီး binding ကို မထိပါ။ `resume_allowed` သည် `true` ကျန်ပါသည်။ နောက်ဖွင့်တွင် "ပြန်ဝင်ရန်" ခလုတ် တစ်ခုတည်း ပြပါသည်။ Logout သည် ဖုန်းပိုင်ရှင် ပြောင်းသွားသည့်အခါအတွက် ခေတ္တပိတ်ခြင်းသာ ဖြစ်ပြီး လုံခြုံရေး တားဆီးချက် မဟုတ်ပါ။ UI တွင် ဤအချက်ကို confirm dialog တွင် ရှင်းပြပါ။

**အခြား device အားလုံးမှ ထွက်ရန်** လုပ်ဆောင်ချက်သည် Google သို့မဟုတ် Apple ချိတ်ထားသော အကောင့်အတွက်သာ ရရှိပါသည်။ Guest တွင် သက်သေ မရှိသဖြင့် ဤလုပ်ဆောင်ချက် မရှိပါ။ လုပ်ဆောင်ချက်က (က) လက်ရှိ device မှလွဲ၍ `sessions` အားလုံးကို revoke လုပ်ပြီး (ခ) အခြား bindings များ၏ `resume_allowed` ကို `false` ထားပါသည်။ ထို device များတွင် ပြန်ဝင်လိုပါက Google သို့မဟုတ် Apple ဖြင့်သာ ဝင်နိုင်ပါသည်။ ဖုန်းခိုးခံရသူသည် အခြား device မှ Google/Apple ဖြင့် ဝင်ပြီး ဤလုပ်ဆောင်ချက်ကို နှိပ်နိုင်ပါသည်။

---

**၇။ အကောင့်ဖျက်ခြင်းနှင့် Cooldown**

အကောင့်ဖျက်သောအခါ (က) `accounts.status` ကို `deleted` ပြောင်းခြင်း၊ (ခ) `auth_identities` အားလုံးကို ဖျက်ခြင်း၊ (ဂ) `device_bindings` အားလုံးကို ဖျက်ခြင်း၊ (ဃ) `sessions` အားလုံးကို revoke လုပ်ခြင်းနှင့် (င) ထို bindings များ၏ device hash အတွက် `device_cooldowns` ကို ၃၀ ရက် သတ်မှတ်ခြင်း ပြုလုပ်ပါသည်။

ဖျက်ပြီးနောက် Google/Apple ပိုင်ရှင်သည် cooldown မရှိသော device တွင် အကောင့်အသစ် ဖွင့်နိုင်ပါသည်။ Cooldown ၏ ရည်ရွယ်ချက်မှာ ဖျက်ပြီးချက်ချင်း အကောင့်အသစ် အမြန်ဖန်တီးခြင်း (spam, ban ရှောင်ခြင်း) ကို နှောင့်နှေးစေရန် ဖြစ်ပါသည်။ Cooldown ကို rate limit အဖြစ် သီးခြားထားပြီး အကောင့်ဖျက်ခွင့်ကို မထိခိုက်ပါ။ Data purge ကာလ (ဥပမာ ၃၀ ရက်) နှင့် report evidence ထိန်းသိမ်းမှုကို ဥပဒေကျွမ်းကျင်သူနှင့် အတည်ပြုပါ။

---

**၈။ Phone OTP နှင့် SMS ဖယ်ရှားခြင်း**

Phone OTP နှင့် SMS provider ကို စနစ်တစ်ခုလုံးမှ ဖယ်ရှားပါသည်။ ဤဖယ်ရှားမှုသည် Build Guide နှင့် Preparing Guide ၏ အောက်ပါ အပိုင်းများကို ထိခိုက်ပါသည်။

| နေရာ | ဖယ်ရှား/ပြင်ဆင်ချက် |
| --- | --- |
| `users.phone` နှင့် phone column အားလုံး | ဖယ်ရှား။ Identity မှာ `accounts` + `auth_identities` ဖြစ်သည် |
| Auth endpoints `/auth/otp/send`, `/auth/otp/verify` | ဖျက်။ `POST /auth/google`, `POST /auth/apple`, `POST /auth/guest` ဖြင့် အစားထိုး |
| Settings > Account > Phone ပြောင်းရန် / Phone Number | ဖျက်။ Linked accounts (Google/Apple) ဖြင့် အစားထိုး |
| Privacy > Phone မြင်ခွင့် | ဖျက် |
| Friend suggestions (phone contact sync) | ဖျက်။ Mutual friends, groups နှင့် shared interests ဖြင့် ပြန်တွက်ပါ။ Product tradeoff အဖြစ် မှတ်ပါ |
| SMS provider, OTP hash table, rate limit ပုံစံ | ဖျက်ပါ။ OTP ဆိုင်ရာ code, env variable နှင့် budget အားလုံးကို ဖယ်ပါ |
| Budget | SMS ကုန်ကျစရိတ် (USD 100–500/လ) ကို ဖယ်ပြီး budget ကို ပြန်တွက်ပါ |
| Sprint 1 scope | OTP ကို ဖယ်၍ Google + Apple + Guest သာ ထည့်ပါ |

Phone OTP ကို ဖယ်ခြင်းဖြင့် fake account ကို ကာကွယ်ရန် Google/Apple identity နှင့် §၁၀ ရှိ hardening ကိုသာ အားထားရပါမည်။

---

**၉။ Sign in with Apple (iOS)**

iOS တွင် Google sign-in ကို ထည့်သောအခါ App Store မူဝါဒအရ Sign in with Apple ကိုလည်း ထည့်ရပါမည်။ iOS Welcome screen တွင် Google၊ Apple နှင့် guest ခလုတ် ၃ ခု ရှိပါမည်။ Android တွင် Google နှင့် guest ခလုတ် ၂ ခု ရှိပါမည်။

Apple `sub` ကို server ဘက်တွင် identity token (JWT) ၏ signature (Apple public key), `iss`, `aud` (Bundle ID) နှင့် `exp` ကို စစ်ပြီးမှသာ သိမ်းပါသည်။ "Hide My Email" ဖြင့် relay email ရွေးလျှင် email ကို identity အဖြစ် မသုံးပါ။ Email ကို notification အတွက် လိုအပ်မှသာ သိမ်းပါ။ Android Gmail နှင့် iPhone Apple ကို မတူသော identity များ ဖြစ်ပါသည်။ Google sign-in ကို iOS တွင်လည်း ရနိုင်သဖြင့် Android ဖြင့် ဖန်တီးထားသော Google အကောင့်ကို iPhone တွင် Google ဖြင့် ဝင်နိုင်ပါသည်။

---

**၁၀။ Security နှင့် Trade-off ဖော်ပြချက်**

**ဖုန်း hash ၏ အားနည်းချက်:** Device hash သည် ဝင်ပေါက်ဖြစ်သဖြင့် auto-login သည် device hash တစ်ခုတည်းအပေါ် မှီခိုပါသည်။ Root ထားသော ဖုန်း သို့မဟုတ် emulator ဖြင့် hash ကို အတုပြုနိုင်ပါသည်။ ဤအားနည်းချက်ကို ရိုးရိုးသားသား လက်ခံပြီး အောက်ပါနည်းဖြင့် လျှော့ချပါသည်။

ပထမ **Play Integrity (Android) နှင့် App Attest (iOS)** ကို အကောင့်အသစ်ဖန်တီးခြင်း၊ "အခြား device မှ ထွက်" နှင့် အကောင့်ဖျက်ခြင်းတို့တွင် ခေါ်ပါသည်။ ဒုတိယ guest အကောင့်တွင် ငွေပေးချေမှု သို့မဟုတ် premium တန်ဖိုးကို မထည့်ပါ။ တတိယ IP နှင့် device အလိုက် rate limit ဖြင့် အကောင့်အသစ် အမြောက်အမြား ဖန်တီးခြင်းကို ထိန်းပါ။ စတုတ္ထ Guest ၏ ကန့်သတ်ချက် (§၁၂) ကို ထားပါ။

**Device secret အကြောင်း:** Keychain/Keystore ထဲ device secret သိမ်းပြီး resume ကို secret ဖြင့် အတည်ပြုခြင်းက ပိုလုံခြုံသည်။ သို့သော် Android uninstall ပြီးနောက် Keystore ဒေတာ ပျက်နိုင်သဖြင့် "app ဖျက်→ပြန်တင်→မူရင်းအကောင့်" လိုအပ်ချက်နှင့် ဆန့်ကျင်ပါသည်။ ထို့ကြောင့် ယခု spec တွင် ဖုန်း hash သည် ဝင်ပေါက်အဖြစ်သာ ဆက်ထားပါသည်။

**Cooldown အကြောင်း:** Factory reset ဖြင့် ANDROID_ID ပြောင်းသဖြင့် cooldown ကို ကျော်နိုင်ပါသည်။ Cooldown သည် သက်သေ မဟုတ်ဘဲ friction (ထိန်းညှိမှု) ဖြစ်ကြောင်း မှတ်ထားပါ။

**Token:** Access token သည် ၁၅ မိနစ်၊ refresh token သည် rotation နှင့် reuse detection (`family_id`) ဖြင့် ထိန်းပါသည်။ Reuse ဖြစ်သည်ကို တွေ့ပါက family တစ်ခုလုံးကို revoke လုပ်ပါ။ Token ကို iOS Keychain နှင့် Android Keystore တွင်သာ သိမ်းပြီး code, log တွင် မထည့်ပါ။ Google token ၏ `aud` ကို client ID နှင့် စစ်ပါ။

**Transport နှင့် ဒေတာ:** HTTPS/TLS only ဖြစ်ပါသည်။ Provider sub နှင့် device hash ကို plaintext log တွင် မထုတ်ပါ။ Privacy policy တွင် provider sub၊ device hash နှင့် cooldown ကို သိမ်းကြောင်း ဖော်ပြပါ။

---

**၁၁။ Client (Flutter) အကောင်အထည်ဖော်ချက်**

Flutter ၏ `features/auth/` ကို `data/`, `domain/`, `presentation/` ဖြင့် ခွဲပါ။ Device hash ထုတ်ရန် `core/device/device_identity.dart` ကို platform channel ဖြင့် ရေးပါ။ Android တွင် `Settings.Secure.ANDROID_ID` ကို ယူပြီး iOS တွင် Keychain UUID ကို ယူပါ။ Refresh token ကို `flutter_secure_storage` တွင် သိမ်းပါ။ Google အတွက် `google_sign_in` နှင့် Apple အတွက် `sign_in_with_apple` package ကို အသုံးပြုပါ။

App startup တွင် `GET /auth/session` ကို ခေါ်ပြီး ရလဒ်အလိုက် Home, Welcome, Resume သို့မဟုတ် Sign-in-required သို့ သွားပါ။ Network မရှိချိန်တွင် local cache ဖြင့် Home ကို ဖွင့်ပေးပြီး session ကို နောက်မှ အတည်ပြုပါ။

---

**၁၂။ Screen နှင့် User Flow**

**Welcome screen:** Android တွင် "Google ဖြင့် ဝင်ရန်" နှင့် "Guest အဖြစ် စတင်ရန်" ခလုတ်များ၊ iOS တွင် ထို့အပြင် "Apple ဖြင့် ဝင်ရန်" ခလုတ် ရှိပါမည်။ Guest ခလုတ်အောက်တွင် "Gmail သို့မဟုတ် Apple ဖြင့် ချိတ်ထားမှ ကန့်သတ်ချက်များ ပြေပါမည်" ဟု ရှင်းပြပါ။ Cooldown active ဖြစ်နေလျှင် Guest ခလုတ်ကို ပိတ်ပြီး "ဤဖုန်းတွင် အကောင့်အသစ် ဖွင့်ခွင့် ရက် ၃၀ အတွင်း ယာယီပိတ်ထားသည်။ ရှိပြီးသား Google/Apple အကောင့်ဖြင့် ဝင်နိုင်သည်" ဟု ပြပါ။

**Resume screen (logout ပြီးနောက်):** "ပြန်ဝင်ရန်" ခလုတ်နှင့် "အခြားအကောင့်ဖြင့် ဝင်ရန်" ကို ပြပါ။ **Sign-in-required screen (အခြား device မှ ထွက်ပြီးနောက်):** Google/Apple ခလုတ်သာ ပြပါ။

**Settings > Account:** Logout ကို ထားပြီး confirm dialog တွင် "ဤဖုန်းမှ ထွက်မည်။ နောက်တစ်ကြိမ် ပြန်ဝင်ရန် ဤအကောင့်ကို ဆက်ထားပါမည်" ဟု ရှင်းပြပါ။ Linked accounts (Google/Apple) ကို ပြပါ။ **Settings > Security:** "အခြား device အားလုံးမှ ထွက်" ကို ထားပြီး Linked accounts မရှိသူအတွက် ပိတ်ထားပါ။

**Guest ကန့်သတ်ချက်:** Link မပို့နိုင်ပါ။ မသိသူ (stranger) မှ DM မရနိုင်ပါ။ "အခြား device မှ ထွက်" ကို မဖွင့်ပေးပါ။ ၇ ရက်တစ်ကြိမ် သတိပေးချက် တစ်ခုကို စာသားတိုတိုဖြင့် ပြပါ။ ကန့်သတ်ချက်ကို `accounts.status == 'guest'` ဖြင့် policy layer တွင် ထားပြီး chat engine ကို မထိပါ။

---

**၁၃။ Test Matrix**

| # | Test | ရလဒ် | အမျိုးအစား |
| --- | --- | --- | --- |
| 1 | ဖုန်းအသစ်၊ identity မရှိ | Guest အကောင့်ဖွင့်ခွင့် | Unit |
| 2 | ဖုန်းအသစ်၊ Gmail ရှိ၊ အကောင့်ရှိ | အကောင့်ရှိရာ ဝင် | Integration |
| 3 | ဖုန်းအသစ်၊ Gmail ရှိ၊ အကောင့်မရှိ | အကောင့်အသစ် + Gmail ချိတ် | Integration |
| 4 | App ပြန်ဖွင့် | Auto login | E2E |
| 5 | Guest ကို Gmail ချိတ် | အကောင့်တူ၊ recovery ရ | Integration |
| 6 | App ဖျက် → ပြန်တင် (Android နှင့် iOS) | မူရင်းအကောင့် | Device test |
| 7 | Logout | Session ဖျက်၊ resume ပြ | E2E |
| 8 | အကောင့်ဖျက် | Binding ဖြုတ်၊ cooldown သတ်မှတ် | Integration |
| 9 | Gmail ဖြင့် ဖုန်းအသစ်မှ ဝင် | ဝင်နိုင် | E2E |
| 10 | Bind ထားသော ဖုန်းတွင် အခြားအကောင့် (Guest) | Reject၊ guest ဖျက်ပြီးမှ ဝင် | Unit + Integration |
| 11 | Gmail တစ်ခုက အကောင့် ၂ ခု | UNIQUE ကြောင့် ပိတ် | DB constraint |
| 12 | Factory reset | Guest အသစ်၊ Gmail ဖြင့် ပြန်ရ | Device test |
| 13 | အခြား device မှ ထွက် | အခြား device resume မရ၊ Google/Apple တောင်း | Integration |
| 14 | Cooldown ကာလအတွင်း guest ဖွင့် | Reject | Unit |
| 15 | Cooldown ကာလအတွင်း ရှိပြီးသား Gmail အကောင့်ဝင် | ဝင်နိုင် | Integration |
| 16 | iOS Apple sign-in (Hide My Email) | Identity မှန်၊ email မပေါ် | Integration |
| 17 | Apple token audience/signature မမှန် | Reject | Unit |
| 18 | တစ်ချိန်တည်း sign-in နှစ်ခု | Constraint ကြောင့် တစ်ခုသာ အောင် | Concurrency |
| 19 | Refresh token reuse | Family revoke | Integration |
| 20 | Phone/OTP endpoint မရှိကြောင်း | `/auth/otp/*` 404 နှင့် SMS call ၀ ခု | Static/CI check |

Test 10, 13, 15, 18 နှင့် 20 သည် အရေးကြီးဆုံးဖြစ်ပါသည်။

---

**၁၄။ Sprint အလိုက် အကောင်အထည်ဖော်ရန်**

Sprint 0 တွင် ဇယား ၄ ခုနှင့် `device_cooldowns` ကို migration အဖြစ် ရေးပါ။ Pepper ကို Secret Manager တွင် ထားပါ။ Sprint 1 တွင် device hash ထုတ်ခြင်း၊ Google နှင့် Apple sign-in verification၊ `resolve_sign_in`၊ logout၊ resume၊ "အခြား device မှ ထွက်" နှင့် အကောင့်ဖျက်ခြင်း + cooldown ကို ထည့်ပါ။ Phone OTP နှင့် SMS code အားလုံးကို ဖယ်ပါ။ DoD တွင် test 1–20 အားလုံး ပြီးရမည်၊ device hash ကို HMAC ဖြင့် သိမ်းကြောင်း စစ်ရမည်၊ Apple/Google token verification ရှိရမည်၊ privacy policy တွင် ဆိုင်ရာ ဒေတာကို ဖော်ပြရမည် ဟု သတ်မှတ်ပါ။

---

**၁၅။ ဖြေရှင်းရန် ကျန်ရှိချက်များ**

ပထမ **Premium/subscription** ကို App Store/Play Store receipt ဖြင့် restore ပြုလုပ်ရမည်ဖြစ်ပြီး ဖုန်းပြောင်းခြင်းနှင့် identity ကို ဘယ်လို ဆက်စပ်မလဲ ဆုံးဖြတ်ရန် လိုပါသည်။ ဒုတိယ **Data purge ကာလနှင့် report evidence ထိန်းသိမ်းမှု** ကို ဥပဒေကျွမ်းကျင်သူနှင့် အတည်ပြုရန် လိုပါသည်။ တတိယ **Cooldown ကို provider identity အပေါ်လည်း ထည့်မလား** ဆိုသည်ကို ယခု spec တွင် device အပေါ်သာ ထားထားပြီး နောင်ဆုံးဖြတ်ရန် ဖွင့်ထားပါသည်။

---

**အနှစ်ချုပ်**

v1.2 တွင် Phone OTP နှင့် SMS ကို စနစ်တစ်ခုလုံးမှ ဖယ်ရှားပြီး identity ကို Google နှင့် Apple မှသာ ယူပါသည်။ ဖုန်းသည် ဝင်ပေါက်၊ provider သည် သော့ ဖြစ်ပြီး ဇယား ၄ ခုဖြင့် ခွဲထားပါသည်။ Logout သည် session ကိုသာ ဖျက်ပါသည်။ "အခြား device မှ ထွက်" သည် resume ကို ပိတ်ပါသည်။ အကောင့်ဖျက်ခြင်းသည် binding နှင့် identity ကို ဖြုတ်ပြီး ထိုဖုန်းတွင် အကောင့်အသစ် ၃၀ ရက် ကန့်သတ်ပါသည်။ ဖုန်း hash ၏ အားနည်းချက်ကို ဖော်ပြထားပြီး Play Integrity/App Attest ဖြင့် လျှော့ချပါသည်။

နောက်တစ်ဆင့်အနေဖြင့် NestJS Auth module (`resolve_sign_in`၊ Apple/Google verification၊ cooldown middleware) နှင့် Flutter `device_identity.dart` နှင့် auth flow ကုဒ်ကို ရေးပေးနိုင်ပါသည်။