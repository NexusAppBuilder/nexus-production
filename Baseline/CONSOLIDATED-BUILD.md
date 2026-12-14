# Nexus Building Documents (v1.0 — Consolidated Build Guide)

**အခြေအနေ:** Approved Decisions အပေါ် အခြေခံသော Consolidated Revision | **ရည်ရွယ်သူ:** Product Owner၊ Designer၊ Developer၊ QA၊ DevOps၊ Legal နှင့် Support | **အစားထိုးရန်:** Build Guide v1.0 နှင့် Identity Guide v1.0–v1.3 အားလုံး

**ဤစာရွက်၏ နယ်ပယ်:** ဤစာရွက်သည် ကုဒ်ရေးသားခြင်းကို မပါဝင်ပါ။ ဆုံးဖြတ်ပြီးသား ဆုံးဖြတ်ချက်များ၊ စနစ်ဖွဲ့စည်းပုံ၊ လုပ်ငန်းစဉ်နှင့် အတည်ပြုရန် ကျန်ရှိချက်များကို စုစည်းထားပါသည်။ ဂဏန်းများ (ငွေကြေး၊ အချိန်၊ ဂဏန်းအကန့်အသတ်) သည် ခန့်မှန်းချက်များသာ ဖြစ်ပြီး အကောင်အထည်ဖော်ချိန်တွင် ပြန်လည်အတည်ပြုရပါမည်။

---

## **အပိုင်း ၀။ အဓိကဆုံးဖြတ်ချက် မှတ်ပုံတင်ခြင်း (Decision Register)**

| ID | ဆုံးဖြတ်ချက် | အခြေအနေ |
| --- | --- | --- |
| D-01 | ဖုန်း = ဝင်ပေါက် (device hash)၊ Gmail/Apple = ပိုင်ရှင်သက်သေ (provider sub) | ✅ အတည်ပြု |
| D-02 | Phone OTP နှင့် SMS အားလုံး ဖယ်ရှား | ✅ အတည်ပြု |
| D-03 | Logout = session ဖျက်သာ၊ binding ကျန် | ✅ အတည်ပြု |
| D-04 | "အခြား device မှ ထွက်" = resume ပိတ်၊ Google/Apple ဖြင့်သာ ပြန်ဝင် | ✅ အတည်ပြု |
| D-05 | အကောင့်ဖျက် = binding + identity ဖြုတ်၊ ထိုဖုန်းတွင် အကောင့်အသစ် ၃၀ ရက် ကန့်သတ် | ✅ အတည်ပြု |
| D-06 | iOS တွင် Google ရှိလျှင် Sign in with Apple ပါ ထည့် | ✅ အတည်ပြု |
| D-07 | Premium entitlement ကို account တွင် ချိတ်၊ Store receipt ကို server မှ verify | ✅ အတည်ပြု |
| D-08 | ဖုန်းပြောင်းခြင်း = QR transfer (token ၁၂၀ စက္ကန့်၊ တစ်ကြိမ်သုံး) | ✅ အတည်ပြု |
| D-09 | Data purge = T0 နှင့် T0+30 ရက်၊ backup သက်တမ်း ၃၅ ရက် (အဆိုပြုချက်) | ⏳ Legal အတည်ပြုရန် |
| D-10 | Drive backup = client-encrypted၊ key ကို server သို့ မပို့ | ✅ အတည်ပြု (Drive scope အတည်ပြုရန် ကျန်) |
| D-11 | Report evidence = restricted vault၊ user Drive တွင် မသိမ်း၊ ပိတ်ပြီး ၃၀ ရက် | ✅ အတည်ပြု (legal hold စည်းကမ်း ကျန်) |
| D-12 | Cooldown = device အပေါ်သာ၊ နောင်ဆုံးဖြတ်ရန် ဖွင့်ထား | ⏳ ဆိုင်းငံ့ |
| D-13 | Abuse logging = device hash သာ၊ raw ID မသိမ်း၊ ၉၀ ရက် | ✅ အတည်ပြု |
| D-14 | Offline-first: local DB အမှန်တရား၊ outbox queue၊ ဒေတာအလိုက် conflict | ✅ အတည်ပြု |
| D-15 | Dating chat = match ဖြစ်မှသာ ဖွင့်၊ opener limit၊ dormant၊ forward ပိတ် | ✅ အတည်ပြု |
| D-16 | Dating အတွက် သီးခြား bottom-tab entry မထား၊ Profile > Privacy > Dating မှ ဖွင့်/ပိတ်နှင့် visibility စီမံ၊ Social နှင့် Dating profile ဒေတာ ခွဲထား | ✅ အတည်ပြု |

---

## **အပိုင်း ၁။ Planning — ရည်ရွယ်ချက်၊ ပစ်မှတ်အသုံးပြုသူ၊ Feature နှင့် Budget**

### **၁.၁ ရည်ရွယ်ချက် (Product Vision)**

Nexus သည် လူမှုကွန်ရက် (Social Feed)၊ ဆက်သွယ်ရေး (Chat) နှင့် ဆက်ဆံရေးရှာဖွေခြင်း (Dating) ကို app တစ်ခုတည်းတွင် ပေါင်းစပ်ပေးသော super app ဖြစ်ပါသည်။ **Vision statement:** "Nexus သည် လူတစ်ဦးချင်းစီ၏ ဆက်ဆံရေးအားလုံးကို လုံခြုံစွာ၊ တစ်နေရာတည်းတွင် စီမံနိုင်စေသော app ဖြစ်သည်။"

**မူဝါဒမူလသဘောတရား (Design Principles):** ပထမ Privacy boundary ဖြစ်ပြီး Social နှင့် Dating ဒေတာကို ခွဲထားသည်။ ဒုတိယ Consent-first messaging ဖြစ်ပြီး Dating တွင် match မဖြစ်မချင်း စကားမပြောနိုင်ပါ။ တတိယ Single codebase, multiple domains ဖြစ်ပြီး Chat engine ကို Social နှင့် Dating နှစ်ခုလုံးက ပြန်သုံးသည်။ စတုတ္ထ Safety by default ဖြစ်ပြီး age gate၊ report/block နှင့် location privacy ကို default အဖြစ် ထားသည်။ ပဉ္စမ Offline-first ဖြစ်ပြီး မြန်မာနိုင်ငံ network အခြေအနေကို ထည့်စဉ်းစားသည်။

### **၁.၂ ပစ်မှတ်အသုံးပြုသူ (Target Users)**

**အုပ်စု ၁ — လူငယ်/အလုပ်သမား (၁၈–၃၅ နှစ်):** မြို့ပြ၊ စမတ်ဖုန်း (Android အများစု) အသုံးပြုသူ၊ နေ့စဉ် social နှင့် chat app သုံးသူ ဖြစ်ပါသည်။ ဥပမာ ကျောင်းသား "မိုး"။ **အုပ်စု ၂ — ဆက်ဆံရေးရှာသူ:** ရေရှည်ဆက်ဆံရေး သို့မဟုတ် မိတ်ဆွေသစ် ရှာနေသူ၊ ဥပမာ ရုံးဝန်ထမ်း "ကိုအောင်"။ **အုပ်စု ၃ — Community/Page ပိုင်ရှင်:** Group နှင့် Page ကို စီမံလိုသူ၊ ဥပမာ "မသန်းနု"။

