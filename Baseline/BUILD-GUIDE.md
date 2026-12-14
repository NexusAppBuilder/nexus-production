# Nexus Application တည်ဆောက်ရေး လမ်းညွှန် (Build Guide)

Nexus ကို ယခင်ဖြေကြားချက်က Social + Chat + Dating ပေါင်းစပ် app အဖြစ် ယူဆပြီး လမ်းညွှန်ကို ရေးထားပါတယ်။ ကိုယ်တိုင် file ဖန်တီးနိုင်တဲ့ tool မရှိသေးလို့ အောက်ပါ content ကို `Nexus_Guide.md` ဟု အမည်ပေးပြီး သိမ်းဆည်းနိုင်ပါတယ်။ Word ဖိုင်လိုချင်ရင် Markdown ကို Word သို့ ပြောင်းလဲနိုင်ပါတယ်။

---

**Version:** 1.0 | **အခြေအနေ:** Draft | **ရည်ရွယ်သူ:** Product Owner၊ Designer၊ Developer၊ QA၊ DevOps

ဤစာရွက်စာတမ်းသည် Nexus app ကို အစမှ အဆုံးထိ တည်ဆောက်ရာတွင် လိုက်နာရမည့် အဆင့်များ၊ ဆုံးဖြတ်ချက်များနှင့် စံနှုန်းများကို ဖော်ပြထားပါသည်။ Nexus သည် Social Feed (Home)၊ Chat (Telegram ပုံစံ) နှင့် Dating (Match Card + Radar) တို့ ပေါင်းစပ်ထားသော app ဖြစ်ပါသည်။ စာရွက်စာတမ်းထဲရှိ ဂဏန်းများ (ငွေကြေး၊ အချိန်) သည် ခန့်မှန်းချက်များသာ ဖြစ်ပြီး အကောင်အထည်ဖော်ချိန်တွင် ပြန်လည်ပြင်ဆင်ရပါမည်။

---

## **၁။ Planning — ရည်ရွယ်ချက်၊ ပစ်မှတ်အသုံးပြုသူ၊ Feature နှင့် Budget**

**ရည်ရွယ်ချက် (Product Vision):** Nexus ရဲ့ ရည်ရွယ်ချက်မှာ လူမှုကွန်ရက်၊ ဆက်သွယ်ရေးနဲ့ ဆက်ဆံရေးရှာဖွေခြင်းတို့ကို app တစ်ခုတည်းမှာ ပေါင်းစပ်ပေးဖို့ ဖြစ်ပါတယ်။ အသုံးပြုသူတွေ app နှစ်ခု သုံးစရာမလိုဘဲ သူငယ်ချင်းနဲ့ အုပ်စု၊ စာပို့ခြင်းနဲ့ အနီးနားက လူသစ်ရှာခြင်းကို တစ်နေရာတည်းမှာ လုပ်နိုင်ရမှာဖြစ်ပါတယ်။ Vision statement ကို "Nexus သည် လူတစ်ဦးချင်းစီ၏ ဆက်ဆံရေးအားလုံးကို လုံခြုံစွာ၊ တစ်နေရာတည်းတွင် စီမံနိုင်စေသော super app ဖြစ်သည်" ဟု သတ်မှတ်ပါ။

**ပစ်မှတ်အသုံးပြုသူ (Target Users):** အဓိက အုပ်စုသုံးခုကို သတ်မှတ်ပါတယ်။ ပထမအုပ်စုက အသက် ၁၈ မှ ၃၅ နှစ်အတွင်း မြို့ပြနေထိုင်သူ စမတ်ဖုန်းအသုံးပြုသူ ဖြစ်ပြီး နေ့စဉ် social နဲ့ chat app တွေ သုံးနေသူတွေ ဖြစ်ပါတယ်။ ဒုတိယအုပ်စုက ရေရှည်ဆက်ဆံရေး သို့မဟုတ် မိတ်ဆွေသစ်ရှာနေသူ ဖြစ်ပါတယ်။ တတိယအုပ်စုက အုပ်စု (Community) တည်ထောင်ပြီး Page နဲ့ အသိုင်းအဝိုင်းကို စီမံချင်သူ ဖြစ်ပါတယ်။ User Persona အနည်းဆုံး သုံးမျိုး (ဥပမာ ကျောင်းသား "မိုး"၊ ရုံးဝန်ထမ်း "ကိုအောင်"၊ Page ပိုင်ရှင် "မသန်းနု") ကို ဖန်တီးပြီး feature ဆုံးဖြတ်ချက်တိုင်းကို ၎င်းတို့ရဲ့ လိုအပ်ချက်နဲ့ စစ်ဆေးပါ။

**Feature Scope:** Feature တွေကို MoSCoW နည်းလမ်းဖြင့် ခွဲခြားပါ။ **Must have** အဖြစ် Phone OTP login၊ Profile နှင့် Privacy settings၊ Friend system၊ Feed (Post, Reaction, Comment)၊ 1:1 chat နှင့် Group chat၊ Push notification၊ Dating profile နှင့် Swipe/Match၊ Block/Report တို့ ပါဝင်ပါတယ်။ **Should have** အဖြစ် Group နှင့် Page စနစ်၊ Chat folders၊ Radar/Nearby၊ Media sharing၊ Search ပါဝင်ပါတယ်။ **Could have** အဖြစ် Voice/Video call၊ Secret chat၊ Stories၊ Channels၊ Premium subscription တို့ ထားပါ။ **Won't have (v1)** အဖြစ် Marketplace၊ Live streaming၊ Payment wallet တို့ကို v2 အတွက် ချန်ထားပါ။

