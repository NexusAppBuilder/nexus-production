# Nexus Abuse Logging နှင့် Offline-First ဒီဇိုင်း

## **၁။ Abuse Logging: Device Hash ဖြင့်သာ မှတ်တမ်းတင်ခြင်း**

ဆုံးဖြတ်ချက်အတိုင်း guest အကောင့်အသစ် ဖွင့်ခြင်းနှင့် အကောင့်ဖျက်ခြင်းကို logging လုပ်ပါမည်။ Logging တွင် raw device ID ကို ဘယ်တော့မှ မသိမ်းဘဲ §၃ ရှိ `HMAC-SHA256(pepper, raw_id)` ဖြစ်သော device hash ကိုသာ သုံးပါမည်။ Log ထဲတွင် `account_id` ကို မထည့်ဘဲ device hash ကိုသာ ထည့်ပါ။ ၎င်းသည် တစ်ဦးချင်းကို ပြန်ညွှန်းနိုင်ခြင်းကို လျှော့ချပေးပါသည်။

ဤဇယားဖြင့် "ဖုန်းတစ်လုံးတွင် ၃၀ ရက်အတွင်း guest ဖွင့်ခြင်း/ဖျက်ခြင်း အကြိမ်ရေ" ကို ရေတွက်နိုင်ပြီး threshold ကျော်သော device များကို cooldown (ရွေးချယ်စရာ ဂ) အတွက် သတ်မှတ်ရန် အချက်အလက် ရရှိပါမည်။ ပုံမှန်အသုံးပြုသူတွင် ဤအကြိမ်ရေသည် နည်းပါးမည်ဖြစ်သည်။ Device hash သည် pseudonymous personal data ဖြစ်သဖြင့် privacy policy တွင် ဖော်ပြရမည်၊ retention ကို ၉၀ ရက်ဖြင့် ကန့်သတ်ပြီး ကာလကုန်လျှင် aggregated count သို့သာ ထားပါ။ ထို့အပြင် "ဖျက်ပြီး guest အသစ်" ဆိုသည့် ပုံစံ ဖြစ်မှသာ threshold ဆုံးဖြတ်ရန် ဒေတာ ပေါ်လာမည်ဖြစ်သဖြင့် ဤ logging ကို ၁ လ ကြာ ပုံမှန်ကြည့်ပြီးမှ cooldown policy ကို ပြင်ဆင်ပါ။

---

## **၂။ Offline-First Architecture**

### **၂.၁ Local Data Source ကို အဓိကအချက်အလက်ရင်းမြစ်အဖြစ် သတ်မှတ်ခြင်း**

UI ရှိ ဒေတာအားလုံးကို Drift (SQLite) မှ ဖတ်ပါ။ Network response ကို local DB ထဲ upsert လုပ်ပြီးမှ UI သို့ ပြပါ။ Repository layer တွင် "local ကို အရင်ဖတ်၊ network က နောက်မှ update" ဟု ရေးပါ။ ဤနည်းဖြင့် Feed၊ Chat list၊ Profile နှင့် Settings သည် network မရှိချိန်တွင်ပင် ချက်ချင်းပွင့်ပါမည်။ ဒေတာ ပျောက်ခြင်းမရှိစေရန် မည်သည့် UI action မဆို local DB ထဲ အရင်ရေးပြီးမှ outbox သို့ ထည့်ပါ။

### **၂.၂ Outbox Queue နှင့် Conflict Resolution**

Outbox သည် SQLite ထဲရှိ durable table ဖြစ်ပြီး app ပိတ်သွားလည်း ကျန်နေပါသည်။ Client သည် entity ID ကို UUIDv7 ဖြင့် ကိုယ်တိုင်ထုတ်ပြီး server က idempotent ဖြစ်စေရန် `client_msg_id` ကို အသုံးပြုပါ။ Retry ပြုလုပ်သောအခါ ဒေတာ ထပ်မဝင်စေရန်ဖြစ်ပါသည်။