**မြန်မာ-သီးသန့် ထည့်သွင်းစဉ်းစားချက်:**

- Android အသုံးပြုမှု အများစုဖြစ်သဖြင့် Android ကို ဦးစား ထားပြီး iOS ကို ဒုတိယ priority ထားပါ။ (ရာခိုင်နှုန်းကို launch မတိုင်မီ market data ဖြင့် အတည်ပြုရန်)

- Network: median download ~7.4 Mbps၊ latency ~116 ms (speedof.me crowd-sourced data) ဖြစ်သဖြင့် payload ကို အသေးဆုံးဖြစ်အောင် ဒီဇိုင်းဆွဲမည်

- မီးပြတ်တောက်မှု: offline-first ဖြင့် ဖြေရှင်းမည်

- ဖောင့်/ဘာသာ: မြန်မာ Unicode နှင့် English နှစ်ဘာသာ

- Store: Google Play သည် မြန်မာနိုင်ငံတွင် အဓိက distribution channel ဖြစ်ပြီး Apple App Store ကိုလည်း ထည့်ရမည်

> **အတည်ပြုရန်:** Android/iOS အသုံးပြုမှု အချိုးနှင့် payment method (Premium အတွက် ဆိုင်ရာ store billing) ကို မြန်မာ market data ဖြင့် စစ်ဆေးရန် လိုပါသည်။
> 

### **၁.၃ Feature Scope (MoSCoW)**

**Must have (v1.0 MVP):** Identity (Google/Apple/guest, device binding, logout/resume, အခြား device မှ ထွက်, အကောင့်ဖျက်)၊ QR ဖုန်းပြောင်းခြင်း၊ Profile နှင့် Settings အခြေခံ၊ Friend system၊ Feed (Post, Reaction, Comment၊ ပုံ 0/1/2+ layout)၊ 1:1 chat နှင့် Group chat (offline outbox ပါ)၊ Push notification၊ Dating profile၊ Swipe/Match၊ Dating chat (opener limit, dormant, forward ပိတ်)၊ Block/Report၊ Premium (Restore Purchases ပါ)။

**Should have (v1.1):** Group နှင့် Page စနစ်အပြည့်အစုံ၊ Chat folders၊ Radar/Nearby၊ Media sharing၊ Search၊ Drive backup (encrypted)၊ Abuse logging dashboard။

**Could have (v2.0):** Voice/Video call (WebRTC)၊ Secret chat၊ Stories၊ Channels၊ Premium tier အပိုများ။

**Won't have (v1):** Marketplace၊ Live streaming၊ In-app payment wallet၊ Cross-platform Premium (Android ဝယ် iPhone သုံး)၊ Phone OTP/SMS။

### **၁.၄ MVP နှင့် Release Plan**

v1.0 ကို Android ပထမ၊ iOS ထို့နောက် launch လုပ်ပါမည်။ Soft launch ကို မြို့တစ်မြို့ (ဥပမာ ရန်ကုန်) တွင် အသုံးပြုသူ ၁,၀၀၀ ခန့် ရောက်သည်အထိ လုပ်ပြီး အကဲဖြတ်ပါမည်။ အကဲဖြတ်ချက်အတွက် KPI (§၇.၅) ကို သုံးပါမည်။

### **၁.၅ Budget ခန့်မှန်းချက်**

ဂဏန်းများသည် ခန့်မှန်းချက်ဖြစ်ပြီး USD ဖြင့် ဖော်ပြသည်။ SMS ကုန်ကျစရိတ်ကို ဖယ်ရှားထားပါသည်။

| အပိုင်း | ခန့်မှန်း | မှတ်ချက် |
| --- | --- | --- |
| အဖွဲ့လစာ (၄ လ) | ဆိုင်ရာ | Mobile ၂၊ Backend ၂၊ UI/UX ၁၊ QA ၁၊ DevOps ၁ (လူ ၇ × ၄ လ) |
| Cloud infra (တစ်လ) | USD 300–600 | Compute, RDS, ElastiCache, S3/R2, CDN |
| SMS | **USD 0** | ဖယ်ရှားပြီး |
| Apple Developer | USD 99 / နှစ် |  |
| Google Play Developer | USD 25 (တစ်ကြိမ်) |  |
| Tool (Domain, SSL, Figma, GitHub, Sentry, Analytics) | တစ်လ ~USD 100 |  |
| Legal review | ဆိုင်ရာ | Privacy, Dating စည်းမျဉ်း၊ Data purge၊ evidence retention |
| Penetration test | ဆိုင်ရာ | Launch မတိုင်မီ |
| Contingency | စုစုပေါင်း၏ 15% |  |

---

## **အပိုင်း ၂။ Design — UI/UX၊ Wireframe၊ Prototype နှင့် User Flow**

### **၂.၁ Design Process**

Discover → Define → Ideate → Prototype → Test ငါးဆင့်ဖြင့် လုပ်ပါ။ User interview အနည်းဆုံး ၁၅ ယောက် (မြို့ပြ၊ Android အသုံးပြုသူ အများစု)။ Competitor analysis သည် ပြိုင်ဘက်၏ မျက်နှာပြင်ကို ကူးယူရန် မဟုတ်ဘဲ လူတို့ အဆင်မပြေသည့် အချက်များကို နားလည်ရန်သာ ဖြစ်ပါသည်။

### **၂.၂ Information Architecture**

Bottom tab ငါးခု: **Home၊ Discover၊ Create၊ Chat၊ Profile**။ Notifications ကို Home header ရှိ bell icon မှ ဝင်ပါ။ Dating အတွက် သီးခြား bottom-tab entry မထားပါ။ Dating ကို Profile > Privacy အတွင်းမှ ဖွင့်/ပိတ်ခြင်းနှင့် visibility ကို စီမံပါ။ Dating ပိတ်ထားပါက Dating discovery နှင့် Chat folder ကို မပြပါ၊ သို့သော် Profile > Privacy မှ Dating ဆက်တင်ကို ဝင်ရောက်ပြောင်းလဲနိုင်သည်။ Dating ဖွင့်ထားသူ၏ match chat များကို Chat ရှိ Dating folder သီးခြားဖြင့် ပြပါ။

### **၂.၃ Wireframe လိုအပ်ချက်**

Low-fidelity ကို Figma တွင် ဆွဲပါ။ Wireframe တိုင်းတွင် **empty, loading, error, offline** state ပါရမည်။

