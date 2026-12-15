# NEXUS — VPN-free Access Test Protocol (Myanmar)

**သဘာဝ:** သီးခြား **Engineering Validation** — governance decision မဟုတ်။ Data Retention (`RD-043`) နှင့် မဆိုင်ပါ။
**ရည်ရွယ်ချက်:** မြန်မာမှ **VPN မသုံးဘဲ** NEXUS ကို သုံးနိုင်ခြင်း ရှိ/မရှိ ကို သက်သေနှင့် စမ်းသပ်ရန်။
**အခြေအနေ:** မစမ်းရသေး — ဤစာရွက်သည် လုပ်ထုံးလုပ်နည်းသာ။ ရလဒ် ရမှသာ "PASS" ဟု မရေးရ။
**ရက်စွဲ:** 2026-12-15 (KOMAW / Owner ညွှန်ကြားချက်) · **မှတ်တမ်း:** Rev D §16 (p95 ≤ 300 ms, availability 99.5 %, crash-free 99.8 %)

---

## ၁။ နယ်ပယ်

| ပါဝင် | မပါဝင် |
|---|---|
| Myanmar Mobile Data (SIM ၄) + Fixed Broadband (၂) | VPN ဖွင့်ထားသည့် စမ်းသပ်မှု |
| DNS · TLS · API reachability | OTP / SMS (INV-01 — စနစ်ထဲ မရှိ) |
| Login · Chat · Nearby · Media Upload | Performance tuning / optimization |
| Latency · timeout · packet loss · failure rate | ဘဏ္ဍာရေး / ဥပဒေ ဆုံးဖြတ်ချက် |
| VPN-off သက်သေ + Evidence | — |

---

## ၂။ ကြိုတင်ပြင်ဆင်ရမည့်အရာ

| အရာ | အတိအကျ |
|---|---|
| Device | Android ၂ လုံး (OS ၁၂ နှင့် ၁၄) · iOS ၁ လုံး (17+) — **အားလုံး factory-fresh** |
| SIM | Mobile operator ၄ ခု (ဥပမာ MPT, ATOM, U9, Mytel — တကယ်သုံးသည့် operator ကို မှတ်ရ) · တစ်ခုစီ ဒေတာ ≥ 2 GB |
| Fixed line | Broadband ၂ ခု (ဥပမာ FTTH ၁ + WISP ၁) |
| Laptop | DNS/TLS တိုင်းတာရန် (Wi-Fi → phone hotspot ဖြင့် လုပ်ရမည်) |
| Tools | `dig`, `openssl s_client`, `curl` · phone တွင် `curl`/browser |
| Build | Latest APK/TestFlight — version ကို မှတ်ရ |
| Clock | ဖုန်း + laptop ကို **Asia/Yangon (UTC+06:30)** auto time |
| Host | `<API_HOST>` · `<CDN_HOST>` = developer ပေးသည့် စစ်မှန်သော host (ဤစာရွက်တွင် placeholder) |

**အထောက်အထား မလုပ်ရ:** ဖုန်းနံပါတ် · အခြားသူ၏ ဒေတာ · password/token ပါသည့် screenshot။

---

## ၃။ စမ်းသပ်သည့် ကွန်ရက် (Network Matrix)

| ID | Network | သက်သေ မှတ်ရ |
|---|---|---|
| `N1` | Mobile — operator ၁ (4G/LTE) | operator အမည် · SIM slot · signal bar · APN |
| `N2` | Mobile — operator ၂ | “ |
| `N3` | Mobile — operator ၃ | “ |
| `N4` | Mobile — operator ၄ | “ |
| `N5` | Fixed — broadband ၁ | ISP · plan · router |
| `N6` | Fixed — broadband ၂ | “ |

---

## ၄။ အုပ်စု ၇ ခု — လုပ်ဆောင်ရန်

### `T-A` VPN ပိတ်ထားကြောင်း သက်သေ (စမ်းသပ်မှု တစ်ခုစီ မတိုင်မီ)

