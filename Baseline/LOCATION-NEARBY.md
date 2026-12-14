# Architecture နှင့် တွဲဖက်၍ — Location Data, Nearby, Data Transfer နှင့် App ၏ အခ

အောက်ပါအချက်များသည် **design/system level** ဖြစ်ပြီး executable code မပါဝင်ပါ။ Field စာရင်းများ၊ table များ၊ စည်းမျဉ်းများ (invariant) သာ ဖြစ်သည်။

---

## ၁။ အလုံးစုံ Architecture မြေပုံ (အလွှာ ၄ လွှာ)

**ဒီ architecture ရဲ့ အဓိကစည်းမျဉ်း ၃ ချက်**

| # | စည်းမျဉ်း | အကြောင်းရင်း |
| --- | --- | --- |
| A1 | Location နှင့် Discovery ကို **သီးခြား module** ထားရမည် | Dating ကို ပိတ်လိုက်လျှင် Location module တစ်ခုလုံး လုံးဝ idle ဖြစ်ရမည် (Social user ဆီမှ GPS မတောင်း) |
| A2 | Raw GPS သည် **memory-only**၊ DB သို့ မရောက်ရ | Breach တစ်ချက်ဖြင့် user အားလုံး၏ တည်နေရာ history မပေါက်ကြားစေရန် |
| A3 | Client သို့ ပြန်ပို့သည်မှာ **band + bearing bucket** သာ | Trilateration ကို mathematics အရ တားဆီးသည်၊ policy အရ မဟုတ် |

---

## ၂။ Location Data ဘာကြောင့် မြန်သလဲ — Fast Path နှင့် Slow Path

### ၂.၁ နှစ်ထပ် index (Two-tier index)

| Tier | Store | ဘာအတွက် | TTL | Query ပုံစံ |
| --- | --- | --- | --- | --- |
| Hot | **Redis GEO** (sorted set) | ယခု online ရှိသူများ၊ radar live | 5–10 မိနစ် (heartbeat ဖြင့် refresh) | radius search (GEOSEARCH) |
| Warm | **Redis cache** | cell အလိုက် precomputed nearby set | 30–60 စက္ကန့် | cell key ဖြင့် တိုက်ရိုက်ဖတ် |
| Cold | **PostgreSQL + PostGIS** | မကြာမီ offline ဖြစ်သွားသူ၊ last-known | ရက် ၃၀ → ဖျက် | `ST_DWithin` radius query |