- **Home:** Top bar (Search နှင့် Notifications bell ပါ)၊ Stories bar (Could)၊ Post composer၊ Filter tabs (All/Friends/Groups/Pages)၊ Feed list။ Post layout: text-only (background gradient)၊ ပုံ ၁ ပုံ (full-width၊ aspect 4:5 မှ 1.91:1)၊ ပုံ ၂+ (swipe carousel + dot indicator ≤ ၁၀ ပုံ၊ ၁၀ ကျော်လျှင် "၁/၁၂" counter)။ Peek layout ကို composer နှင့် preview တွင်သာ သုံးမည်။ Carousel tap = post detail ဖွင့်ခြင်း။ Auto-play slideshow ကို detail တွင်သာ။
- **Chat list:** Folder tabs (All/Personal/Groups/Channels/Dating/Unread)၊ pinned၊ archived၊ unread badge။ Dating folder ၏ badge သည် Social badge နှင့် ခွဲ။
- **Chat screen:** Header (avatar၊ name၊ verified၊ safety menu)၊ message list (text, photo blur, voice, icebreaker chip)၊ input bar၊ safety banner (ငွေ/link/ပုဂ္ဂိုလ်ရေးအချက်အလက် တောင်းလျှင် သတိပေး)။ Message status: နာရီ (pending), ✓ (sent), ✓✓ (delivered/read)။
- **Dating:** Profile > Privacy > Dating မှ ဖွင့်ပြီးနောက် Card stack, Radar, Nearby list, Likes you, Matches ကို ပြပါ။ Card stack တွင် Like/Pass/Super Like အမှတ်အသားနှင့် Undo (Premium)။
- **Profile:** Photo header (ဘေးတိုက် swipe)၊ info section၊ quick actions (My Posts၊ Friends၊ Groups & Pages၊ Saved Messages)၊ Settings entry။ Dating ကို သီးခြား quick action အဖြစ် မပြဘဲ Profile > Privacy မှ ဖွင့်/ပိတ်ခြင်းနှင့် visibility ကို စီမံပါ။
- **Auth:** Welcome (Android: Google + Guest; iOS: Google + Apple + Guest)၊ Resume, Sign-in-required, Cooldown state။
- **Settings:** Account၊ Privacy & Security (Dating controls အပါအဝင်)၊ Notifications၊ Data & Storage၊ Chat၊ Appearance၊ Devices၊ Language၊ Premium နှင့် Help ဟု ၁၀ ပိုင်း။

### **၂.၄ Design System**

Brand identity (logo, primary/secondary color, typography) ကို ပထမ သတ်မှတ်ပါ။ Color token light/dark နှစ်မျိုး။ Spacing 4px grid။ Component: button, card, avatar, input, bottom sheet, badge, chip, banner။ Figma Variables ဖြင့် စီမံပါ။

**မြန်မာစာ:** Unicode ဖောင့်ကို ရွေးပြီး line height ကို မြန်မာစာအတွက် ပိုကျယ်အောင် သတ်မှတ်ပါ၊ မဟုတ်ရင် ဗျည်း/သရ ထပ်ဖြစ်နိုင်သည်။ မြန်မာဖောင့် render ကို Android နှင့် iOS နှစ်ခုလုံး စမ်းပါ။

**Accessibility:** Text contrast အနည်းဆုံး WCAG AA (4.5:1)။ System font scale ကို ထောက်ပံ့ပါ။ Text overlay ပုံတွင် gradient scrim ထည့်ပါ။ Dot indicator တွင် semantic label ("ပုံ ၂ ပုံအနက် ၁")။ Reduced motion setting ဖွင့်လျှင် crossfade ကို ပိတ်ပါ။

### **၂.၅ Prototype နှင့် User Testing**

Figma prototype ဖြင့် flow သုံးခု: (က) အကောင့်ဖွင့်ခြင်းနှင့် profile ဖြည့်ခြင်း၊ (ခ) post တင်ပြီး friend ကို message ပို့ခြင်း၊ (ဂ) Dating profile ဖန်တီးပြီး ပထမ match ရခြင်း။ User ၅ ယောက်ဖြင့် test ပါ။ မှတ်တမ်းယူရမည့်အချက်: task completion rate, အချိန်, SEQ ခက်ခဲမှုအမှတ်။ Dating opener limit (3 vs 5) နှင့် dormant (7 vs 14 ရက်) ကို test ရလဒ်အပေါ် ဆုံးဖြတ်ပါ။ Design ပြင်ဆင်ချက်ကို development မစမီ ပြီးစေပါ။

### **၂.၆ User Flow (အဓိက)**

**Auth flow:** App ဖွင့် → device hash → binding ရှိ + session ရှိ → Home။ Binding ရှိ + session မရှိ + resume ခွင့်ရှိ → Resume screen။ Resume ခွင့်မရှိ → Sign-in-required။ Binding မရှိ → Welcome။ Welcome မှ Google/Apple → resolve sign-in (guest ချိတ်/ဖုန်းချိတ်/အကောင့်အသစ်/reject) → Home။

**Dating match flow:** Profile > Privacy > Dating ကို ဖွင့် → Dating (ပထမဆုံး onboarding) → Dating profile မရှိ → ဓာတ်ပုံ ၂–၆ ပုံ၊ bio၊ interests၊ prompt → Card stack → Like (မှတ်) / Pass / Super Like (တစ်ရက်ကန့်သတ်) → နှစ်ဖက် Like ဖြစ် → "It's a Match!" → Dating chat (opener ≤ ၃ ခု ဖြေမချင်း၊ icebreaker chip)။ Matches tab မှ chat ဖွင့်။

**ဖုန်းပြောင်း flow:** အဟောင်းဖုန်း Settings > Account > ဖုန်းပြောင်းရန် → biometric confirm → QR (၁၂၀ စက္ကန့်) → အသစ်ဖုန်း scan → redeem → အဟောင်းဖုန်း session revoke။ အသစ်ဖုန်းတွင် guest ရှိလျှင် ပယ်။

---

## **အပိုင်း ၃။ Tech Stack — Frontend၊ Backend၊ Database နှင့် Cloud**

### **၃.၁ ရွေးချယ်မှု စံသုံးခု**

Cross-platform ဖြန့်ချိနိုင်မှု၊ real-time နှင့် feed ကိုင်တွယ်နိုင်မှု၊ အဖွဲ့၏ ကျွမ်းကျင်မှုနှင့် ကုန်ကျစရိတ်။ Offline-first အတွက် local DB နှင့် sync engine ပါဝင်မှုကိုလည်း ထည့်စဉ်းစားပါ။

### **၃.၂ အလွှာအလိုက် ရွေးချယ်မှု**