Conflict ကို ဒေတာအမျိုးအစားအလိုက် မတူစွာ ကိုင်တွယ်ပါ။ **Messages** သည် append-only ဖြစ်ပြီး conflict မရှိပါ။ Server sequence ဖြင့် စီပါ။ **Profile နှင့် Settings** အတွက် field-level merge ကို အသုံးပြုပါ။ ၎င်းကို field တစ်ခုချင်းစီအတွက် Hybrid Logical Clock timestamp ဖြင့် LWW လုပ်ပါ။ ဥပမာ bio ကို ဖုန်း A တွင် ပြင်ပြီး avatar ကို ဖုန်း B တွင် ပြင်ပါက နှစ်ခုလုံး ရပါမည်။ **Post edit** ကို LWW ဖြင့် ထားပါ။ CRDT သည် collaborative text editing အတွက် အဓိကသင့်တော်ပြီး Nexus ၏ MVP အတွက် လိုအပ်ချက် မရှိသဖြင့် ရှုပ်ထွေးမှုကို ရှောင်ပါ။ **Dating** အတွက် swipe ကို queue လုပ်နိုင်သော်လည်း match ဆုံးဖြတ်ခြင်းကို server ပေါ်တွင်သာ လုပ်ပါ။ Premium ဝယ်ယူခြင်းနှင့် restore ကို online သာ ခွင့်ပြုပါ။

---

### **၂.၃ Low-Bandwidth နှင့် ဘက်ထရီသက်သာမှု**