| ခြေလှမ်း | Android | iOS |
|---|---|---|
| ၁ | Settings → Network & internet → **VPN = None** screenshot | Settings → VPN → **Not Connected** screenshot |
| ၂ | Browser → `https://www.cloudflare.com/cdn-cgi/trace` → **`warp=off`** ဖြစ်ကြောင်း screenshot | ထို့အတူ |
| ၃ | Laptop: `curl -s https://www.cloudflare.com/cdn-cgi/trace \| grep -E 'ip=\|loc=\|warp='` | — |

**မှတ်ရ:** `warp=off` မဟုတ်လျှင် ထို run ကို **ပယ်**။ ပြီးမှ ပြန်စ။

### `T-B` DNS Resolution

```bash
dig <API_HOST> A +stats
dig <CDN_HOST> A +stats
# မှတ်ရ: Query time · ANSWER count · ပြန်လာသော IP (အနည်းဆုံး ၁)
```
- `dig` မရှိရင်: `nslookup <API_HOST>`
- **စစ်ရ:** ISP DNS က ဖြေနိုင်သလား · NXDOMAIN / SERVFAIL / timeout ရှိလား · ရလာသည့် IP က တစ်ခုတည်းလား

### `T-C` TLS Handshake

```bash
curl -sS -o /dev/null -w "namelookup=%{time_namelookup} connect=%{time_connect} tls=%{time_appconnect} ttfb=%{time_starttransfer} total=%{time_total} code=%{http_code}\n" https://<API_HOST>/health
openssl s_client -connect <API_HOST>:443 -servername <API_HOST> </dev/null 2>/dev/null | openssl x509 -noout -issuer -dates
```
- **စစ်ရ:** handshake ပြီးစီးသလား · certificate မှန် (issuer/expiry) သလား · **interception / RST / timeout** ရှိသလား (error message အတိအကျ မှတ်)

### `T-D` API Reachability (per network)

```bash
for i in 1 2 3 4 5; do curl -sS -o /dev/null -w "%{http_code} %{time_total}\n" https://<API_HOST>/health; done
```
- အနည်းဆုံး **20 samples** ရရန် repeat · **code, total time, error text** မှတ်
- **စစ်ရ:** login endpoint, nearby endpoint, upload presign endpoint — ၃ ခုစလုံး တစ်ချိန်တည်း ရနိုင်သလား

### `T-E` Login · Chat · Nearby · Media Upload (app ထဲ)

| လုပ်ဆောင်ချက် | လုပ်ပုံ | မှတ်ရ |
|---|---|---|
| Login | Google / Apple / Guest (ဖုန်း no OTP) | အောင်မြင်/မအောင် · စက္ကန့် · error |
| Chat | Match ဖြစ်ပြီး message ပို့/လက်ခံ | deliver time · attachment |
| Nearby | Discovery screen ဖွင့် | card load time · count · empty/error |
| Media Upload | ဓာတ်ပုံ ၁ (≤5 MB) တင်ရန် | presign → upload → complete စက္ကန့် · success % |
| Delete account (optional) | Settings → Account → Delete | confirmation flow ရသလား (မနှိပ်ဘဲ ရပ်) |

### `T-F` Latency · Timeout · Packet Loss · Failure Rate

| မက်ထရစ် | တိုင်းတာပုံ | PASS (အဆို) |
|---|---|---|
| DNS query | `dig` +stats | ≤ **300 ms** |
| TLS handshake | `curl %{time_appconnect}` | ≤ **1.0 s** |
| API p95 | 20 samples, sort, 19th value | ≤ **300 ms** (§16) |
| Timeout | စုစုပေါင်း sample ထဲ timeout | **0 %** |
| Failure rate | 5xx + connection fail ÷ total | **< 1 %** |
| Packet loss | `ping -c 20 <API_HOST>` | **< 2 %** |
| Upload success | ၅ ကြိမ်အနက် | **≥ 99 %** (§16) |
| Crash | app crash ရှိသလား | **0** |