| အလွှာ | ရွေးချယ်မှု | အကြောင်းပြချက် |
| --- | --- | --- |
| Mobile | Flutter + Riverpod + Drift (SQLite) | Cross-platform၊ custom UI၊ offline cache |
| Network | Dio (REST) + WebSocket client | Auth interceptor, retry |
| Backend | NestJS (TypeScript), Modular Monolith | Type safety, WebSocket Gateway, domain module ခွဲရလွယ် |
| Realtime | Socket.IO + Redis adapter | Chat, presence |
| Queue | BullMQ (Redis) | Push fan-out, NSFW scan, purge job, video transcode |
| Database | PostgreSQL 16 + PostGIS | Relational + geo (`ST_DWithin`) |
| Message scale | PostgreSQL partition ဖြင့် စတင်၊ ScyllaDB ကို volume မြင့်မှ စဉ်းစား |  |
| Cache/Session | Redis (ElastiCache) | Feed cache, presence, rate limit, GEO |
| Search | Meilisearch (သို့) Elasticsearch | User/group/page/post |
| Media | S3 (သို့ Cloudflare R2) + CDN + FFmpeg worker | Thumbnail/full resolution |
| Push | FCM (Android), APNs (iOS) |  |
| Call (v2) | WebRTC + coturn |  |
| Identity verify | Google ID token, Apple identity token (server verify) | §၄ |
| Store verify | Apple App Store Server API, Google Play Developer API | Premium |
| Anti-abuse | Play Integrity (Android), App Attest (iOS) | Sensitive action |
| NSFW | AI image moderation API | Upload ချိန် |
| Infra | AWS (ap-southeast-1 Singapore), ECS Fargate, RDS, ElastiCache, S3, CloudFront, Secrets Manager, KMS | Latency ကို Singapore region ဖြင့် လျှော့ |
| IaC | Terraform (state: S3 + DynamoDB lock) |  |
| CI/CD | GitHub Actions + Fastlane |  |
| Monitoring | Sentry, Prometheus, Grafana |  |
| Product analytics | Firebase Analytics (သို့ Mixpanel) | Consent ရှိမှ |

### **၃.၃ Architecture**

Mobile (Flutter) → API Gateway (JWT verify, rate limit, routing) → modular monolith (Auth, User, Social, Feed, Chat Engine (shared), Dating Core (policy), Media, Notification, Moderation, Store/Entitlement) → PostgreSQL + PostGIS, Redis, Object storage, BullMQ။

**Chat Engine ကို Social/Dating နှစ်ခုလုံး ပြန်သုံးသည်။** Dating Core သည် "ဘယ်သူ chat လုပ်ခွင့်ရှိသလဲ" ဆိုသော policy ကိုသာ ထိန်းသည်။ Dating rule ပြောင်းရင် chat engine ကို မထိရ။

### **၃.၄ Data Model အနှစ်ချုပ်**

- **Identity:**`accounts`, `auth_identities (provider, provider_sub) PK`, `device_bindings (device_hash PK, resume_allowed)`, `sessions (family_id)`, `device_cooldowns`, `transfer_tokens (token_hash)`
- **Entitlement:**`entitlements (store, store_txn_hash) UNIQUE, account_id`
- **Social:**`users`(social profile), `friendships`, `follows`, `posts`, `post_media`, `reactions`, `comments`, `groups`, `group_members`, `pages`, `page_roles`
- **Chat:**`chats (type)`, `chat_members`, `messages (client_msg_id UNIQUE)`
- **Dating (FK မရှိ Social profile သို့):**`dating_profiles (user_id PK)`, `dating_photos`, `dating_prompts`, `swipes (UNIQUE from,to)`, `matches (user_a<user_b, state)`, `dating_settings`
- **Safety:**`blocks`, `reports (legal_hold, retain_until)`, `evidence_items (content_hash)`, `abuse_events (device_hash, 90 ရက်)`
- **Client:**`outbox (UUIDv7, status, next_retry_at)`

Dating profile ကို social profile နှင့် JOIN လုပ်ခြင်းကို application layer မှ ခွင့်ပြုမှသာ ပြုလုပ်ပါ။

### **၃.၅ Tech Stack အတည်ပြုချက်**

Backend အဖွဲ့နှင့် Mobile အဖွဲ့ ကျွမ်းကျင်မှု (TypeScript နှင့် Dart) ကို ရှိမရှိ စစ်ပါ။ Flutter ကို ရွေးချယ်ပြီးပါက Play Store နှင့် App Store အတွက် Flutter build pipeline ကို Sprint 0 တွင် စမ်းပါ။ Singapore region latency ကို မြန်မာမှ ဖုန်းဖြင့် တိုင်းပါ။

---

## **အပိုင်း ၄။ Identity နှင့် Security စနစ် (အဓိကသဘောတရား)**

### **၄.၁ သဘောတရား**

ဖုန်း = ဝင်ပေါက် (device hash)၊ Provider (Google/Apple) = သော့ (ပိုင်ရှင်သက်သေ)။ အကောင့်၏ တန်ဖိုးကို ဖုန်းပေါ် မမှီခိုစေပါ။

### **၄.၂ Device Identity**

Android တွင် `ANDROID_ID` (uninstall/reinstall တွင် ကျန်၊ factory reset တွင် ပြောင်း)။ iOS တွင် Keychain UUID (`kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`၊ iCloud backup မကူး)။ Server သို့ TLS ဖြင့်သာ ပို့ပြီး `HMAC-SHA256(pepper, raw_id)` ကို သိမ်းပါ။ Pepper ကို Secret Manager တွင်သာ။

**အားနည်းချက် (ရိုးရိုးသားသား):** Root/emulator ဖြင့် hash အတုပြုနိုင်သည်။ လျှော့ချနည်း: Play Integrity / App Attest ကို အကောင့်အသစ်ဖန်တီးခြင်း၊ "အခြား device မှ ထွက်"၊ အကောင့်ဖျက်ခြင်းတွင်ခေါ်၊ guest တွင် ငွေတန်ဖိုး မထည့်၊ IP/device rate limit။

### **၄.၃ Sign-in Decision Rules**

- App ဖွင့်: binding မရှိ → Welcome။ Binding + valid session → Home။ Binding + resume ခွင့်ရှိ → Resume။ Binding + resume ခွင့်မရှိ → Sign-in-required။
- Sign-in: (၁) identity/binding နှစ်ခုမရှိ → အကောင့်အသစ် (cooldown စစ်)။ (၂) identity ရှိ၊ binding မရှိ → ဖုန်းချိတ်။ (၃) identity မရှိ၊ binding ရှိ (guest) → guest ကို identity ချိတ်။ (၄) နှစ်ခုလုံးရှိ၊ တူ → ဝင်။ (၅) နှစ်ခုလုံးရှိ၊ မတူ၊ ဖုန်းမှာ identity ရှိသော အကောင့် → binding ရွှေ့ (အဟောင်းကို ပြန်ရနိုင်)။ (၆) နှစ်ခုလုံးရှိ၊ မတူ၊ ဖုန်းမှာ guest → reject ("guest ကို ဖျက်ပြီးမှ ဝင်")။
- Guest ကို ဖျက်ခြင်းသည် Settings > Account > အကောင့်ဖျက်ခြင်း ဖြင့် ကိုယ်တိုင်လုပ်နိုင်ပြီး binding ဖြုတ်ပေးသည်။ Cooldown သည် အကောင့်အသစ် ဖွင့်ခြင်းကိုသာ ပိတ်သည်။

### **၄.၄ Logout / Resume / အခြား device မှ ထွက်ခြင်း**

- **Logout:** session ဖျက်၊ binding ကျန်၊ resume ခွင့်ရှိ။ UI တွင် "ဤဖုန်းမှ ထွက်သည်။ ပြန်ဝင်ရန် ဤအကောင့် ဆက်ထားမည်" ဟု ရှင်းပြ။ Logout သည် လုံခြုံရေး တားဆီးချက် မဟုတ်။
- **အခြား device မှ ထွက်:** Google/Apple ချိတ်ထားသောအကောင့်တွင်သာ။ အခြား session အားလုံး revoke၊ အခြား binding များ `resume_allowed=false` → Google/Apple ဖြင့်သာ ပြန်ဝင်။