**MVP နှင့် Release Plan:** v1.0 (MVP) တွင် Must have အားလုံးကို ထည့်ပါ။ v1.1 တွင် Should have ကို ထည့်ပြီး v2.0 တွင် Could have ကို ထည့်ပါ။ MVP ကို နိုင်ငံတစ်ခု သို့မဟုတ် မြို့တစ်မြို့တည်းတွင် soft launch လုပ်ပြီး အသုံးပြုသူ ၁,၀၀၀ ခန့် ရောက်လာချိန်တွင် အကဲဖြတ်ပါ။

**Budget ခန့်မှန်းချက်:** Budget ကို အပိုင်းလိုက် ခွဲပြီး တွက်ပါ။ ခန့်မှန်းချက် ကုန်ကျစရိတ်မှာ အောက်ပါအတိုင်း ဖြစ်ပါတယ်။

အဖွဲ့ လစာ (Team, 4 လ) အတွက် Mobile Developer ၂ ဦး၊ Backend Developer ၂ ဦး၊ UI/UX Designer ၁ ဦး၊ QA ၁ ဦး၊ DevOps ၁ ဦး ပါဝင်ပြီး ကျပ်ငွေ အကြမ်းဖျင်း တွက်ချက်ရာတွင် လူ ၇ ဦး × ၄ လ ဖြစ်ပါတယ်။ အခြေခံ infrastructure (Cloud, CDN, Database, Redis) အတွက် တစ်လလျှင် USD ၃၀၀ မှ ၆၀၀ ခန့်၊ SMS OTP အတွက် အသုံးပြုမှုပေါ်မူတည်၍ USD ၁၀၀ မှ ၅၀၀ ခန့်၊ Developer account များအတွက် Apple Developer Program USD ၉၉ (တစ်နှစ်လျှင်) နှင့် Google Play Developer USD ၂၅ (တစ်ကြိမ်) တို့ ပါဝင်ပါတယ်။ Domain၊ SSL၊ Figma၊ GitHub၊ Sentry၊ Analytics tool များအတွက် တစ်လ USD ၁၀၀ ခန့် ထည့်ထားပါ။ Contingency (၁၅%) ကို စုစုပေါင်းအပေါ် ထည့်ထားရပါမယ်။ လက်တွေ့ဆိုင်ရာ အရေးကြီးချက်တစ်ခုက Budget ထဲမှာ ဥပဒေအကြံပေးမှု (Legal review) ကိုလည်း ထည့်ထားရမှာပါ။

---

## **၂။ Design — UI/UX၊ Wireframe၊ Prototype နှင့် User Flow**

**Design Process:** Design ကို Discover → Define → Ideate → Prototype → Test အဆင့်ငါးဆင့်ဖြင့် လုပ်ပါ။ Discovery အဆင့်မှာ User interview (အနည်းဆုံး 15ယောက်) နဲ့ competitor analysis ကို လုပ်ပါ။ ၎င်းတို့ရဲ့ ရည်ရွယ်ချက်မှာ ပြိုင်ဘက် app တွေရဲ့ မျက်နှာပြင်ကို ကူးယူဖို့ မဟုတ်ဘဲ လူတွေ ဘာကြောင့် အဆင်မပြေသလဲဆိုတာကို နားလည်ဖို့ ဖြစ်ပါတယ်။

**Information Architecture:** App ရဲ့ navigation ကို Bottom tab ငါးခုဖြင့် ဖွဲ့ပါ။ ၎င်းတို့မှာ Home၊ Discover၊ Chat၊ Notifications နှင့် Profile ဖြစ်ပါတယ်။ Dating ကို Profile ထဲကနေ ဝင်ရအောင် ထားပြီး Dating ကို မသုံးသူများအတွက် မြင်ကွင်းမှ လုံးဝ ဖျောက်နိုင်ရမည်။ ဒါဟာ privacy နဲ့ UX နှစ်မျိုးလုံးအတွက် အရေးကြီးတဲ့ ဆုံးဖြတ်ချက်ဖြစ်ပါတယ်။

**Wireframe:** Low-fidelity wireframe ကို Figma ပေါ်တွင် ဆွဲပါ။ Home screen ၌ top bar၊ stories bar၊ post composer၊ filter tabs (All / Friends / Groups / Pages) နှင့် feed list ပါဝင်ရမည်။ Chat list ၌ folder tabs၊ pinned chats နှင့် unread badge ပါဝင်ရမည်။ Dating ၌ card stack၊ radar၊ nearby list၊ likes you နှင့် matches tab တို့ ပါဝင်ရမည်။ Profile ၌ photo header၊ info section၊ quick actions နှင့် settings entry ပါဝင်ရမည်။ Wireframe တစ်ခုချင်းစီအတွက် empty state၊ loading state နှင့် error state ကိုပါ ဆွဲထားပါ။