> ဤ PASS ကိန်းများသည် §16 NFR နှင့် ညှိထားသည်။ **မဆွဲရ** — မရလျှင် FAIL ဟု မှတ်ရ။

### `T-G` Evidence (record တစ်ခုလျှင်)

| အကွက် | ဥပမာ |
|---|---|
| `run_id` | `V01-N1-20261215-1400` |
| Date/time | `2026-12-15 14:05 +06:30` |
| ISP / Operator | တကယ်ရှိသည့် အမည် |
| Network type | 4G / LTE / FTTH |
| Device + OS | `Pixel 7 / Android 14` |
| App version | build no. |
| VPN proof | screenshot ၂ ခု (Settings + `warp=off`) |
| Results | `T-B`…`T-F` ကိန်းများ |
| Raw files | `pcap`/screenshot/log — ဖိုင်အမည်တွဲ |

**ဖိုင်အမည်ပုံစံ:** `VPNFREE_<run_id>_<T-A…T-G>.png|txt`
**နေရာ:** run တစ်ခုလျှင် folder ၁ ခု · အားလုံးကို `evidence/vpnfree/<date>/`

---

## ၅။ လုပ်ဆောင်သည့် အစီအစဉ် (တစ်နေ့)

| အချိန် | လုပ်ဆောင်ချက် |
|---|---|
| 09:00 | Device/SIM စစ် · app install · clock စစ် · `T-A` သက်သေ |
| 09:30 | `N1` → `T-B` → `T-C` → `T-D` (20 samples) → `T-E` → `T-F` |
| 11:00 | `N2` ထို့အတူ |
| 13:00 | `N3` · `N4` |
| 15:00 | `N5` · `N6` (fixed) |
| 16:30 | အားလုံး ပြန် run တစ်ကြိမ် (reliability — time-of-day ကွဲ) |
| 17:30 | ရလဒ် ဇယား ဖြည့် · FAIL များ မှတ် · Evidence folder ပိတ် |

**နှောင့်နှေးမှု စည်းမျဉ်း:** timeout ဖြစ်လျှင် **၁၅ မိနစ်စောင့်ပြီး ၁ ကြိမ်သာ** ထပ်စမ်း။ ထပ်မရလျှင် FAIL — VPN မဖွင့်ရ။

---

## ၆။ ရလဒ် ဇယား (ဗလာ — ဖြည့်ရန်)

| run_id | Network | DNS ms | TLS s | API p95 ms | Timeout % | Fail % | Loss % | Login | Chat | Nearby | Upload | VPN proof | ရလဒ် |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| | N1 | | | | | | | | | | | ☐ | |
| | N2 | | | | | | | | | | | ☐ | |
| | N3 | | | | | | | | | | | ☐ | |
| | N4 | | | | | | | | | | | ☐ | |
| | N5 | | | | | | | | | | | ☐ | |
| | N6 | | | | | | | | | | | ☐ | |

**ရလဒ် စည်းမျဉ်း:** Network တစ်ခုတွင် T-E (၄ လုပ်ဆောင်ချက်) အားလုံး အောင်မြင် **+** T-F PASS ၆/၈ → ထို network = **PASS**။ မဟုတ်လျှင် **FAIL** + ဘယ် step မှာ ဘာ error လဲ အတိအကျ။

---

## ၇။ မှတ်တမ်း

| အချက် | အနေအထား |
|---|---|
| Protocol | ✅ ဤစာရွက် (2026-12-15) |
| စမ်းသပ်ပြီးလား | ❌ **မရှိသေး** — ရလဒ် မရရှိသေးပါ |
| Network ၆ ခု ရလဒ် | ⏳ ဗလာ |
| VPN-free PASS | ⏳ **ဆုံးဖြတ်မရ** — စမ်းပြီးမှ |
| Governance | Engineering evidence သာ · Repo write/commit/push မရှိ |