### **၄.၅ အကောင့်ဖျက်ခြင်းနှင့် Cooldown**

အကောင့်ဖျက်သည့်အခါ: status=deleted၊ identities ဖြုတ်၊ bindings ဖြုတ်၊ sessions revoke၊ ထို device များအတွက် `device_cooldowns` ၃၀ ရက်။ Cooldown သည် ထိုဖုန်းတွင် **အကောင့်အသစ် guest/ဖွင့်ခြင်း** ကိုသာ ပိတ်သည်။ ရှိပြီးသား Google/Apple အကောင့်ဖြင့် ဝင်ခြင်းကို မထိခိုက်။

**Cooldown ဆုံးဖြတ်ချက် (D-12, ဆိုင်းငံ့):** (က) device သာ (လက်ရှိ) / (ခ) device + provider sub / (ဂ) device + IP/integrity။ Abuse data ရှိမှ ဆုံးဖြတ်။ Logging ကို §၅ အတိုင်း ကောက်ပါ။

### **၄.၆ Sign in with Apple**

iOS တွင် Google ရှိလျှင် Apple ပါ ထည့်ပါ။ Server မှ identity token ၏ signature (Apple public key), `iss`, `aud` (Bundle ID), `exp` ကို စစ်ပါ။ "Hide My Email" ဖြင့် relay email ဖြစ်နိုင်သဖြင့် email ကို identity မသုံးပါ။ Android Gmail နှင့် iOS Apple ကို မတူသော identity များအဖြစ် သတ်မှတ်ပါ။

### **၄.၇ Token နှင့် Transport**

Access token ၁၅ မိနစ်။ Refresh token rotation နှင့် reuse detection (`family_id`) — reuse တွေ့လျှင် family revoke။ Token ကို Keychain/Keystore တွင်သာ သိမ်းပြီး log/code တွင် မထည့်။ Google token ၏ `aud` ကို စစ်။ HTTPS/TLS only။ Provider sub နှင့် device hash ကို plaintext log တွင် မထုတ်။

### **၄.၈ ဖုန်းပြောင်းခြင်း (QR Transfer)**

Transfer token ကို `token_hash` ဖြင့်သာ သိမ်း၊ ၁၂၀ စက္ကန့် သက်တမ်း၊ တစ်ကြိမ်သုံး။ အဟောင်းဖုန်းတွင် biometric/passcode confirm မှသာ အောင်မြင်။ Transaction တစ်ခုတည်း: token used → အဟောင်း binding ဖျက် → အသစ် binding ဖန်တီး → အဟောင်း session revoke။ QR ပြသချိန်တွင် screenshot တားရန် `FLAG_SECURE` (Android) နှင့် secure screen (iOS)။ Rate limit: ၃ မိနစ်တွင် ၂ ကြိမ်ထက် မတောင်း။ အဟောင်းဖုန်းပျောက်လျှင် Gmail/Apple ဖြင့် ဝင်ပြီး "အခြား device မှ ထွက်" ဖြင့် ပြန်ဖြုတ်။

### **၄.၉ Premium နှင့် Store Receipt**

Entitlement ကို account တွင် ချိတ်၊ device တွင် မချိတ်။ Guest တွင် ဝယ်ခွင့် မပေး (Gmail/Apple ချိတ်ရမည်)။ Apple `appAccountToken` နှင့် Google `obfuscatedAccountId` ကို account UUID ဖြင့် သတ်မှတ်။ Restore Purchases (Apple တွင် ခလုတ်မဖြစ်မနေ) → client က receipt/purchase token ပို့ → server က App Store Server API / Google Play Developer API ဖြင့် verify → entitlement ချိတ်။ `UNIQUE (store, store_txn_hash)` — အကောင့် ၂ ခုက တစ်ခုတည်း subscription ကို restore မလုပ်နိုင်၊ ပယ်ပြီး "အခြားအကောင့်နှင့် ချိတ်ပြီးသား" ဟု ပြ၊ merge မလုပ်။ Renewal/cancel/refund ကို Store notification (App Store Server Notifications, Google RTDN) ဖြင့် လက်ခံ။ Cross-platform premium မထောက်ပံ့။ Grace period ပြန်ရုပ်သိမ်းခွင့် ဆုံးဖြတ်ရန် ကျန်။

---

## **အပိုင်း ၅။ Data Purge၊ Evidence နှင့် Abuse Logging**

### **၅.၁ ဒေတာ နေရာသုံးမျိုး**

(က) Nexus server ရှိ လုပ်ငန်းဒေတာ၊ (ခ) အသုံးပြုသူ၏ Drive backup (client-encrypted၊ key ကို Keychain/Keystore တွင်သာ)၊ (ဂ) Nexus ၏ restricted evidence vault။ **Report evidence ကို user Drive တွင် မသိမ်း။**

### **၅.၂ Purge အဆင့်များ (အဆိုပြုချက်)**

| အဆင့် | အချိန် | လုပ်ဆောင်ချက် |
| --- | --- | --- |
| T0 | ချက်ချင်း | status=deleted၊ sessions revoke၊ identities/bindings ဖြုတ်၊ cooldown သတ်မှတ် |
| T0 | ချက်ချင်း | Store subscription ကို user ကိုယ်တိုင် cancel ရန် လမ်းညွှန် (Nexus cancel မလုပ်နိုင်) |
| T0 | ချက်ချင်း (ခွင့်ရှိလျှင်) | Client မှ Drive backup ဖျက် မရလျှင် ကိုယ်တိုင်ဖျက်ရန် အကြောင်းကြား |
| T0 + 30 ရက် | Hard purge | Server profile, post, message, media, dating data ဖျက်။ Legal hold မရှိသော evidence ဖျက် |
| Backup | ≤ 35 ရက် | DB snapshot သက်တမ်း ကုန်ဆုံး၊ ထိုကာလတွင် restore မလုပ်ရန် policy |

ကာလများသည် အဆိုပြုချက်သာ ဖြစ်ပြီး Store မူဝါဒနှင့် ဥပဒေကျွမ်းကျင်သူ အတည်ပြုရမည် (D-09)။

### **၅.၃ Report Evidence**

Restricted vault ဖြင့် moderator နှင့် legal team သာ ဝင်ရောက်။ Access log မှတ်ပါ (ဖတ်သူ၊ အချိန်)။ `content_hash` (SHA-256) ဖြင့် integrity စစ်။ Encryption key ကို KMS တွင်။ Retention: ပိတ်ပြီး ၃၀ ရက်; action ယူလျှင် appeal အတွက် ၃၀ ရက်ထပ်; legal hold ရှိလျှင် ဖျက်ခြင်းရပ်ထား။ Account ဖျက်ပြီးနောက်တွင်လည်း report ဒေတာ vault တွင် ရှိနိုင်ပြီး privacy policy တွင် ဖော်ပြ။

### **၅.၄ Abuse Logging**