> Redis geospatial သည် အတွင်းတွင် geohash-encoded sorted set ကို အသုံးပြု၍ radius query ကို မြန်စေသည် [Source](https://redis.io/docs/latest/develop/data-types/geospatial/)။
> 

**Read path အစီအစဉ်:** Redis hot → Redis cell cache → PostGIS။ တစ်ဆင့်ချင်း ကျသွားလျှင် ချက်ချင်း နောက်တစ်ဆင့်သို့ ဆင်း၍ timeout ကို စုစုပေါင်း 200ms ဖြင့် ကန့်သတ်သည်။

### ၂.၂ ဘာကြောင့် မြန်သလဲ — အကြောင်းရင်း ၆ ချက်

1. **Raw coordinate ကို ဘယ်တော့မှ ပြန်မပို့**။ ပြန်ပို့သည့် payload သည် ၁ item လျှင် byte ~60 ခန့်သာ။ List ၅၀ item = ~3 KB (gzip ပြီး ~1 KB)။
2. **Cell ဖြင့် query**၊ point ဖြင့် မဟုတ်။ Cell တစ်ခုလျှင် user အနည်းငယ်သာဖြစ်၍ index scan သေးသည်။
3. **Precompute + cache** — တူညီသော cell + filter အတွက် ရလဒ်ကို 30–60s သိမ်း။ ၁၀၀ ယောက်က တစ်ချိန်တည်း မေးလျှင် DB သို့ query ၁ ချက်သာ။
4. **Exclusion ကို set operation ဖြင့်** — ကျွန်ုပ် like/pass ပြီးသူများကို Redis set (`swiped:{userId}`) တွင် ထား၍ ရလဒ်မှ ဖယ်သည်။ DB JOIN မလို။
5. **Delta update** — radar ကို ၅ စက္ကန့်တစ်ခါ မေးသည့်အခါ list တစ်ခုလုံး မပို့၊ ထပ်တိုး/ထွက်သွား (added/removed id) သာ ပို့။
6. **Client-side ကြိုတင်တွက်** — geohash cell ကို client တွင် တွက်ပြီး server သို့ cell + accuracy + timestamp သာ ပို့။ Payload သေး၊ ပြန်ကြား နည်း။

### ၂.၃ Latency budget — "Radar ဖွင့်သည်" (p95 ရည်မှန်း ≤ 300ms)

| အဆင့် | ကြာချိန် (p95) | မှတ်ချက် |
| --- | --- | --- |
| Location fix (cached < 60s) | 0–50 ms | cache မရှိလျှင် +300–800ms၊ ဒါကြောင့် ကြိုတင် warm လုပ် |
| TLS + auth (session reuse) | 40–80 ms | JWT 15m၊ handshake ပြန်မလုပ် |
| Jitter + cell snap (server) | < 1 ms | deterministic weekly jitter |
| Redis GEO / cell cache | 2–8 ms | 5km radius |
| Filter + exclude swiped | 5–15 ms | Redis set diff |
| Card stack assemble | 5–10 ms | 30 မိနစ် cache |
| Serialize + gzip | 5–10 ms | ~1–3 KB |
| Network (4G) | 50–150 ms | — |
| **စုစုပေါင်း** | **≈ 200–300 ms** | ရည်မှန်းချက်အတွင်း |

### ၂.၄ Data ဘယ်မှာ ဘယ်လို သိမ်းမည် (Storage routing)

| Data | Store | သက်တမ်း | မှတ်ချက် |
| --- | --- | --- | --- |
| Raw lat/lng | RAM only | request အပိတ်တွင် ဖျက် | log မှာလည်း မထည့် |
| Jittered position | Redis GEO | 5–10 မိနစ် | heartbeat ဖြင့် refresh |
| geohash-7 cell | PostGIS (point) | ၃၀ ရက် | တိကျမှု 153m ခန့်သာ |
| distance band / bearing | PostGIS | ၃၀ ရက် | client သို့ ပို့သည့် တစ်ခုတည်းသော အချက် |
| Radar on/off, pause | Postgres | အမြဲ | ပိတ်ထားလျှင် query မှ ဖယ် |
| Swipe ledger | Postgres + Redis set | အမြဲ / 90 ရက် | တစ်ကြိမ်သာ ခွင့်ပြု |

**Geohash cell အရွယ်အစား (အကိုးအကား):** length 6 = 1.22 km × 0.61 km၊ length 7 = 153 m × 153 m၊ length 8 = 38.2 m × 19.1 m [Source](https://www.movable-type.co.uk/scripts/geohash.html)။ ကျွန်ုပ်တို့သည် **7** ကို ရွေး (တိကျမှုနှင့် privacy ကြား မျှတမှု)၊ jitter 200–500m ကို မဖြစ်မနေ အရင် ထည့်ပြီးမှ snap လုပ်သည်။

**ရွေးချယ်စရာ — H3 (hexagon):** res 7 ၏ ပျမ်းမျှ edge 1.41 km၊ res 8 = 0.53 km [Source](https://h3geo.org/docs/core-library/restable/)။ Hexagon သည် အိမ်နီးချင်း အကွာအဝေး တူညီသဖြင့် ring query ပိုသန့်သည်။ သို့သော် geohash သည် Redis GEO နှင့် native ဖြစ်၍ **Phase 1 တွင် geohash + PostGIS**၊ လိုအပ်လျှင် H3 သို့ ပြောင်း (ADR အသစ်)။

**သတိထားရမည့်အချက်:** geohash တွင် ကပ်လျက် cell များ၏ prefix မတူနိုင်သော edge case ရှိသည်၊ ထို့ကြောင့် အိမ်နီးချင်း ၈ ခုကိုပါ ရှာရမည် [Source](https://www.movable-type.co.uk/scripts/geohash.html)။ Redis GEO က ဒီကိစ္စကို ကိုယ်တိုင် ဖြေရှင်းပေးသည်။

### ၂.၅ Trilateration တားဆီးမှု (၅ ထပ်)

1. **Band သာ ပြန်ပို့** — `under_1km / 1–3 / 3–5 / 5–10 / 10km+`။ မီတာအတိအကျ ဘယ်တော့မှ မပြ။
2. **Bearing bucket** ၈ မျက်နှာ (N, NE, E, …) — ဒီဂရီ အတိအကျ မဟုတ်။
3. **Deterministic weekly jitter** — user တစ်ဦးလျှင် တစ်ပတ်လုံး တူညီသော offset (200–500m)။ ထပ်ခါထပ်ခါ မေး၍ ပျမ်းမျှယူလျှင် မရအောင် (average က cell center ကိုသာ ရောက်)။
4. **Grid snap** — PostGIS တွင် `ST_SnapToGrid` ဖြင့် cell grid သို့ ချုပ်သည် [Source](https://postgis.net/docs/ST_SnapToGrid.html)။
5. **Query rate + notice** — radar 1 req / 5s၊ ထပ်ကျော်လျှင် 429။ ကိုယ့်တည်နေရာကို ဘယ်သူ ဘယ်နှစ်ခါ ကြည့်ခဲ့သည် ဆိုသည်ကို "Radar activity" တွင် ပြသည် (transparency)။

> **အရေးကြီး:** ဒီနည်းလမ်းများက အတိအကျ တည်နေရာ မပေါက်ကြားစေရန် **statistical အကာအကွယ်** ဖြစ်သည်၊ ပြည့်စုံသော သက်သေမဟုတ်။ ထို့ကြောင့် "Radar မှာ မပေါ်စေနဲ့" toggle နှင့် တစ်ကြိမ်တည်း ပိတ်နိုင်သော ခလုတ်ကို မဖြစ်မနေ ထားရမည်။
> 

---

## ၃။ "Nearby" နှစ်မျိုး — မတူညီသော စနစ် ၂ ခု

|  | **Nearby (Geo)** | **Nearby (Radio / P2P Transfer)** |
| --- | --- | --- |
| အတွေ့အကြုံ | အနီးဝန်းကျင်ရှိ လူများကို ကြည့် | အနီးရှိ ဖုန်းသို့ ဖိုင် ပို့ |
| အာရုံခံ | GPS | BLE + Wi-Fi Direct / Wi-Fi Aware |
| Internet | လို | **မလို** |
| ဒေတာ အခြေခံ | geohash cell + band | ephemeral session token |
| Privacy အန္တရာယ် | တည်နေရာ ခန့်မှန်းခံရနိုင် | ကိုယ့် device အမည် ပေါက်ကြားနိုင် |
| ပိတ်နိုင်သည် | Radar toggle | Transfer toggle |

### ၃.၁ Radio Nearby — လုံခြုံသော ရှာဖွေမှု (discovery)

| အဆင့် | လုပ်ဆောင်ချက် | စည်းမျဉ်း |
| --- | --- | --- |
| D1 | BLE advertise — **ephemeral token** (၆၀ စက္ကန့်တစ်ခါ ပြောင်း) | Device name / MAC ကို **ဘယ်တော့မှ** မကြော်ငြာ |
| D2 | Scan → token စုဆောင်း → server သို့ ပို့ (internet ရှိလျှင်) | Server က token→userId ကို ဖြေ |
| D3 | Internet မရှိလျှင် **QR / ၆ လုံး code** ဖြင့် တိုက်ရိုက် ချိတ် | Offline တွင် အလုပ်လုပ်ရမည် |
| D4 | ချိတ်ဆက်ခွင့် **လက်ခံ / ငြင်း** မဖြစ်မနေ မေး | Auto-accept လုံးဝ မရ |
| D5 | Session key (X25519 ECDH) ဖလှယ် → transfer session ဖွင့် | Key ကို memory-only |

### ၃.၂ Transfer Pipeline — ဖိုင်ကြီး ပို့ခြင်း

**လျင်မြန်စေသည့် အချက်များ**

| အချက် | တန်ဖိုး | အကြောင်း |
| --- | --- | --- |
| Chunk size | 4–8 MB | သေးလွန်းလျှင် overhead၊ ကြီးလွန်းလျှင် ပြန်စရာများ |
| Parallel stream | ၃ | Wi-Fi Direct ရဲ့ throughput ကို ထုတ်ယူ၊ ဆုံးရှုံးမှု ခံနိုင် |
| Resume | manifest + per-chunk hash | ချိတ်ပြတ်လျှင် ပြန်မစ |
| Verify | chunk-level ၏6၏ဍ္ဎ00ၐဟၐၐၐရဂဟရဟဪရ**ရဟဂဟဟ**ဟ၏0<u>ၐ</u>ဟၐၐ၏ဟ**ဂ**ဟ**ဟၐဟဟဟၐ**ဂၐဟဟဟဟၐရဂဂဟဂဟ**ဂ**ဂ**ဂ**ဂဂဂ**ရဟဟဟဟဟဟဟဟၐၑ**ၔဂဂဂ**ဂ**ဟဟ**ဟဟၐ0၀ဟ0** file-level | ဖိုင်ပျက်ကို လက်ခံမတင်ရ |
| Session TTL | ၁၀ မိနစ် idle | မပြီးလျှင် ဖျက် |

*Cloud path (internet ရှိလျှင်):* multipart upload ကို **5 MiB အနည်းဆုံး chunk** နှင့် **အပိုင်း ၁၀,၀၀၀** အများဆုံးဖြင့် လုပ်ရသည်၊ ၁၀၀ MB အထက် ဖိုင်များအတွက် multipart ကို best practice အဖြစ် AWS က အကြံပြုထားသည် [Source](https://docs.aws.amazon.com/AmazonS3/latest/userguide/mpuoverview.html)။ ကျွန်ုပ်တို့သည် presigned URL ကို chunk အလိုက် ထုတ်၍ client က တိုက်ရိုက် တင်၊ server က bytes မဖြတ်သန်း (cost + latency သက်သာ)။

**Fallback လှေကား (အစီအစဉ်တိုင်း):**

Wi-Fi Direct → Local hotspot + QR → Cloud upload/download (ဒေတာ သတိပေးချက်) → Offline queue (ချိတ်ရှိလျှင် အလိုအလျောက် ပို့)

**User မြင်ရမည့်အရာ:** channel ကို မပြ (Wi-Fi လား cloud လား မသိ)၊ `sending / waiting / sent / failed` ၄ ခုသာ ပြ။

---

## ၄။ App ၏ အချက်အလက်ပုံစံအကြမ်း (Data Shapes)

> အောက်ပါတို့သည် **field စာရင်း** ဖြစ်သည်။ ကွက်တိကို OpenAPI/DDL အဆင့်တွင် ချဲ့မည်။
> 

### ၄.၁ Core social entities

| Entity | အဓိက field | ကန့်သတ်ချက် / invariant |
| --- | --- | --- |
| **User** | id, phone(hash), username, displayName, avatarRef, birthday, locale, createdAt, status | phone ကို plain မသိမ်း (hash + encrypted) |
| **Session** | id, userId, deviceId, issuedAt, expiresAt, revokedAt, ipHash | အများဆုံး ၁၀ ခု၊ rotate ၃၀ ရက် |
| **Friendship** | userA, userB, state(pending/accepted/blocked), requestedBy, since | `userA < userB` (single row, pair-unique) |
| **Group** | id, name, visibility, memberCount, roles, joinPolicy | Admin/Moderator/Member |
| **Page** | id, name, category, verified, followerCount, roles | Owner/Admin/Editor/Analyst |
| **Post** | id, authorType(user/group/page), authorId, type, body, mediaRefs, audience, createdAt | audience: public/friends/onlyMe/custom |
| **Comment** | id, postId, parentId(depth≤2), authorId, body | nested 2 အထိ |
| **Reaction** | targetType, targetId, userId, kind | kind ၆ မျိုး၊ တစ်ဦး ၁ ခု |

### ၄.٢ Chat entities

| Entity | အဓိက field | ကန့်သတ်ချက် |
| --- | --- | --- |
| **Chat** | id, type, dedupeKey, memberCount, lastSeq, lastMessageAt | `dedupeKey` UNIQUE (1:1 / match chat ထပ်မဖြစ်ရ) |
| **Message** | chatId, **seq**, clientMsgId, senderId, type, bodyRef, replyTo, createdAt, editedAt | `(chatId, seq)` UNIQUE၊ `(chatId, clientMsgId)` UNIQUE |
| **ReadReceipt** | chatId, userId, lastReadSeq | monotonic max |
| **Presence** | userId, state, lastSeenBucket, ttl | TTL 70s၊ အတိအကျ အချိန် မပြ |

`seq` ကို **server က** သတ်မှတ်သည်။ Client က `clientMsgId` ပို့၍ ထပ်မံပို့လျှင် idempotent ဖြစ်သည်။

### ၄.၃ Location & Discovery entities

| Entity | field | မှတ်ချက် |
| --- | --- | --- |
| **LocationSnapshot** | userId, cell(h7), band, bearingBucket, accuracyM, capturedAt, expiresAt | **lat/lng မပါ** |
| **LiveLocation** (Redis) | userId, jitteredPoint, updatedAt, ttl | hot index |
| **NearbyQueryReq** | cell(h7), radiusKm, filters{ageMin, ageMax, gender, interests}, cursor, limit | raw GPS မပါ |
| **NearbyItem** | userId, displayName, photosRef, distanceBand, bearingBucket, verifiedBadge, lastActiveBucket | ~60 bytes |
| **DatingProfile** | userId, displayName, photos[], bio(≤300), interests[], lookingFor, height, job, edu, verified, visible, paused | Social profile နှင့် **သီးခြား** |
| **Swipe** | actorId, targetId, action(like/pass/superlike), createdAt | `(actorId, targetId)` UNIQUE |
| **Match** | userA, userB, chatId, matchedAt, state | `(userA, userB)` UNIQUE (race-safe) |

### ၄.၄ Transfer entities

| Entity | field | မှတ်ချက် |
| --- | --- | --- |
| **TransferSession** | id, senderId, receiverId, channel(wifidirect/hotspot/cloud/queue), state, createdAt, expiresAt | state: offered→accepted→transferring→verifying→done/failed |
| **Manifest** | sessionId, fileName, mimeType, totalBytes, chunkSize, chunkCount, fileHash | ဖိုင်အမည်ကို sanitize |
| **ChunkReceipt** | sessionId, index, hash, receivedAt | ပြန်လည် ဆက်လုပ်ရန် အခြေခံ |

### ၄.၅ Media entity

| field | မှတ်ချက် |
| --- | --- |
| assetId, ownerId, contentHash, mimeType, sizeBytes, status | status: pending→scanning→ready→blocked |
| variants[] (webp_s/m/l, hls_480/720, opus) | CDN key တွင် content-hash သုံး → dedupe |
| scanResult (nsfw, csam, virus) | **fail-closed**: မစစ်ရသေးလျှင် မပြ |

---

## ၅။ အဆုံးမှ အဆုံး လမ်းကြောင်း ၂ ခု

### ၅.၁ "Radar ဖွင့်သည်" (Online, Social user)

### ၅.၂ "Offline တွင် 1.5GB ဗီဒီယို ပို့သည်"

**ဒေတာ ပမာဏ ခန့်မှန်း:** 1.5 GB ကို effective 10 MB/s ဖြင့် ပို့လျှင် ~၂.၅ မိနစ်။ (Wi-Fi Direct ရဲ့ အမှန်တကယ် throughput သည် စက်နှင့် ပတ်ဝန်းကျင်အပေါ် များစွာ မူတည်သည်၊ ထို့ကြောင့် UI တွင် **ခန့်မှန်းချိန်** ကို စဉ်ဆက် update လုပ်ရမည်၊ ကတိမပေးရ။)

---

## ၆။ လုံခြုံရေး / ကိုယ်ရေးကာကွယ်မှု Gate — အလွှာအလိုက်

| အလွှာ | Gate | မအောင်လျှင် |
| --- | --- | --- |
| Client | Permission (Location / Bluetooth / Nearby) | ရှင်းလင်းသော ရှင်းပြချက် + "နောက်မှ" |
| API | `AgeGateGuard` (Dating) | 403 `AGE_GATE_REQUIRED` |
| API | Radar visibility / pause | 403/404 **မကွဲပြားစေ** |
| API | Rate limit (radar 1/5s) | 429 + Retry-After |
| Service | Privacy matrix §7.3 (field-level omission) | field ကို ဖြတ်၍ မပို့ (ADR-10) |
| Transfer | Accept/Reject + session key | auto-reject |
| Media | NSFW/CSAM/virus scan | fail-closed (ADR-09) |
| Encryption | Secret chat = Signal Double Ratchet | key server တွင် မရှိ [Source](https://signal.org/docs/specifications/doubleratchet/) |

---

## ၇။ ပျက်ကွက်မှု (Failure) နှင့် User မြင်ရမည့် အခြေအနေ

| ပြဿနာ | စနစ် လုပ်ဆောင်ချက် | User မြင် |
| --- | --- | --- |
| GPS မရ / accuracy ညံ့ | နောက်ဆုံး cell ကို ၁၀ မိနစ်အထိ သုံး | "တည်နေရာ အနည်းငယ် မတိကျပါ" |
| Redis ကျ | PostGIS သို့ ကျ | နှေးသည်၊ error မဟုတ် |
| PostGIS ကျ | Redis တစ်ခုတည်းဖြင့် ဆက် | ရလဒ် နည်း |
| Bluetooth ပိတ် | Cloud path ကမ်း | "အနီးကပ် ပို့လို့မရ၊ internet ဖြင့် ပို့မလား?" |
| ဖိုင် ပျက် | chunk ပြန်တောင်း ၃ ကြိမ် → ရပ်ဆိုင်း | "ပို့မရပါ၊ ပြန်ကြိုးစားမလား?" |
| Connect ပြတ် | manifest မှ resume | ရာခိုင်နှုန်း ဆက်ပြ |
| Spam / bot | device + behavior score | မမြင်ရ (silent) |

---

## ၈။ ဆုံးဖြတ်ရန် ကျန်ရှိသော ကိစ္စများ (သင့်ဆုံးဖြတ်ချက် လိုသည်)

1. **Geohash vs H3** — Phase 1 geohash (Redis native)၊ ဒါပေမယ့် ring query ပိုများလာလျှင် H3 သို့ ကြိုတင်ပြောင်းမလား?
2. **Jitter ကာလ** — ၁ ပတ် vs ၁ ရက်? (Geohash vs H3 — Phase 1 geohash (Redis native)၊ ဒါပေမယ့် ring query ပိုများလာလျှင် H3 သို့ ကြိုတင်ပြောင်းမလား?၁ ရက် = privacy ပိုကောင်း၊ ဒါပေမယ့် "တစ်နေရာတည်း နေသူ" ဆိုသည်ကို ပြနိုင်ခြင်း နည်း)
3. **Background location** — launch တွင် လုံးဝ မသုံးရန် အကြံပြုသည် (battery + privacy + store review)။ လက်ခံမလား?
4. **Band အရေအတွက်** — ၅ ခု (under_1, 1–3, 3–5, 5–10, 10+) လုံလောက်သလား?
5. **P2P throughput ကတိ** — marketing တွင် "10 GB ပို့နိုင်" ဟု ပြောမည်လား? (စက်ပေါ် မူတည်၍ မရနိုင်)
6. **Transfer history** — ပို့ခဲ့သည့် ဖိုင်စာရင်းကို server တွင် သိမ်းမလား? (သိမ်းလျှင် metadata ပေါက်ကြားနိုင်)
7. **Radar ကို Social user မြင်နိုင်ခြင်း** — Profile အောက်တွင်သာ ထားမည်လား၊ Discover tab တွင် လုံးဝ မပေါ်စေရန် အတည်ပြုနိုင်မလား?

---

## ၉။ နောက်တစ်ဆင့် (တစ်ခု ရွေးပါ)

| ရွေးချယ် | ရလဒ် |
| --- | --- |
| **A** | `location-and-nearby-spec.md` — Location/Discovery/Transfer module အပြည့်အစုံ (state machine, error code, API contract ပုံစံ, privacy test cases) |
| **B** | `data-model-v1.md` — entity ၂၀ ခန့်၏ field, index, partition key, retention, cascade rule အပြည့် |
| **C** | Latency/privacy အတွက် **acceptance test list** (trilateration ကာကွယ်မှု စမ်းသပ်နည်း အပါ) |
| **D** | Nearby Transfer ၏ **channel selection logic + fallback** အသေးစိတ် (offline-first edge case အားလုံး) |

ကျွန်ုပ်၏ အကြံပြုချက်: **A → B** အစီအစဉ်ဖြင့် သွားပါ။ ဘာကြောင့်ဆိုသော် Location နှင့် Transfer သည် ဒီ app ၏ တစ်ခုတည်းသော ကွဲပြားမှု (differentiator) ဖြစ်ပြီး၊ data model ကို နောက်မှ ချဲ့လျှင် migration ကုန်ကျစရိတ် ကြီးသည်။