**Design System:** Brand identity (logo၊ primary/secondary color၊ typography) ကို ပထမဆုံး သတ်မှတ်ပါ။ Color token (light/dark theme နှစ်မျိုး)၊ spacing scale (4px grid)၊ component library (button၊ card၊ avatar၊ input၊ bottom sheet၊ badge) တို့ကို Figma Variables ဖြင့် စီမံပါ။ မြန်မာ Unicode ဖောင့်ကို ရွေးချယ်ပြီး line height ကို မြန်မာစာအတွက် ပိုကျယ်အောင် သတ်မှတ်ရပါမည်၊ မဟုတ်ရင် ဗျည်းနဲ့ သရမျိုးတွေ ထပ်ဖြစ်နိုင်ပါတယ်။ Accessibility အတွက် text contrast အနည်းဆုံး WCAG AA (4.5:1) ကို လိုက်နာပါ။ Font size ကို system setting အလိုက် scale လုပ်နိုင်အောင် ဒီဇိုင်းဆွဲပါ။

**Prototype နှင့် User Testing:** Figma prototype ဖြင့် အဓိက flow သုံးခု ဖြစ်တဲ့ (က) အကောင့်ဖွင့်ခြင်းနှင့် profile ပြည့်စုံအောင်ဖြည့်ခြင်း၊ (ခ) post တင်ပြီး ဘောက်ဆိုင် Friend ကို message ပို့ခြင်း၊ (ဂ) Dating profile ဖန်တီးပြီး ပထမ match ရခြင်း တို့ကို user ၅ ဦးဖြင့် စမ်းသပ်ပါ။ Task completion rate၊ အချိန်နှင့် ခက်ခဲမှု အမှတ် (SEQ) တို့ကို မှတ်တမ်းတင်ပါ။ Design ပြင်ဆင်ချက်များကို Development မစမီ ပြီးအောင် လုပ်ပါ။

**User Flow ဥပမာ (Dating Match):**

---

## **၃။ Tech Stack — Frontend၊ Backend၊ Database နှင့် Cloud ရွေးချယ်ခြင်း**

Tech stack ရွေးချယ်ရာတွင် အဓိက စံသုံးခု ရှိပါတယ်။ ပထမတစ်ခုက Android နှင့် iOS နှစ်ခုလုံးကို code တစ်ခုတည်းဖြင့် ဖြန့်ချိနိုင်ခြင်း ဖြစ်ပါတယ်။ ဒုတိယက Real-time chat နှင့် feed ကို ကိုင်တွယ်နိုင်ခြင်း ဖြစ်ပြီး တတိယက အဖွဲ့ရဲ့ လက်ရှိ ကျွမ်းကျင်မှုနှင့် ကုန်ကျစရိတ် ဖြစ်ပါတယ်။

**Frontend (Mobile):Flutter** ကို ရွေးချယ်ပါတယ်။ Flutter သည် single codebase ဖြင့် Android နှင့် iOS နှစ်ခုလုံးကို ဖြန့်ချိပေးပြီး animation (Card swipe) နှင့် custom UI အတွက် ကောင်းမွန်ပါတယ်။ State management အတွက် **Riverpod** (သို့) **Bloc** ကို ရွေးပါ။ Local storage (offline chat cache) အတွက် **Drift** (SQLite) ကို သုံးပါ။ Network အတွက် **Dio** နှင့် WebSocket client ကို အသုံးပြုပါ။ React Native ကို အစားထိုးနိုင်သော်လည်း Nexus ရဲ့ custom UI complexity အတွက် Flutter ကို ဦးစားပေးပါတယ်။

**Backend:NestJS (TypeScript)** ကို ရွေးချယ်ပါတယ်။ Modular architecture၊ TypeScript type safety နှင့် WebSocket Gateway support ကြောင့် ဖြစ်ပါတယ်။ Start-up အဆင့်တွင် **Modular Monolith** အဖြစ် တည်ဆောက်ပြီး domain (auth၊ user၊ feed၊ chat၊ dating၊ media၊ notification) တစ်ခုချင်းစီကို module အဖြစ် ခွဲထားပါ။ Traffic တိုးလာမှ သက်ဆိုင်ရာ module ကို microservice အဖြစ် ခွဲထုတ်ပါ။ Real-time အတွက် **Socket.IO** (နှင့် scale အတွက် Redis adapter) ကို သုံးပါ။ Heavy processing (video transcode, NSFW scan, push fan-out) အတွက် **BullMQ** (Redis-backed queue) ကို သုံးပါ။

**Database:PostgreSQL + PostGIS** ကို main database အဖြစ် သုံးပါ။ User၊ friendship၊ group၊ page၊ dating profile နှင့် location query အားလုံးကို relational ဖြင့် စီမံနိုင်ပြီး PostGIS က radius query (`ST_DWithin`) ကို မြန်မြန် လုပ်ပေးပါတယ်။ Message အတွက် စတင်ချိန်တွင် PostgreSQL ထဲ partition လုပ်ပြီး သိမ်းပါ။ Message volume ကြီးလာမှ **ScyllaDB** သို့ ပြောင်းရွှေ့ရန် စဉ်းစားပါ။ **Redis** ကို feed cache၊ session၊ online status၊ rate limit နှင့် GEO cache အတွက် သုံးပါ။ Search အတွက် **Meilisearch** (သို့) Elasticsearch ကို သုံးပါ။