`abuse_events (device_hash, event_type, created_at)` — event_type: `guest_created`, `account_deleted`။ Raw device ID မသိမ်း၊ `account_id` မထည့်။ Retention ၉၀ ရက်; ကာလကုန်လျှင် aggregated count သို့သာ။ Threshold ကို ၁ လ ဒေတာကြည့်ပြီးမှ သတ်မှတ် (D-12 ဆုံးဖြတ်ရန် အချက်အလက်)။ Privacy policy တွင် pseudonymous data အဖြစ် ဖော်ပြ။

### **၅.၅ Drive Backup**

Android: Google Drive `appDataFolder` scope (restricted scope verification လိုအပ်)။ iOS: iCloud Drive (CloudKit) နှင့် container ကုန်ကျစရိတ်။ Client encrypt ပြီးမှ upload။ Backup ထဲ profile, settings, (ရွေးချယ်) chat local history ပါနိုင်; Dating match/chat ကို default ပိတ်။ Key ဆုံးရှုံးလျှင် backup ဖွင့်မရကြောင်း အသုံးပြုသူကို ရှင်းပြ။

---

## **အပိုင်း ၆။ Offline-First နှင့် Sync Architecture**

### **၆.၁ Local Data Source ကို အမှန်တရား**

UI ရှိ ဒေတာအားလုံးကို Drift (SQLite) မှ ဖတ်ပါ။ Network response ကို local DB ထဲ upsert ပြီးမှ UI ပြပါ။ Action တိုင်းကို local DB ထဲ အရင်ရေးပြီးမှ outbox ထဲ ထည့်ပါ။ Network မရှိချိန်တွင် Feed, Chat list, Profile, Settings ပွင့်နိုင်ရမည်။

### **၆.၂ Outbox Queue**

SQLite durable table။ Fields: `id` (UUIDv7), `entity`, `op`, `payload_json`, `attempts`, `next_retry_at`, `status (pending | sent | failed)`။ Server-side idempotency ကို `client_msg_id` / UUIDv7 ဖြင့် ပြု၍ retry ဖြင့် ဒေတာ မထပ်စေ။ Retry: exponential backoff + jitter။

### **၆.၃ Conflict Resolution (ဒေတာအလိုက်)**

| ဒေတာ | နည်းလမ်း | မှတ်ချက် |
| --- | --- | --- |
| Messages | Append-only, server sequence | Conflict မရှိ |
| Profile / Settings | Field-level LWW (HLC timestamp) | Field ကွဲလျှင် နှစ်ခုလုံးရ |
| Post edit | LWW |  |
| Swipe | Queue ရ၊ match ဆုံးဖြတ်ချက်ကို server တွင်သာ |  |
| Premium ဝယ်/restore, ဖုန်းပြောင်း, အကောင့်ဖျက် | **Online သာ** | Offline တွင် ပိတ် |

CRDT ကို MVP တွင် မသုံးပါ (collaborative text editing မလို)။

### **၆.၄ Delta Sync**

Entity တစ်ခုချင်းစီအတွက် `sync_cursor` (server sequence သို့မဟုတ် `updated_at`)။ Cursor နောက်ပိုင်း ပြောင်းလဲမှုကိုသာ ဆွဲ။ Payload ကို field-level patch အဖြစ်။ Media: thumbnail (WebP) နှင့် full resolution သီး၊ chunk upload ဖြင့် resumable။ Video upload ကို Wi-Fi သို့မဟုတ် ဖုန်းအားသွင်းနေချိန်သာ (user ရွေးခွင့်)။

### **၆.၅ Battery-aware Sync**

Android: WorkManager၊ iOS: BGTaskScheduler။ `connectivity_plus` ဖြင့် network အမျိုးအစား။ ဘက်ထရီနိမ့်လျှင် background media upload ရပ်၊ text outbox ဆက်။ Sync frequency ကို ကန့်သတ်။ မီးပြတ်ကြောင့် ဖုန်းအားနည်းသော အခြေအနေကို ထည့်စဉ်းစား။

### **၆.၆ Offline UX**

Banner: Offline ("အင်တာနက်မရှိပါ။ ပို့ထားသော စာများကို ချိတ်ဆက်သည်နှင့် ပို့ပေးမည်"), Syncing (သေးငယ် spinner), Failed ("ပို့မရပါ။ ထပ်ကြိုးစား"). Message status: နာရီ/✓/✓✓။ Online-only လုပ်ဆောင်ချက် (Premium, match, ဖုန်းပြောင်း, အကောင့်ဖျက်) ကို offline တွင် ကြိုတင်ပိတ်ပြ။

> **မှတ်ချက်:** ShweSar ကို reference အဖြစ် အတည်မပြုနိုင်ခဲ့ပါ။ Nexus ၏ offline ဒီဇိုင်းကို မြန်မာ network အခြေအနေအပေါ် အခြေခံပါသည်။
> 

---

## **အပိုင်း ၇။ လုပ်ငန်းစဉ်အပိုင်းများ**

### **၇.၁ Development — Agile (Scrum)**

Sprint **၂ ပတ်**။ Sprint Planning, Daily Standup (၁၅ မိနစ်), Sprint Review (demo), Retrospective။ PO က backlog ဦးစား၊ Scrum Master က process။ User story: "As a [user], I want [feature], so that [benefit]" + acceptance criteria။

**Definition of Ready:** Design ပြီး၊ acceptance criteria ရှိ၊ API contract သတ်မှတ်ပြီး၊ dependency ရှင်း။

**Definition of Done:** Code review (approve ၁ ဦး)၊ business logic unit coverage ≥ 70%၊ CI အောင်၊ staging QA pass၊ API spec/README ပြင်ပြီး၊ privacy/data ပါဝင်မှု ဖော်ပြ (ပါလျှင်)။

### **၇.၂ Git Workflow**

Trunk-based with short-lived feature branches။ Branch: `main` (production), `develop` (staging), `feature/NEX-123-dating-swipe`, `bugfix/NEX-456-chat-scroll`, `hotfix/1.0.1-login-crash`။ Feature branch ≤ 2 ရက်။ `main`/`develop` ကို direct push မပြု၊ PR ဖြင့်သာ merge။ Commit: Conventional Commits (`feat(chat): ...`, `fix(dating): ...`)။ PR ≤ 400 လိုင်း၊ ခွဲရန်။ Review ကို ၂ နာရီအတွင်း ပြန်စစ်ရန် team agreement။

Pre-commit (lefthook/Husky): lint + secret scan။ `.env` နှင့် Secret Manager သာ; code ထဲ secret မထည့်။

### **၇.၃ Sprint Plan (အဆိုပြု)**

