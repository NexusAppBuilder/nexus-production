# Phase 2 prompt ကို coding agent ထံ ပို့ရန် အဆင့်စဉ်

ဤစာရွက်သည် `PHASE-2-IDENTITY.md` ပါ prompt ကို agent တစ်ခုထံ ပို့ပြီး ရလဒ်ကို ဂိတ်အထိ
ယူဆောင်ရန် အစဉ်လိုက် လုပ်ရမည့် အဆင့်များ ဖြစ်သည်။ အဆင့်တစ်ခုစီတွင် "လုပ်ရမည်"၊
"မျှော်မှန်းရလဒ်" နှင့် "မအောင်လျှင်" သုံးပိုင်း ပါသည်။

> မစခင် သိထားရန် — Phase 2 သည် G0 ပိတ်ပြီးမှ စနိုင်သည်။ `bash scripts/preflight-phase2.sh`
> က `PREFLIGHT OK` မပေးလျှင် အဆင့် ၁ သို့ ပြန်သွားပါ။

---

## အပိုင်း A — ကြိုတင်ပြင်ဆင်မှု (တစ်ကြိမ်သာ)

### အဆင့် ၁ — repo နှင့် branch အခြေအနေ ဆုံးဖြတ်

```bash
cd ~/Documents/nexus        # သင့် checkout လမ်းကြောင်း
git fetch origin
git log --oneline -3
```

ဆုံးဖြတ်ရန် — build kit ဖိုင်များ (`scripts/preflight-phase2.sh`, `docs/build-kit/`) သည်
PR #1 (`docs/rules-v1`) တွင်သာ ရှိသည်။

| အခြေအနေ | လုပ်ရမည် |
|---|---|
| PR #1 ကို merge ပြီး | `main` မှ branch ဖြတ် |
| PR #1 ကို မဖြတ်ရသေး၊ ဒါပေမယ့် Phase 2 စချင်တယ် | `docs/rules-v1` မှ branch ဖြတ် (kit ပါလာမည်) ပြီး နောက်မှ rebase |

```bash
git switch -c feat/auth-identity origin/docs/rules-v1   # သို့မဟုတ် origin/main
```

**မျှော်မှန်းရလဒ်**: `scripts/preflight-phase2.sh` ဖိုင် ရှိသည်။
**မအောင်လျှင်**: `ls scripts/` ဖြင့် စစ်၊ မရှိလျှင် အပေါ်ဇယားအတိုင်း branch အရင်းအမြစ် ပြောင်း။

### အဆင့် ၂ — toolchain နှင့် dev stack

```bash
go version          # go1.27.1
docker version
cp -n .env.example .env
make up && make status
```

**မျှော်မှန်းရလဒ်**: container နှစ်ခု `healthy`။
**မအောင်လျှင်**: `PHASE-0-GUIDE.md` §2, §4 သို့ ပြန်။

### အဆင့် ၃ — preflight ကို run ပြီး output သိမ်း

```bash
bash scripts/preflight-phase2.sh | tee /tmp/phase2-preflight.txt
```

**မျှော်မှန်းရလဒ်**: နောက်ဆုံးလိုင်း `PREFLIGHT OK`။
**မအောင်လျှင်**: `FAIL` row တစ်ခုချင်းစီကို ဖြေရှင်းပြီး ပြန် run။ `FAIL` ကျန်နေစဉ် မခိုင်းပါနှင့်။

### အဆင့် ၄ — agent အတွက် ဖတ်ခွင့် ပြင်ဆင်

Agent တွင် ရှိရမည့် အချက်:

- [ ] repo checkout လမ်းကြောင်း (သို့မဟုတ် repo access)
- [ ] ဖတ်ရန် ဖိုင်စာရင်း — Part 03 §5, Part 04, Part 05 §4.1–4.6, Part 08, playbook §2
- [ ] ရေးခွင့် — branch တစ်ခုတည်းသာ (`feat/auth-identity`)，`main` မဟုတ်
- [ ] လျှို့ဝှက်ချက် **မပါ** — prompt တွင် token၊ password၊ key မထည့်ပါ

---

## အပိုင်း B — prompt ပို့ခြင်း

### အဆင့် ၅ — prompt ကို တစ်စောင် တစ်ခါ ပို့