မြန်မာနိုင်ငံ၏ အင်တာနက်အမြန်နှုန်းကို ကြည့်လျှင် speedof.me ၏ တိုင်းတာချက်အရ median real-world download သည် 7.4 Mbps၊ upload 5.2 Mbps နှင့် latency 116 ms ဖြစ်ပြီး ကမ္ဘာ့နိုင်ငံ ၁၁၉ ခု အနက် ၁၀၇ နေရာတွင် ရှိသည် ([Source](https://speedof.me/internet-speed/myanmar))။ ဤကိန်းဂဏန်းသည် crowd-sourced ဖြစ်ပြီး နေရာ၊ ISP နှင့် အချိန်အလိုက် ကွာခြားနိုင်သဖြင့် လက်ခံနိုင်သော ခန့်မှန်းချက်အဖြစ်သာ ယူပါ။ Latency 116 ms သည် WebSocket chat ကို ထိခိုက်နိုင်သဖြင့် reconnect strategy ကို အရေးကြီးစေပါသည်။

**Delta sync** အတွက် entity တစ်ခုချင်းစီအတွက် `sync_cursor` (server sequence သို့မဟုတ် `updated_at`) ကို သိမ်းပြီး cursor ပြီးနောက်ပိုင်း ပြောင်းလဲမှုများကိုသာ ဆွဲယူပါ။ Payload ကို field-level patch အဖြစ် ပို့ပြီး ပြောင်းသော field များသာ ပါစေပါ။ **Media** ကို feed အတွက် thumbnail (WebP) နှင့် full resolution သီးခြားထုတ်ပါ။ Upload ကို chunk ခွဲပြီး resumable ဖြစ်စေပါ။ အရွယ်အစားကြီးသော ဗီဒီယိုကို Wi-Fi သို့မဟုတ် ဖုန်းအားသွင်းနေချိန်တွင်သာ upload လုပ်ရန် ရွေးချယ်ခွင့်ပေးပါ။

**Battery-aware sync** အတွက် Android တွင် WorkManager၊ iOS တွင် BGTaskScheduler ကို အသုံးပြုပါ။ Flutter တွင် `connectivity_plus` ဖြင့် network အမျိုးအစားကို စစ်ပါ။ Retry ကို exponential backoff နှင့် jitter ဖြင့် ပြုလုပ်ပြီး အမြန်ပြန်ကြိုးစားခြင်း (retry storm) ကို ရှောင်ပါ။ ဘက်ထရီ နိမ့်သောအခါ background media upload ကို ရပ်ပြီး text outbox ကိုသာ ဆက်ပို့ပါ။ မီးပြတ်မှုကြောင့် ဖုန်း အားမရှိသော အခါတွင် sync ကို ကန့်သတ်ရန် ဤနည်းသည် အဓိကဖြစ်ပါသည်။

---

### **၂.၄ အော့ဖ်လိုင်း UX**

အသုံးပြုသူ နားလည်နိုင်စေရန် အခြေအနေ ၄ မျိုးကို ရှင်းရှင်းပြပါ။ **Online** တွင် ဘာမျှ မပြပါ။ **Offline** တွင် ထိပ်ဆုံး banner ဖြင့် "အင်တာနက်မရှိပါ။ ပို့ထားသော စာများကို ချိတ်ဆက်သည်နှင့် ပို့ပေးပါမည်" ဟု ပြပါ။ **Syncing** တွင် သေးငယ်သော spinner ကို ပြပါ။ **Failed** တွင် "ပို့မရပါ။ ထပ်ကြိုးစားရန်" ခလုတ်ကို ပြပါ။ Chat message တစ်ခုချင်းစီတွင် နာရီ icon (pending)၊ ✓ (sent)၊ ✓✓ (delivered/read) ဟူ၍ Telegram ၏ ရိုးရှင်းသော ပုံစံကို အသုံးပြုပါ။ Message ကို မပို့ရသေးပါက အသုံးပြုသူ ထင်မှတ်မထားစေရန် ဖျက်ခြင်း/ပြင်ခြင်းကို ခွင့်ပြုပါ။

Offline အခြေအနေတွင် **ပိတ်ထားရမည့် လုပ်ဆောင်ချက်များ** ကို ထင်ရှားစွာ ပြပါ။ Premium ဝယ်ယူခြင်း၊ Dating match ဖြစ်ခြင်း၊ ဖုန်းပြောင်းခြင်း (QR transfer) နှင့် အကောင့်ဖျက်ခြင်းတို့သည် online မှသာ ရနိုင်ပါသည်။ Bluetooth သို့မဟုတ် အနီးအနားကွန်ရက်မှ အော့ဖ်လိုင်းဖုန်းပြောင်းရွှေ့ခြင်းကို မထည့်သွင်းပါ။ ကြိုတင်ပိတ်ထားခြင်းဖြင့် အသုံးပြုသူ ငွေပေးပြီး ပျက်ကွက်ခြင်း သို့မဟုတ် အရေးကြီးအဆင့်ဖြင့် ပျက်ခြင်းကို ကာကွယ်ပါသည်။

မြန်မာနိုင်ငံတွင် offline ဖြင့် အသုံးပြုနိုင်သော app ဥပမာအဖြစ် ShweSar ကို ဖော်ပြထားသော်လည်း ကျွန်ုပ်၏ ရှာဖွေမှုတွင် ယင်း app ၏ လုပ်ဆောင်ချက်နှင့် offline ဒီဇိုင်းကို အတည်ပြုနိုင်သော ရလဒ်များ မတွေ့ရပါ။ ထို့ကြောင့် ထို app ကို reference အဖြစ် မဖော်ပြဘဲ Nexus ၏ ဒီဇိုင်းကို မြန်မာ network အခြေအနေအပေါ်သာ အခြေခံပါ။

---

## **အနှစ်ချုပ်**

Abuse logging ကို device hash ဖြင့်သာ ၉၀ ရက် ထိန်းပြီး threshold ကို ၁ လ ဒေတာကြည့်ပြီးမှ ဆုံးဖြတ်ပါ။ Offline-first ၏ အဓိကမှာ local DB ကို အမှန်တရားအဖြစ် ထားခြင်း၊ outbox ဖြင့် ဆုံးရှုံးမှု မရှိစေခြင်းနှင့် ဒေတာအမျိုးအစားအလိုက် conflict ကို ခွဲကိုင်ခြင်း ဖြစ်ပါသည်။ Delta sync၊ battery-aware scheduling နှင့် ရှင်းလင်းသော sync status UI ဖြင့် 7.4 Mbps အခြေအနေနှင့် မီးပြတ်မှုကို ဖြေရှင်းပါ။ နောက်တစ်ဆင့်အနေဖြင့် Drift schema နှင့် outbox worker (Flutter) ကုဒ်၊ သို့မဟုတ် NestJS sync endpoint (`cursor` နှင့် idempotency ပါဝင်သော) ကို ရေးပေးနိုင်ပါသည်။