**Cloud နှင့် Infrastructure:AWS** (သို့ GCP) ကို ရွေးချယ်ပါ။ Compute အတွက် ECS Fargate (သို့ Kubernetes) ကို သုံးပြီး database အတွက် RDS (PostgreSQL) နှင့် ElastiCache (Redis) ကို သုံးပါ။ Media ကို S3 နှင့် CloudFront CDN ဖြင့် သိမ်းပါ။ (Cost ပိုသက်သာစေရန် Cloudflare R2 ကို ရွေးနိုင်ပါတယ်။) Push notification အတွက် FCM (Android) နှင့် APNs (iOS) ကို သုံးပါ။ Voice/Video call အတွက် WebRTC နှင့် coturn (TURN/STUN server) ကို ပြင်ဆင်ပါ။ Infrastructure ကို **Terraform** ဖြင့် code အဖြစ် စီမံပါ။

**Tooling:** Source code ကို **GitHub** တွင် သိမ်းပါ။ CI/CD ကို **GitHub Actions** ဖြင့် လုပ်ပါ။ Mobile build/release ကို **Fastlane** ဖြင့် အလိုအလျောက် လုပ်ပါ။ Error tracking အတွက် **Sentry**၊ Metrics အတွက် **Prometheus + Grafana**၊ Product analytics အတွက် **Firebase Analytics** (သို့ Mixpanel) ကို သုံးပါ။ Design handoff အတွက် Figma ကို ဆက်သုံးပါ။

**Tech Stack အနှစ်ချုပ်:** အလွှာတစ်ခုချင်းစီအတွက် ရွေးချယ်မှုနှင့် အကြောင်းပြချက်ကို အောက်ပါ အတိုင်း မှတ်တမ်းတင်ပါ။

| အလွှာ | ရွေးချယ်မှု | အဓိက အကြောင်းပြချက် |
| --- | --- | --- |
| Mobile | Flutter + Riverpod + Drift | Cross-platform၊ custom UI |
| Backend | NestJS + Socket.IO + BullMQ | TypeScript၊ modular၊ real-time |
| Database | PostgreSQL + PostGIS + Redis | Relational + geo query + cache |
| Storage/CDN | AWS S3 + CloudFront (သို့ R2) | Media scale |
| Infra | AWS ECS + RDS + ElastiCache + Terraform | Managed services၊ IaC |
| CI/CD | GitHub Actions + Fastlane | အလိုအလျောက် build/release |
| Monitoring | Sentry + Prometheus + Grafana | Error နှင့် performance |

---

## **၄။ Development — Git အသုံးပြု၍ Agile ဖြင့် Coding ပြုလုပ်ခြင်း**

**Agile Framework:Scrum** ကို အခြေခံပြီး sprint ကို **၂ ပတ်** တစ်ကြိမ် ထားပါ။ Sprint ၏ အစမှာ Sprint Planning (backlog မှ user story ရွေးချယ်ခြင်း)၊ နေ့စဉ် ၁၅ မိနစ် Daily Standup၊ အဆုံးမှာ Sprint Review (demo) နှင့် Retrospective ကို ကျင်းပပါ။ Product Owner က backlog ကို ဦးစားပေးပြီး Scrum Master က process ကို ထိန်းပါ။ User story ကို "As a [user], I want [feature], so that [benefit]" ပုံစံဖြင့် ရေးပါ။ Story တစ်ခုချင်းစီတွင် acceptance criteria ရှိရမည်။

**Definition of Ready (DoR):** Story တစ်ခု sprint ထဲ ဝင်ခွင့်ရဖို့ design ပြီးနေရမည်၊ acceptance criteria ရှိရမည်၊ API contract (ပုံစံ) သတ်မှတ်ပြီးရမည်နှင့် dependency ရှင်းလင်းနေရမည်။

**Definition of Done (DoD):** Story တစ်ခု ပြီးသည်ဟု ယူဆရန် code review ပြီးရမည်၊ unit test coverage အနည်းဆုံး ၇၀% (business logic အတွက်) ရှိရမည်၊ CI pipeline အောင်မြင်ရမည်၊ QA ကို staging တွင် pass ရမည်နှင့် documentation (API spec, README) ပြင်ဆင်ပြီးရမည်။

**Git Workflow:GitFlow** ကို လွယ်ကူအောင် ပြုပြင်ထားသော **Trunk-based development with short-lived feature branches** ကို အသုံးပြုပါ။ Branch အမည်ပုံစံမှာ `main` (production)၊ `develop` (staging)၊ `feature/NEX-123-dating-swipe`၊ `bugfix/NEX-456-chat-scroll` နှင့် `hotfix/1.0.1-login-crash` ဖြစ်ပါတယ်။ Feature branch တစ်ခုကို ၂ ရက်ထက် ပိုမကြာစေရန် ကြိုးစားပါ။ `main` နှင့် `develop` ကို တိုက်ရိုက် push ခွင့်မပေးဘဲ Pull Request (PR) ဖြင့်သာ merge ပါ။