`PHASE-2-IDENTITY.md` §၃ ပါ အကွက်ကို **အပြည့်** ကူးပြီး ပို့ပါ။ တစ်စောင်တည်း ပို့ပါ —
ရှေ့စကားပြောစရာ မလို၊ နောက်ထပ် အကြံပြုချက် မလိုအပ်။

**မျှော်မှန်းရလဒ်**: agent က `STEP 0` (preflight) ပြီး `STEP 1` (plan) ကို ပြန်ပေးသည်။
**မအောင်လျှင်**:

| ဖြစ်ရပ် | လုပ်ရမည် |
|---|---|
| ကုဒ် တန်းရေးချသည် | ရပ်ခိုင်း၊ "STEP 0 and STEP 1 only, no code yet" ဟု ပြန် |
| `013` ကို ပြင်လိုသည် | ငြင်း၊ "Part 03 §5 is canonical; copy the DDL" |
| endpoint အသစ် တီထွင် | ငြင်း၊ ဂိတ်စည်းမျဉ်း ချိုးဖောက်မှု |
| preflight FAIL ကို ကျော်သွား | ရပ်ခိုင်း၊ "stop and report the FAIL rows" |

### အဆင့် ၆ — plan ကို စစ် (၅ ချက်)

| # | စစ်ရမည် | မပါလျှင် |
|---|---|---|
| 1 | migration / domain / transport / tests လေးပိုင်း ခွဲထား | ပြန်ခိုင်း |
| 2 | `ops.audit_log` ကို သုံး၊ အသစ် မတီထွင် | ပြန်ခိုင်း |
| 3 | error code သုံးခု အတိအကျ (`DEVICE_BOUND`, `DEVICE_MIGRATION_LIMIT`, `REFRESH_REUSE`) | ပြန်ခိုင်း |
| 4 | test ၁၄ ခု အမည်စာရင်း ပြည့်စုံ | ပြန်ခိုင်း |
| 5 | 012 နှင့် Phase 3 ကို မထိကြောင်း ကတိ | ပြန်ခိုင်း |

အတည်ပြုလျှင် ဤစာသားကို ပို့:

```text
Plan approved. Execute STEP 2 only (migration 013). Do not start STEP 3.
Show the full command output for make migrate-fresh and stop.
```

### အဆင့် ၇ — အဆင့်လိုက် လုပ်ခိုင်း (တစ်ဆင့်စီ ရပ်)

```text
STEP 2 verified. Proceed to STEP 3 (tokens) only. Stop after the tests you
add for rotation and reuse-burn are green; show both outputs.
```

ဤပုံစံဖြင့် STEP 3 → 4 → … → 11 အထိ ဆက်ပါ။ တစ်ဆင့်လျှင် **တစ်ကြိမ်သာ** ခိုင်း၊
output ကို log ထဲ ကူးထည့် (အဆင့် ၁၂)။

**မျှော်မှန်းရလဒ်**: STEP တစ်ခုစီတွင် command + output + test အမည်များ။
**မအောင်လျှင်**: တူညီသော အမှား နှစ်ကြိမ် ဆိုလျှင် ရပ်ခိုင်း —

```text
Stop. Same failure twice. Report in the BLOCKED format: what you did, the exact
command and output, what you need from me, and two options (A/B).
```

---

## အပိုင်း C — ရလဒ်ကို လက်ခံခြင်း

### အဆင့် ၈ — diff ကို စစ်

```bash
git diff --stat origin/docs/rules-v1...HEAD
git diff --name-only origin/docs/rules-v1...HEAD
```

ခွင့်မပြုသည့် ဖိုင် ပါလာလျှင် ရပ်:

- [ ] `backend/migrations/012_ops_foundation.sql` ပြင်ထားခြင်း မရှိ
- [ ] `rules/` နှင့် `docs/production-guide/` ပြင်ထားခြင်း မရှိ (evidence မှလွဲ၍)
- [ ] Phase 3+ ဖိုင် (feed, chat, ledger) မပါ
- [ ] dependency အသစ်ရှိလျှင် PR body တွင် အကြောင်းပြချက် ပါ

### အဆင့် ၉ — test နှင့် migrate ကို ကိုယ်တိုင် ပြန် run

```bash
make migrate-fresh
cd backend && go test -race ./... && go test -race -tags=integration ./tests/integration/... -count=1
```