| Sprint | ကာလ | ပါဝင်ရာ |
| --- | --- | --- |
| Sprint 0 | ၁ ပတ် | Repo, CI skeleton, Design system, DB schema v1 (identity ၄ ခု + device_cooldowns), Pepper ကို Secret Manager |
| Sprint 1 | ၂ ပတ် | Identity: device hash, Google/Apple sign-in, guest, resolve_sign_in, logout/resume, အခြား device မှ ထွက်, အကောင့်ဖျက် + cooldown; Phone OTP ဖယ် |
| Sprint 2 | ၂ ပတ် | Profile အခြေခံ, Friend system, Post + Feed (text, 1 ပုံ, 2+ carousel) |
| Sprint 3 | ၂ ပတ် | Reaction, Comment, Group, Page; QR ဖုန်းပြောင်း |
| Sprint 4 | ၂ ပတ် | 1:1 chat (WebSocket, delivery states, outbox), Push |
| Sprint 5 | ၂ ပတ် | Group chat, Media, Chat folders; Premium (entitlements, restore, notification) |
| Sprint 6 | ၂ ပတ် | Dating profile, Swipe, Match, Match state machine |
| Sprint 7 | ၂ ပတ် | Radar/Nearby (location privacy), Dating chat (opener, dormant, forward ပိတ်), Block/Report |
| Sprint 8 | ၂ ပတ် | Settings အပြည့်အစုံ, Drive backup, purge job, evidence vault retention, abuse logging, Moderation, Hardening |

Sprint 0–8 စုစုပေါင်း ၁၉ ပတ် (~၅ လ ခန့်) + Testing/Launch buffer သီးခြား။ Sprint 2 ၏ carousel tap behavior နှင့် peek layout (composer) ကို Sprint 3 နောက်ပိုင်းတွင် ထည့်နိုင်။

### **၇.၄ Testing**

**Testing pyramid:** Unit (အများဆုံး) → Integration → E2E/UAT (အနည်းဆုံး)။

- **Unit:** Match rule, feed score, privacy check, distance rounding, `resolve_sign_in` ၆ ခုလုံး, cooldown, token rotation။
- **Integration:** PostgreSQL + PostGIS, Redis, WebSocket ကို Testcontainers ဖြင့်။ "A like B, B like A → match + chat ဖွင့်" flow။ Chat နှစ်ယောက် တပြိုင်နက်။ Geo ၅ km အတွင်း/အပြင် dataset။
- **E2E:** Patrol ဖြင့် critical flow ၁၀ ခု (login, post, chat send, swipe, match, block, delete account, QR transfer, restore, logout/resume)။ Android နှင့် iOS အမျိုးအစား အနည်းဆုံး ၃ မျိုးစီ။
- **Performance (k6):** Feed p95 ≤ 300 ms; message delivery ≤ 500 ms (online); cold start ≤ 2.5 s (mid-range Android)။ Concurrent 10,000 user။ Network throttle (7.4 Mbps, 116 ms latency) ဖြင့် test။ Offline/flaky network scenario။
- **Offline tests:** Airplane mode တွင် create/edit/delete; ပြန်ချိတ်သော အခါ replay (idempotency); outbox crash recovery; conflict (profile field) merge; battery saver mode။

**Identity test matrix (၃၅ ခု):** Identity Guide v1.3 §၁၃ + §၈ ပါ test 1–35။ အရေးကြီးဆုံး: 10, 13, 15, 18, 20, 22–29, 33–35။

**UAT:** Beta tester ၃၀–၅၀ (TestFlight နှင့် Google Play closed testing)။ Scenario ကို business လိုအပ်ချက်ဖြင့် တိုက်ဆိုင်။ Severity: Critical/Major/Minor/Cosmetic။ Critical/Major ၀ ခု မှသာ release။ Sign-off: PO + Business owner။

**Security testing:** SAST (SonarQube/Semgrep) CI တွင်၊ dependency (`npm audit`, Dependabot, Snyk)၊ secret scanning (GitHub)။ DAST (OWASP ZAP) ကို ကိုယ်ပိုင် staging တွင်သာ။ OWASP Mobile Top 10 နှင့် API Security Top 10 checklist။ စစ်ရမည်များ: authorization (A ဖြင့် B private data မကြည့်နိုင်)၊ IDOR၊ rate limit၊ OTP မရှိ (endpoint 404 test)၊ TLS၊ Keychain/Keystore သိမ်းဆည်းမှု၊ dating location privacy (coordinate မပေါက်ကြား)၊ QR token single-use၊ entitlement ကို client က မသတ်မှတ်ခြင်း၊ Drive backup key server သို့ မရောက်ခြင်း။ Pen test (ပြင်ပ firm) ကို launch မတိုင်မီ budget ထည့်။

**Bug tracking:** Jira (သို့ Linear)။ Repro steps, device/OS, screenshot/video, log။ Severity နှင့် priority သတ်မှတ်။

### **၇.၅ Deployment — CI/CD**

**Environment သုံးခု:** Development (local Docker Compose)၊ Staging (production နှင့် တူ infra)၊ Production။ Environment တစ်ခုချင်း သီးခြား DB, secret, domain။

**CI pipeline (PR):** lint → unit → integration → SAST/dependency scan → build (Docker/APK/IPA debug)။ `develop` merge → staging auto deploy။ `v*` tag → production release pipeline + **manual approval gate** (GitHub Environment required reviewers)။

**GitHub Actions (အကျဉ်း):**`test` job (PostGIS, Redis services) → `build-and-push` (ECR, commit SHA tag) → `deploy-staging` (develop) / `deploy-production` (tag, approval)။ `echo` ကို ECS update-service / Terraform apply ဖြင့် အစားထိုး။ Migration သည် expand → migrate → contract ပုံစံ။ Rollback ကို commit SHA image ဖြင့်။

**Mobile release (Fastlane):** Android AAB → Play Internal → Closed → Production (staged rollout 5% → 20% → 100%)။ iOS IPA → TestFlight → App Store Review (ရက် 1–3)။ Signing key ကို CI secret store တွင်သာ။ Version/build number ကို tag မှ။

**Store submission checklist:** Privacy policy URL; Terms; Google data safety form; Apple privacy nutrition label; Dating 18+ gate; UGC moderation (report/block/filter); **Account deletion လမ်းကြောင်း (in-app)**; Location purpose string; Sign in with Apple (iOS Google ရှိလျှင်); Restore Purchases ခလုတ်; Store guideline ကို launch ရက်အနီးဆုံး ပြန်စစ်။

**Infrastructure as Code:** VPC, subnet, ECS, RDS, ElastiCache, S3, CloudFront, IAM, Secrets Manager, KMS အားလုံး Terraform။ Manual change တား။

**Monitoring & Alert:** API error rate > 1%၊ p95 > 500 ms၊ DB CPU > 80%၊ crash-free sessions < 99.5%၊ Abuse event spike။ On-call rotation → Slack/PagerDuty။

### **၇.၆ Maintenance**

**Support model:** L1 (in-app feedback, email, FAQ) → L2 (reproduce, triage) → L3 (developer fix)။ Response: Critical ၄ နာရီ၊ Major ၂၄ နာရီ၊ Minor ၇ ရက်။ Support channel သည် မြန်မာ/English။

**Bug fix:** Critical (login မရ၊ data ပျက်၊ လုံခြုံရေးပေါက်ကြား) → hotfix ချက်ချင်း patch release။ Major → နောက် sprint။ Minor/Cosmetic → backlog။ Security vuln ကို ပြင်ပြီးမှ disclosure။

**Update cadence:** Feature minor version လ ၁ ကြိမ်၊ patch လိုသလို။ SemVer။ Force update ကို remote config (minimum supported version)။ API `/v1/`, `/v2/`, deprecation ≥ ၃ လ။ Release note ကို မြန်မာ/English။ Security patch ≤ ၇ ရက်။