**Commit Convention:** Conventional Commits ကို လိုက်နာပါ။ ဥပမာ `feat(chat): add message reply preview`၊ `fix(dating): correct match check race condition`၊ `chore(ci): update node version` စသည်ဖြင့် ဖြစ်ပါတယ်။ Commit message ကို ပြန်ရှာရလွယ်အောင် scope ကို မဖြစ်မနေ ထည့်ပါ။

**Pull Request နှင့် Code Review:** PR တစ်ခုတွင် ပြောင်းလဲချက် ဖော်ပြချက်၊ screenshot (UI ပါလျှင်)၊ test နည်းလမ်းနှင့် linked ticket ပါရမည်။ Reviewer အနည်းဆုံး ၁ ဦး approve လုပ်ရမည်။ PR ၄၀၀ လိုင်းထက် ပိုကြီးလျှင် ခွဲပါ။ Review ကို ၂ နာရီအတွင်း ပြန်ပြီး စစ်ဆေးရန် team agreement ထားပါ။

**Coding Standards:** Backend ကို ESLint + Prettier + strict TypeScript ဖြင့် စစ်ပါ။ Mobile ကို `flutter analyze` နှင့် `dart format` ဖြင့် စစ်ပါ။ Folder structure ကို feature-first ဖြင့် ထားပါ (ဥပမာ `features/dating/data | domain | presentation`)။ Secret key များကို code ထဲ ဘယ်တော့မှ မထည့်ရ၊ `.env` နှင့် secret manager (AWS Secrets Manager) ကိုသာ သုံးပါ။ Pre-commit hook (Husky သို့ lefthook) ဖြင့် lint နှင့် secret scan ကို auto ပြုလုပ်ပါ။

**Sprint Plan ဥပမာ:**

| Sprint | ကာလ (ပတ်) | ပါဝင်ရာ |
| --- | --- | --- |
| Sprint 0 | ၁ ပတ် | Repo setup, CI skeleton, Design system, DB schema v1 |
| Sprint 1 | ၂ ပတ် | OTP Auth, Profile, Basic settings |
| Sprint 2 | ၂ ပတ် | Friend system, Post, Feed (basic) |
| Sprint 3 | ၂ ပတ် | Reaction, Comment, Group, Page |
| Sprint 4 | ၂ ပတ် | 1:1 chat (WebSocket), Push notification |
| Sprint 5 | ၂ ပတ် | Group chat, Media, Chat folders |
| Sprint 6 | ၂ ပတ် | Dating profile, Swipe, Match |
| Sprint 7 | ၂ ပတ် | Radar/Nearby, Dating chat, Block/Report |
| Sprint 8 | ၂ ပတ် | Settings အပြည့်အစုံ, Moderation, Hardening |

Sprint 0 မှ Sprint 8 အထိ စုစုပေါင်း ၁၉ ပတ် (ခန့်မှန်း ~၅ လ) ဖြစ်ပြီး Testing နှင့် Launch အတွက် buffer ကို သီးခြား ထားပါ။

**Security by Design:** Development အတွင်း authentication (JWT access token ၁၅ မိနစ် + refresh token rotation)၊ authorization (role နှင့် ownership စစ်ဆေးချက်) နှင့် input validation (DTO validation) ကို ထည့်ပါ။ Password မရှိသော OTP login ဖြစ်သဖြင့် OTP ကို hash ပြုလုပ်ပြီး အကြိမ်ရေနှင့် အချိန် ကန့်သတ်ပါ။ Rate limiting ကို API နှင့် OTP endpoint တွင် ထားပါ။

---

## **၅။ Testing — Unit၊ Integration၊ UAT နှင့် Security စမ်းသပ်ခြင်း**

**Testing Pyramid:** Unit test များက အများဆုံးဖြစ်ပြီး integration test က အလယ်အလတ်၊ E2E နှင့် UAT က အနည်းဆုံး ဖြစ်ရပါမည်။ Unit test ကို business logic (match rule၊ feed ranking score၊ privacy check၊ distance rounding) အတွက် ရေးပါ။ Backend ကို **Jest** နှင့် NestJS testing module ဖြင့် စမ်းပါ။ Flutter ကို `flutter test` (widget နှင့် unit) ဖြင့် စမ်းပါ။

**Integration Test:** Database (PostgreSQL + PostGIS)၊ Redis နှင့် WebSocket ကို Docker (Testcontainers) ဖြင့် ထောင်ပြီး API endpoint တစ်ခုချင်းစီကို စစ်ပါ။ ဥပမာ "A က B ကို like၊ B က A ကို like → match ဖြစ်ပြီး dating chat ဖွင့်ပေးသည်" ဆိုသော flow ကို အလယ်အလတ် test အဖြစ် ရေးပါ။ Chat အတွက် နှစ်ယောက် client ကို တပြိုင်နက် ချိတ်ပြီး message delivery နှင့် read receipt ကို စစ်ပါ။ Geo query အတွက် ၅ km အတွင်း/အပြင် နမူနာ data ဖြင့် ရလဒ်ကို အတည်ပြုပါ။

**E2E Test:** Mobile ကို **Patrol** (သို့ `integration_test`) ဖြင့် critical flow ၁၀ ခု (login, post, chat send, dating swipe, match, block, delete account) အတွက် အလိုအလျောက် စမ်းပါ။ Test device matrix အနေဖြင့် Android နှင့် iOS အနည်းဆုံး အမျိုးအစား ၃ မျိုးစီကို စမ်းပါ။