**မျှော်မှန်းရလဒ်**: version 13၊ test အားလုံး အောင်၊ test ၁၄ ခု အမည်အတိုင်း ရှိ။
**မအောင်လျှင်**: agent ပြောသည့် "အောင်တယ်" ကို မယုံပါနှင့် — output ကို တောင်းပါ။

### အဆင့် ၁၀ — PR ဖွင့် (draft)

```bash
git push -u origin feat/auth-identity
cat > /tmp/phase2-pr-body.md <<'MD'
## ရည်ရွယ်ချက်
<တစ်ကြောင်း>

## ပြောင်းလဲမှု
- <ဖိုင် တစ်ကြောင်းစီ>

## စမ်းသပ်မှု
    <command နှင့် output ကို ၄ ကွက်ခွာ၍ ကူးထည့်>

## Rollback
<migration ကို ဘယ်လို ပြန်ရုပ်>

## G1 rows
| Row | Artifact |
|---|---|
MD

gh pr create --draft --base docs/rules-v1 \
  --title "feat(auth): Phase 2 identity — migrations, tokens, device binding" \
  --body-file /tmp/phase2-pr-body.md
```

PR body တွင် ပါရမည်: ရည်ရွယ်ချက်၊ ပြောင်းလဲမှု စာရင်း၊ စမ်းသပ်မှု (command + output)၊
rollback နည်း၊ G1 row များ။

### အဆင့် ၁၁ — CI အစိမ်းရကြောင်း စစ်

```bash
gh pr checks --watch
```

`backend` job သည် ယခု အသက်ဝင်နေရမည် (go.mod ရှိပြီ)။ `docs`, `security` လည်း အစိမ်းရရမည်။

### အဆင့် ၁၂ — dispatch log ရေးပြီး evidence ဖြည့်

`docs/production-guide/evidence/G1.md` တွင် row တစ်ခုချင်း artifact ထည့်ပါ။
ထို့နောက် အောက်ပါ မှတ်တမ်းကို သိမ်းပါ (agent အသစ် ပြောင်းလျှင် အသုံးဝင်သည်):

```markdown
# Phase 2 dispatch log
- ရက်စွဲ:
- Agent / model:
- Prompt: docs/build-kit/prompts/PHASE-2-IDENTITY.md @ <commit>
- Branch: feat/auth-identity
- အဆင့် ပြီးခဲ့သည်: STEP 0–11
- ကျရှုံးမှုများ: <အကြိမ်ရေ + အကြောင်း>
- နောက်ဆုံး SHA: <sha> | CI run: <url>
- ကျန်သည်: <row / လုပ်ငန်း>
```

### အဆင့် ၁၃ — ဂိတ် G1 ကို လူက လက်မှတ်ထိုး

G1 row အားလုံး ပြည့်မှ `evidence/G1.md` တွင် Eng lead + Product လက်မှတ်။
မပြည့်သော row ရှိလျှင် ဂိတ် မပိတ်၊ နောက် phase မစ။

---

## အပိုင်း D — လမ်းတွင် သတိထားရန်

| လက္ခဏာ | အဓိပ္ပာယ် | တုံ့ပြန်ပုံ |
|---|---|---|
| agent က phase နှစ်ခု ရော | ဂိတ် စည်းမျဉ်း ချိုးဖောက် | ရပ်၊ "Phase 2 only" |
| "အလုပ်လုပ်တယ်" ဟု output မပြ | အထောက်အထား မရှိ | command + output တောင်း |
| RLS ဖျက်ပြီး test အောင် | လုံခြုံရေး ဆုတ်ယုတ် | ရပ်၊ policy ပြန်ထည့်ခိုင်း |
| test ကို skip/pending ထား | ဂိတ် မပိတ်နိုင် | ဖျက်၊ ပြန်ရေးခိုင်း |
| migration 013 ကို ပြင်ဆင် "ပိုကောင်း" ဆို | canonical ကို ချိုးဖောက် | ငြင်း၊ Part 03 အတိုင်း |
| လျှို့ဝှက်ချက် prompt/log ထဲ ပါ | ဖောက်ထွင်း အန္တရာယ် | ရပ်၊ key လဲ |

## အတိုချုပ် — ပို့ရန် စာသား ၃ မျိုး

1. **စခန်း**: prompt အကွက်အပြည့် (တစ်စောင်)
2. **အတည်ပြု**: `Plan approved. Execute STEP n only. Show command output and stop.`
3. **ရပ်**: `Stop. Same failure twice. Report in the BLOCKED format with two options.`