**Feedback loop:** In-app (Settings > Help > Report a Problem)၊ Store reviews၊ social media၊ user interview (လ ၁ ကြိမ်၊ ၅ ယောက်)။ Jira/Notion တွင် စုပြီး tag (`chat`, `dating`, `performance`, `identity`)။ Sprint planning တွင် ဆုံးဖြတ်ပြီး user ထံ ပြန်အသိပေး (closing the loop)။

**Analytics & KPI:**

- **Acquisition:** install, sign-up conversion (identity flow ပြီးမြောက်မှု), CAC

- **Engagement:** DAU/MAU, session အချိန်, post/message ပို့နှုန်း, D1/D7/D30 retention

- **Dating:** profile completion, swipe-to-match, match-to-first-message, report rate

- **Identity:** guest→Gmail/Apple ချိတ်နှုန်း, resume ရနှုန်း, cooldown hit rate, abuse spike

- **Quality:** crash-free ≥ 99.5%, ANR, API error, p95

- **Offline:** outbox pending ဆိုင်ရာ median ကြာချိန်၊ sync failure rate

Event naming: `object_action` (ဥပမာ `dating_match_created`)။ Consent ရှိမှ collect။ Grafana (ops) နှင့် Firebase/Mixpanel (product) ခွဲ။

**Monthly review:** KPI, feedback, roadmap ပြန်ညှိ။ Technical debt ၂၀% capacity။ Dependency update လ ၁ ကြိမ်။

**Backup & DR:** RDS automated backup ≥ 7 ရက် + PITR; S3 versioning။ RTO ≤ 4 နာရီ၊ RPO ≤ 1 နာရီ။ နှစ်စဉ် restore drill။

**Maintenance calendar:** အပတ်စဉ် (bug triage, dependency security, on-call review)။ လစဉ် (feature release, KPI review, user interview, backup drill)။ သုံးလတစ်ကြိမ် (pen test/security review, DR test)။ နှစ်စဉ် (Apple renewal $99, privacy policy review, architecture review)။

---

## **အပိုင်း ၈။ Legal၊ Privacy နှင့် Compliance**

Dating အတွက် 18+ gate မဖြစ်မနေ။ Report/block ကို profile, photo, chat အားလုံးတွင်။ AI moderation ဖြင့် ပုံနှင့် message ၏ ရမ်းကား/spam/scam pattern။ ပြင်းထန်သော report (ကလေး၊ အကြမ်းဖက်မှု၊ ငွေညှစ်) ကို ၂၄ နာရီအတွင်း လူ moderator က ကိုင်တွယ်။ Data retention (location, dating chat, verification ဓာတ်ပုံ, device hash, abuse events, evidence) ကို privacy policy တွင် ရှင်းရှင်းဖော်ပြ။ Privacy policy တွင် ဖော်ပြရမည့် ဒေတာ: provider sub, device hash (HMAC), cooldown, entitlement hash, abuse events, evidence vault, Drive backup (client-encrypted)။

**မြန်မာ ဥပဒေ/မူဝါဒ အတည်ပြုချက်:** ဒေတာကာကွယ်ရေး၊ dating app စည်းမျဉ်း၊ ငွေကြေးနှင့် အခွန်၊ ကလေးဘေးကင်းရေး၊ Store မူဝါဒ — ဥပဒေကျွမ်းကျင်သူ (မြန်မာ) နှင့် တိုင်ပင်ရန် အကြံပြုသည်။ ဤစာရွက်သည် ဥပဒေဆိုင်ရာ အကြံပေးချက် မဟုတ်ပါ။

---

## **အပိုင်း ၉။ ဖွင့်ထားသော ကျန်ရှိချက်များ (Open Items)**

| # | ကိစ္စ | ပိုင်ရှင် | ပိတ်ရန် Sprint |
| --- | --- | --- | --- |
| O-1 | Data purge ကာလ (T0+30) နှင့် backup 35 ရက် | Legal + PO | Sprint 0 |
| O-2 | Evidence retention ၃၀ ရက်နှင့် legal hold စည်းကမ်း | Legal | Sprint 7 |
| O-3 | Grace period ပြန်ရုပ်သိမ်းခွင့် ရှိ/မရှိ | PO | Sprint 1 |
| O-4 | Cooldown ရွေးချယ်စရာ (က/ခ/ဂ) | PO + Security | Abuse data ၁ လ ပြီးနောက် |
| O-5 | Google Drive restricted scope verification ကုန်ကျစရိတ်/ကာလ | DevOps | Sprint 8 မစမီ |
| O-6 | iCloud CloudKit container ကုန်ကျစရိတ် | DevOps | Sprint 8 |
| O-7 | Android/iOS အသုံးပြုမှု အချိုး (မြန်မာ) | PO | Launch မတိုင်မီ |
| O-8 | Premium pricing နှင့် မြန်မာ payment (Store billing ၏ ကန့်သတ်ချက်) | PO | Sprint 5 |
| O-9 | Dating opener (3 vs 5)၊ dormant (7 vs 14 ရက်) | UX test | Sprint 6 မစမီ |
| O-10 | Pepper rotation migration plan | Security | Sprint 0 |
| O-11 | Backend/Mobile ကျွမ်းကျင်မှု အတည်ပြုချက် | Tech lead | Sprint 0 |

---

## **အပိုင်း ၁၀။ Launch Checklist**

**Planning:** MVP scope နှင့် budget PO လက်မှတ်။ **Design:** Figma design system, prototype, user test ပြီး။ **Tech:** Architecture diagram နှင့် ADR (Identity, Offline, Premium, Dating)။ **Development:** Must-have DoD ပြည့်။ **Testing:** Critical/Major 0၊ identity matrix 1–35 pass၊ UAT sign-off၊ SAST/DAST/pen test pass။ **Deployment:** CI/CD, monitoring, backup, store listing, privacy policy, account deletion in-app, Restore Purchases။ **Maintenance:** Support process, on-call, feedback channel, analytics dashboard။ **Legal:** O-1, O-2 ပိတ်ပြီး။

---

**အနှစ်ချုပ်:** v2.0 သည် Identity, Premium, Dating, Offline-first နှင့် Data purge ဆုံးဖြတ်ချက်များကို တစ်ခုတည်းသော Building Document အဖြစ် စုစည်းထားပါသည်။ ကုဒ်မပါသော်လည်း ၇ အပိုင်းစလုံး (Planning → Maintenance) ကို လုပ်ဆောင်ရန် ကြိုတင်ပြင်ဆင်ထားပြီး ဖွင့်ထားသော ကျန်ရှိချက် ၁၁ ခုကို ပိတ်ရန် sprint အလိုက် ပိုင်ဆိုင်သူသတ်မှတ်ပြီးမှ development ကို စတင်ရန် အကြံပြုပါသည်။

[Social + Chat + Dating ပေါင်းစပ် App ပြင်ဆင်ရေး လမ်းညွှန် (Preparing Guide) (1)](https://app.notion.com/p/Social-Chat-Dating-App-Preparing-Guide-1-429520cd152c8067a9e8c4c98a52b100?pvs=21)