**Performance Test:k6** ဖြင့် feed API နှင့် WebSocket connection ကို concurrent user ၁၀,၀၀၀ အထိ load test လုပ်ပါ။ Target အနေဖြင့် p95 latency feed API ≤ 300ms၊ message delivery ≤ 500ms (online user အတွက်)၊ app cold start ≤ 2.5s (mid-range Android) ဟု သတ်မှတ်ပါ။

**UAT (User Acceptance Testing):** UAT ကို staging environment တွင် ပြုလုပ်ပါ။ Beta tester ၃၀ မှ ၅၀ ယောက်ကို TestFlight နှင့် Google Play Internal/Closed testing track ဖြင့် ဖိတ်ပါ။ Test scenario စာရင်းကို Business လိုအပ်ချက်နဲ့ တိုက်ဆိုင်ပြီး ရေးပါ။ Bug severity (Critical / Major / Minor / Cosmetic) ကို သတ်မှတ်ပြီး Critical နှင့် Major bug မရှိမချင်း release မလုပ်ပါနဲ့။ UAT sign-off ကို Product Owner နှင့် Business owner နှစ်ဦးစလုံး လက်မှတ်ထိုးရမည်။

**Security Testing:** Security ကို အဆင့်လိုက် စစ်ပါ။ ပထမ **Static analysis (SAST)** ကို SonarQube (သို့ Semgrep) ဖြင့် CI တွင် ထည့်ပါ။ Dependency vulnerability ကို `npm audit`၊ Dependabot နှင့် Snyk ဖြင့် စစ်ပါ။ Secret scanning ကို GitHub secret scanning ဖြင့် ဖွင့်ပါ။ ဒုတိယ **Dynamic analysis (DAST)** ကို staging တွင် OWASP ZAP ဖြင့် ပြုလုပ်ပါ (ကိုယ်ပိုင် staging ကိုသာ ပစ်မှတ်ထားရမည်)။ OWASP Mobile Top 10 နှင့် OWASP API Security Top 10 ကို checklist အဖြစ် သုံးပါ။ အဓိက စစ်ဆေးရမည့်အချက်များမှာ authorization (A ယောက်က B ၏ private post/message ကို မကြည့်နိုင်ရ)၊ IDOR ကာကွယ်မှု၊ rate limit၊ OTP brute-force ကာကွယ်မှု၊ TLS (HTTPS only, certificate pinning ရွေးချယ်စရာ)၊ local data encryption (Secret chat, token storage ကို Keychain/Keystore တွင်) နှင့် dating location privacy (တိကျသော coordinate မပေါက်ကြားခြင်း) တို့ ဖြစ်ပါတယ်။ Pen test ကို launch မတိုင်မီ ပြင်ပ security firm ဖြင့် ပြုလုပ်ရန် budget ထည့်ပါ။

**Bug Tracking:** Jira (သို့ Linear) တွင် bug ကို reproduce steps၊ device/OS version၊ screenshot/video နှင့် log ပါစေပြီး severity နှင့် priority ကို သတ်မှတ်ပါ။

---

## **၆။ Deployment — Store/Server သို့ ဖြန့်ချိ၍ CI/CD သတ်မှတ်ခြင်း**

**Environment ခွဲခြားခြင်း:** Environment သုံးခုကို ခွဲပါ။ **Development** (developer တစ်ဦးချင်းစီ အတွက် local Docker Compose)၊ **Staging** (production နှင့် တူညီသော infra၊ QA/UAT အတွက်)၊ **Production** (အသုံးပြုသူများအတွက်) ဖြစ်ပါတယ်။ Environment တစ်ခုချင်းစီအတွက် သီးခြား database၊ secret နှင့် domain ရှိရပါမည်။ Staging နှင့် production အကြား config ကွာခြားချက်ကို အနည်းဆုံးဖြစ်အောင် ထားပါ။

**CI Pipeline:** PR တိုင်းအတွက် pipeline က lint → unit test → integration test → SAST/dependency scan → build (Docker image / APK/IPA debug) ကို အလိုအလျောက် လုပ်ပါမည်။ `develop` သို့ merge လုပ်တိုင်း staging သို့ auto deploy လုပ်ပါ။ `main` သို့ tag (ဥပမာ `v1.2.0`) ထည့်တိုင်း production release pipeline ကို ဖွင့်ပါ။ Production deploy တွင် manual approval gate ကို ထားပါ။

**ဥပမာ GitHub Actions Workflow (Backend):**

Pipeline ထဲရှိ `echo` အဆင့်များကို ECS service update (`aws ecs update-service`) သို့မဟုတ် Terraform apply ဖြင့် အစားထိုးပါ။ Database migration ကို deploy မတိုင်မီ backward-compatible ဖြစ်အောင် ရေးပြီး (expand → migrate → contract) rolling deployment ကို သုံးပါ။ Production ပြဿနာရှိလျှင် ယခင် image ကို rollback လုပ်နိုင်ရန် image tag ကို commit SHA ဖြင့် သိမ်းပါ။

**Mobile Release (Fastlane):** Android နှင့် iOS build ကို Fastlane lane ဖြင့် အလိုအလျောက် လုပ်ပါ။ Version နှင့် build number ကို tag မှ အလိုအလျောက် ယူပါ။ Android ကို AAB ထုတ်ပြီး Google Play Internal → Closed → Production track သို့ ဆင့်တင်ပါ။ iOS ကို IPA ထုတ်ပြီး TestFlight → App Store Review သို့ upload လုပ်ပါ။ Signing key (Android keystore၊ iOS certificate/provisioning profile) ကို CI secret store တွင်သာ သိမ်းပါ။ Staged rollout (ဥပမာ ၅% → ២၀% → ၁၀၀%) ကို Google Play တွင် အသုံးပြုပါ။

**Store Submission Checklist:** App Store နှင့် Google Play အတွက် Privacy policy URL၊ Terms of service၊ data safety form (Google) နှင့် privacy nutrition label (Apple) ကို ဖြည့်ပါ။ Dating feature အတွက် age restriction (၁၈+)၊ UGC moderation (report/block/content filter) နှင့် account deletion လမ်းကြောင်းကို ပြင်ဆင်ပါ။ Location permission ကို ရှင်းပြချက် (purpose string) ဖြင့် တောင်းပါ။ Review ကြာချိန် (iOS ၁ မှ ၃ ရက်ခန့်) ကို schedule တွင် ထည့်ပါ။ ဤမူဝါဒများသည် ပြောင်းလဲနိုင်သဖြင့် launch မတိုင်မီ store ၏ နောက်ဆုံး guideline ကို ပြန်စစ်ပါ။

**Infrastructure as Code:** VPC၊ subnet၊ ECS cluster၊ RDS၊ ElastiCache၊ S3၊ CloudFront၊ IAM role နှင့် Secrets Manager အားလုံးကို Terraform ဖြင့် ရေးပါ။ Terraform state ကို S3 + DynamoDB lock ဖြင့် သိမ်းပါ။ Production ၏ manual change ကို တားမြစ်ပြီး Terraform ကသာ ပြောင်းလဲခွင့်ရှိစေပါ။

**Monitoring နှင့် Alert ကို Deploy နှင့်အတူ ထည့်ပါ:** API error rate > ၁%၊ p95 latency > ၅၀၀ms၊ database CPU > ၈၀%၊ crash-free rate < ၉၉.၅% တို့အတွက် alert သတ်မှတ်ပါ။ Alert ကို on-call rotation ဖြင့် Slack/PagerDuty သို့ ပို့ပါ။

---

## **၇။ Maintenance — Bug Fix၊ Update၊ Feedback နှင့် Analytics စောင့်ကြည့်ခြင်း**

**Support Model:** Launch ပြီးနောက် support ကို အဆင့်သုံးဆင့် ခွဲပါ။ Level 1 က in-app feedback form၊ email နှင့် FAQ ဖြင့် ကိုင်တွယ်ပါ။ Level 2 က bug ကို reproduce လုပ်ပြီး triage လုပ်ပါ။ Level 3 က developer မှ code ပြင်ဆင်ပါ။ Support response time ကို Critical အတွက် ၄ နာရီ၊ Major အတွက် ၂၄ နာရီ၊ Minor အတွက် ၇ ရက် ဟု သတ်မှတ်ပါ။

**Bug Fix Process:** Bug ကို severity အလိုက် ဦးစားပေးပါ။ Critical (login မရခြင်း၊ data ပျောက်ခြင်း၊ လုံခြုံရေးပေါက်ကြားခြင်း) ဖြစ်လျှင် hotfix branch ဖြင့် ချက်ချင်း ပြင်ပြီး patch release ထုတ်ပါ။ Major ကို နောက် sprint တွင် ထည့်ပါ။ Minor နှင့် Cosmetic ကို backlog တွင် ထားပါ။ Security vulnerability ကို ပြင်ဆင်ပြီးမှ public disclosure လုပ်ပါ။

**Update နှင့် Release Cadence:** Feature release ကို လ ၁ ကြိမ် (minor version)၊ bug fix/patch ကို လိုအပ်သလို (patch version) ထုတ်ပါ။ Semantic Versioning (MAJOR.MINOR.PATCH) ကို သုံးပါ။ Mobile app ကို force update လုပ်ရန် minimum supported version ကို remote config ဖြင့် ထိန်းနိုင်အောင် ထားပါ။ Backend API ကို versioned (`/v1/`, `/v2/`) ထားပြီး အဟောင်း app များ ဆက်အလုပ်လုပ်နိုင်အောင် deprecation period (အနည်းဆုံး ၃ လ) ပေးပါ။ Release note ကို user-friendly ဘာသာဖြင့် (မြန်မာနှင့် English) ရေးပါ။

**Feedback Loop:** အသုံးပြုသူ feedback ကို စုဆောင်းရန် in-app feedback (Settings > Help > Report a Problem)၊ App Store/Play Store review မှတ်ချက်များ၊ social media နှင့် user interview (လ ၁ ကြိမ်၊ ၅ ယောက်) ကို အသုံးပြုပါ။ Feedback အားလုံးကို တစ်နေရာတည်းသို့ (Jira/Notion) စုပြီး tag လုပ်ပါ (ဥပမာ `chat`, `dating`, `performance`)။ Feedback ကို နောက် sprint planning တွင် backlog ထဲ ထည့်ပြီး ဆုံးဖြတ်ချက်ကို အသုံးပြုသူထံ ပြန်အသိပေးပါ (closing the loop)။

**Analytics နှင့် KPI:** စောင့်ကြည့်ရမည့် KPI များကို အုပ်စုသုံးစုဖြင့် သတ်မှတ်ပါ။ Acquisition အတွက် install၊ sign-up conversion (OTP ပြီးမြောက်မှု) နှင့် CAC တို့ ဖြစ်ပါတယ်။ Engagement အတွက် DAU/MAU၊ ပျမ်းမျှ session အချိန်၊ post/message ပို့မှုနှုန်းနှင့် Retention (D1, D7, D30) တို့ ဖြစ်ပါတယ်။ Dating အတွက် profile completion rate၊ swipe-to-match ratio၊ match-to-first-message rate နှင့် report rate တို့ ဖြစ်ပါတယ်။ Quality အတွက် crash-free sessions (≥ ၉၉.၅%)၊ ANR rate၊ API error rate နှင့် p95 latency တို့ ဖြစ်ပါတယ်။ Analytics event ကို naming convention (`object_action`, ဥပမာ `dating_match_created`) ဖြင့် ထားပြီး user privacy consent ရှိမှသာ collect လုပ်ပါ။ Dashboard ကို Grafana (ops) နှင့် Firebase/Mixpanel (product) တွင် ခွဲထားပါ။

**Monthly Review:** လစဉ် Product review ကို ကျင်းပပြီး KPI ပြောင်းလဲမှု၊ feedback အကျဉ်းချုပ်နှင့် roadmap ကို ပြန်ညှိပါ။ Technical debt ကို sprint capacity ၏ ၂၀% ခန့်ဖြင့် ဆက်တိုက် ပြင်ပါ။ Dependency update (Flutter SDK, NestJS, Node.js, base Docker image) ကို လ ၁ ကြိမ် ပြုလုပ်ပါ။ Security patch ကို ၇ ရက်အတွင်း ထည့်ပါ။

**Maintenance Calendar (ဥပမာ):**

အပတ်စဉ် တွင် bug triage၊ dependency security check နှင့် on-call review ကို ပြုလုပ်ပါ။ လစဉ် တွင် feature release၊ KPI review၊ user interview နှင့် backup/restore drill ကို ပြုလုပ်ပါ။ သုံးလတစ်ကြိမ် တွင် penetration test (သို့ security review) နှင့် disaster recovery test ကို ပြုလုပ်ပါ။ နှစ်စဉ် တွင် Apple Developer renewal ($99)၊ Privacy policy ပြန်လည်သုံးသပ်ခြင်းနှင့် architecture review ကို ပြုလုပ်ပါ။

**Backup နှင့် Disaster Recovery:** RDS automated backup ကို ၇ ရက်ထက်မနည်း ဖွင့်ထားပြီး point-in-time recovery ကို enable လုပ်ပါ။ S3 versioning ကို ဖွင့်ပါ။ Recovery Time Objective (RTO) ≤ ၄ နာရီ၊ Recovery Point Objective (RPO) ≤ ၁ နာရီ ဟု သတ်မှတ်ပြီး နှစ်စဉ် restore drill ကို စမ်းပါ။

---

## **အနှစ်ချုပ် Checklist (Launch မတိုင်မီ)**

Planning အတွက် MVP scope နှင့် budget ကို PO လက်မှတ်ထိုးပြီးဖြစ်ရမည်။ Design အတွက် Figma design system၊ prototype နှင့် user test ပြီးဖြစ်ရမည်။ Tech stack အတွက် architecture diagram နှင့် ADR (Architecture Decision Record) များ ရေးပြီးဖြစ်ရမည်။ Development အတွက် MVP Must-have အားလုံး DoD ပြည့်မီရမည်။ Testing အတွက် Critical/Major bug ၀ ခု၊ UAT sign-off နှင့် security scan/pen test pass ဖြစ်ရမည်။ Deployment အတွက် CI/CD, monitoring, backup, store listing နှင့် privacy policy အားလုံး အဆင်သင့်ဖြစ်ရမည်။ Maintenance အတွက် support process, on-call rotation, feedback channel နှင့် analytics dashboard အဆင်သင့်ဖြစ်ရမည်။

---

**မှတ်ချက်:** ဤလမ်းညွှန်သည် ယေဘုယျ ပြင်ဆင်ချက်သာ ဖြစ်ပြီး ဥပဒေဆိုင်ရာ (ဒေတာကာကွယ်ရေး၊ dating app စည်းမျဉ်း၊ ငွေကြေးနှင့် အခွန်) ကိစ္စများကို တိုင်းပြည်အလိုက် ဥပဒေကျွမ်းကျင်သူနှင့် တိုင်ပင်ရန် အကြံပြုပါသည်။ ဒေတာတစ်ခုချင်းစီ၏ ရွေးချယ်မှုများနှင့် ဂဏန်းများကို အကောင်အထည်ဖော်ချိန်တွင် ပြန်လည် အတည်ပြုပါ။