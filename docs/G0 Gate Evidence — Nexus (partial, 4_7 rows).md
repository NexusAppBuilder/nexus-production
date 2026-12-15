# Gate G0 — Foundations

> **⚠ Canonical alignment notice (2026-12-16):** ဤဖိုင်သည် **technical guide proposal (precedence အလွှာ ၄ — `rules/RULES.md` §3၊ `RD-026`)** ဖြစ်သော guide-local evidence record ဖြစ်သည်။
>
> - **States (`RULES.md` §4):** canonical vocabulary မှာ `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`။ ဤဖိုင်ရှိ `PASS` / `PARTIAL` / `OPEN` / `DONE` တို့သည် **guide-local evidence status များသာ** — canonical state မဟုတ်ပါ။ `[RATIFIED]`/`[CLOSED]` သည် canonical state မဟုတ်။ Agent ကိုယ်တိုင် ဂိတ်ပိတ်ခြင်း/`PROPOSED` → `APPROVED` မြှင့်ခြင်း မလုပ်နိုင်ပါ (`GOV-04`); artifact မရှိဘဲ PASS မမှတ်ရ (`GOV-09`); `OPEN`/`PENDING` ကို resolved အဖြစ် မသုံးရ (`GOV-10`)။
> - **Gate names (`RD-037`, 2026-12-15):** Owner-ratified gate အမည်များမှာ Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout ဖြစ်သည်။ `G0`–`G8`၊ `Phase 0`, `Part 13 §9.1` စသည်တို့သည် guide-local working label/reference များသာ — `project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md` §9.1 တွင် `G0–G8` definitions အဖြစ် ရှိသည်။
> - **Guide-set references (ဤ repo ၏ tracked လမ်းကြောင်းများ):** Part 02 §1 → `project-building/00-foundations/02-DEVELOPMENT.md` §1; Part 13 §9.1 → `project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md` §9.1; Part 10 RB-02 → `project-building/12-operations-runbooks/10-OPERATIONS-RUNBOOKS.md` §RB-02; Part 09 → `project-building/09-infrastructure-cicd/09-INFRASTRUCTURE-CICD.md`။ Guide set က evidence လမ်းကြောင်းကို `docs/production-guide/evidence/G0.md … G8.md` ဟု ဖော်ပြသည် (`13-QA-RELEASE-GATES.md:471`) — ဤဖိုင်၏ အမည်/တည်နေရာ (`docs/G0 Gate Evidence — Nexus (partial, 4_7 rows).md`, untracked) သည် guide-local `PROPOSED` ဖြစ်သည်။
> - **ID namespaces:** canonical `O-xx`/`RD-xx`/`[O]-xx` နှင့် guide-local `G0`–`G8`/`E-01`…`E-03`/`Phase N` များကို မရောရ။ canonical `O-11` = `applicationId` `PENDING` (`APK-02`); `[O]-07`/`RD-021` store payments `OPEN`; `O-17`/`LEG-01`–`LEG-03` `PENDING`။
> - **Provenance / staleness (verified 2026-12-16 against repo `NexusAppBuilder/nexus-production`, HEAD `9ff8e45`, commits 41):** အောက်ပါ candidate SHA နှင့် CI run သည် **အခြား repository (`cmasoftwarecom-cell/Nexus`) ၏ snapshot** ဖြစ်သည် — ဤ repo ၏ history တွင် `aacdcce34ae59b5f6f327d41b882f88f24645cfc` မရှိပါ (`git cat-file` → not found); run `49642488140` ကို ဤ repo ၏ Actions တွင် HTTP 404 ပြန်သည်; ဤ repo ၏ PR #1 သည် `ci/g0-supply-chain` (`MERGED`) ဖြစ်ပြီး `docs/rules-v1` draft မဟုတ်ပါ။ ဤ repo ၏ tracked tree တွင် `backend/`, `scripts/`, `.github/workflows/`, `docker-compose.dev.yml`, `Makefile`, `.gitleaks.toml` မရှိပါ။ ထို့ကြောင့် အောက်ပါ row 1/2/4/5 ၏ PASS များသည် **provenance သာ** ဖြစ်ပြီး ဤ repo ၏ လက်ရှိ ဂိတ်အထောက်အထားအဖြစ် မမှတ်ရပါ (`GOV-09`)။ Row တစ်ခု ပိတ်မည်ဆိုလျှင် ဤ repo ၏ လက်ရှိ `main` SHA တစ်ခုပေါ်တွင် ပြန်လည် run ပြီး commit SHA + CI run URL + artifact ကို ဤ repo အတွင်း မှတ်ရမည်။

- Candidate SHA: `aacdcce34ae59b5f6f327d41b882f88f24645cfc` (branch `docs/rules-v1`, PR #1 draft)

> *(Provenance note — 2026-12-16: SHA, branch နှင့် PR #1 ဖော်ပြချက်သည် အခြား repo `cmasoftwarecom-cell/Nexus` အတွက် ဖြစ်သည်; ဤ repo ၏ history/PR နှင့် မကိုက်ညီပါ — အထက်ပါ notice ကို ကြည့်ပါ။ Verified via gh: run `49642488140` → repo `cmasoftwarecom-cell/Nexus`, workflow `verify`, conclusion `success`, headSha `aacdcce…`။)*
- CI run: [run 49642488140](https://github.com/cmasoftwarecom-cell/Nexus/actions/runs/49642488140) — `verify` — **success**, 2026-12-15 20:41–20:44 UTC
- Migration version: **012** (`ops_foundation`) applied on a fresh database; `identity.schema_version = 12`
- Environment: _none — no staging host exists yet (row 6 open)_

Status: **PARTIAL — 4 of 7 automated rows closed.**

> **Canonical မှတ်ချက်:** `PARTIAL` နှင့် row များရှိ `PASS`/`OPEN` တို့သည် guide-local evidence status များသာ — canonical state (`RULES.md` §4) မဟုတ်ပါ။ အထက်ပါ provenance note အရ ဤ "4 of 7" သည် ဤ repo (`NexusAppBuilder/nexus-production`, HEAD `9ff8e45`) အတွက် မဟုတ်ပါ — ဤ repo တွင် row 1/2/4/5 အတွက် လက်ရှိ artifact မရှိသေးသဖြင့် ဂိတ်အထောက်အထား အားလုံး **unverified / `[H]`** သာ ဖြစ်သည်။ `GOV-09`/`GOV-10` အရ artifact မရှိဘဲ PASS မမှတ်ရ၊ `OPEN` ကို resolved မဟုတ်ပါ။

Rows 1, 2, 4 and 5 pass on the SHA above and each row carries the command output and
the run link. Rows 3, 6 and 7 need infrastructure this build host does not have
(Docker host, staging URL, repository admin). **Phase 0 is not Done, and G0 is not
closed.** Phase 1 work that depends on a running dev stack stays blocked until rows 3
and 6 close.

Rows marked PASS quote output copied from the run above; nothing here is inferred from
reading code.

## Automated evidence

| # | G0 exit criterion (`project-building/10-qa-release-gates/13-QA-RELEASE-GATES.md` §9.1 — မူရင်း "Part 13 §9.1") | Command | Result | Artifact |
|---|---|---|---|---|
| 1 | CI runs lint / vet / staticcheck / govulncheck / tests | `verify.yml` jobs `backend`, `docs`, `security` | **PASS** — `gofmt` clean, `go vet` clean, `staticcheck@v0.8.2` clean, `govulncheck` "No vulnerabilities found.", `go test -race ./...` `ok internal/migrate 1.011s`, `ok tests/integration 1.073s`, `go generate` produced no diff | [run 49642488140](https://github.com/cmasoftwarecom-cell/Nexus/actions/runs/49642488140) — jobs `backend` success (20 steps), `docs` success, `security` success |
| 2 | Fresh DB migrates from zero | `go run ./cmd/migrate up` against an empty `nexus_ci` | **PASS** — `applied 12` / `applied 1 migration(s), skipped 0 already-recorded` / `current version: 12`; integration test re-runs the runner and applies 0 | run 49642488140, `backend` step "Migrate fresh DB" + "Unit + integration (race)" |
| 3 | Dev compose boots and both stores are healthy | `make up && make status` | **OPEN** — needs a Docker host; this build host has no Docker daemon. `docker-compose.dev.yml` (PostGIS 16-3.4 on `127.0.0.1:5434`, Redis 7 on `127.0.0.1:6380`, healthchecks) is committed but has never been booted | none — owner or a machine with Docker Desktop must run it and paste `make status` |
| 4 | Backup + restore drill reproduces the source DB | `scripts/backup-restore-drill.sh --dsn <source>` | **PASS** — dump 14,485 bytes; restore into `nexus_ci_drill`; `PASS townships: 8`, `PASS remote_config rows: 7`, `PASS feature_flags rows: 3`, `PASS tables in app/ops/identity: 12`, `PASS schema version: 12`; `DRILL PASSED — restore reproduces the source.` | run 49642488140, `backend` step "Backup and restore drill" |
| 5 | Secrets scan is clean | `gitleaks detect --no-banner` (CI, full history + tree) and `gitleaks detect --log-opts=--all` (local, redacted) | **PASS** — CI: security job step "Secret scan (history + tree)" success. Local: `23 commits scanned`, `scanned ~1106554 bytes (1.11 MB)`, `no leaks found` | run 49642488140, `security` job; local run 2026-12-16 with gitleaks 8.30.1 |
| 6 | Staging exists and answers a health check | `curl -fsS $STAGING/healthz` | **OPEN** — no staging host exists, so there is no URL to probe. The endpoint itself exists and is unit-tested (`/healthz`, `/readyz` in `backend/cmd/bff`), but "the code exists" is not this row | none — owner must provision staging (host + DNS + Postgres + Redis) then paste the response |
| 7 | Branch protection / required checks on `main` | repo settings / API | **OPEN** — `gh api repos/…/branches/main/protection` returns `404 Branch not protected`; `gh api repos/…/rulesets` returns `[]`. Dependency graph is now on (the dependency-review step passed after `PUT …/vulnerability-alerts`), but nothing blocks a direct push to `main` | none — owner must add a ruleset or branch protection requiring `verify` |

> **Row-level canonical / verification notes (2026-12-16):**
> - **Row 1, 2, 4, 5:** cited outputs များသည် repo `cmasoftwarecom-cell/Nexus` snapshot `aacdcce…` မှ ဖြစ်သည်; ဤ repo ၏ tracked tree တွင် `backend/`, `scripts/backup-restore-drill.sh`, `.github/workflows/verify.yml`, `.gitleaks.toml` မရှိပါ → provenance သာ; ဤ repo အတွက် PASS အဖြစ် မမှတ်ရ (`GOV-09`)။
> - **Row 3:** `OPEN` — Docker host မရှိသေးပါ။ `docker-compose.dev.yml` သည် ဤ repo ၏ tracked tree တွင် မရှိပါ။
> - **Row 5:** "23 commits scanned / ~1.11 MB" သည် ထို snapshot အတွက်သာ; ဤ repo တွင် commits 41 ရှိပြီး (2026-12-16) ဤ repo အတွက် gitleaks scan output ကို ဤဖိုင်တွင် မှတ်ထားခြင်း မရှိပါ → `[H]` unverified။
> - **Row 6:** `OPEN` — staging host မရှိသေးပါ။ `/healthz`, `/readyz` code ရှိခြင်းသည် ဤ row မဟုတ်ပါ (မူရင်းစာတန်းအတိုင်း)။
> - **Row 7:** `OPEN`/unverified — ဤ repo ၌ `gh api …/branches/main/protection` နှင့် `…/rulesets` သည် HTTP 403 (plan limitation: "Upgrade to GitHub Pro or make this repository public") ပြန်သည် — အထက်ပါ `404 Branch not protected`/`[]` မဟုတ်ပါ; protection အခြေအနေကို ဤနေရာမှ မစစ်ဆေးနိုင်ပါ။ Dependency graph အခြေအနေကိုလည်း ဤဖိုင်က မသက်သေပြပါ။
> - **ဂိတ်အခြေအနေ:** ဤဖိုင်တစ်ခုတည်းဖြင့် `G0` ကို မပိတ်နိုင်ပါ; ဂိတ်အမည် `G0`/`G7` သည် guide-local ဖြစ်ပြီး `RD-037` ratified gate အမည်များနှင့် ရောမရ။

## Manual evidence

Recorded by the build agent as a pre-check, not as sign-off. The engineer who owns the
phase repeats each line on their own machine and signs below.

> **Canonical မှတ်ချက်:** "Agent pre-check" သည် sign-off မဟုတ်ပါ — agent ကိုယ်တိုင် အတည်ပြုခြင်း/`PROPOSED` → `APPROVED` မြှင့်ခြင်း မလုပ်နိုင်ပါ (`GOV-04`)။ အောက်ပါ row များရှိ `go.work`, `.env.example`, `.gitleaks.toml`, `backend/` စသည်တို့သည် ဤ repo ၏ လက်ရှိ tracked tree တွင် မရှိပါ — ထို row များ၏ PASS များသည် ထို snapshot အတွက် `[H]` unverified / provenance သာ ဖြစ်သည်။

| Check | Tester | Date | Notes |
|---|---|---|---|
| `go.work` + module layout matches Part 02 §1 | Agent pre-check | 2026-12-16 | **PARTIAL** — `backend/cmd/{bff,migrate}` and `internal/migrate` exist; the rest of the §1 tree (`social`, `dating`, `worker`, `seed`, `platform`, `graph/`, `tools/`) arrives in later phases. `go.work` lists `./backend` only, while §1 shows `./backend ./tools` — see exception E-02 |
| `.env.example` covers every var the BFF reads | Agent pre-check | 2026-12-16 | **PASS** — `cmd/bff` reads `NEXUS_HTTP_ADDR`, `NEXUS_DB_DSN`, `NEXUS_REDIS_ADDR`; all three are present in `.env.example` (Redis has a code default of `127.0.0.1:6380`) |
| No secret material in git history (`gitleaks detect --log-opts=--all`) | Agent pre-check | 2026-12-16 | **PASS** — 23 commits, 1.11 MB, no leaks, with the two documented placeholder allowlist entries in `.gitleaks.toml` |
| Rollback path documented for the first deploy | Agent pre-check | 2026-12-16 | **PASS (documented, not rehearsed)** — Part 10 RB-02 (blue/green pointer flip, expand-only migration caution) and Part 09 §"Rollback". Rehearsal belongs to G7 |

## Exceptions / known issues

- **E-01 — dependency review scope.** The dependency-review step is gated on
  `needs.detect.outputs.go == 'true'` and now passes; it starts returning real results
  once manifests beyond `backend/go.mod` exist. Re-check its findings at G7, not now.
- **E-02 — `tools/` workspace module absent.** Part 02 §1 shows `go.work` as
  `./backend ./tools`; only `./backend` exists. Either create the `tools/` module in
  Phase 1 or amend §1. Owner decision, not silently "fixed" here.
- **E-03 — dev compose and staging unproven.** Rows 3 and 6 are the only things standing
  between this file and a closed G0. Both are environment tasks, not code tasks.

> *(E-01…E-03 သည် guide-local exception ID များသာ — canonical ID များနှင့် မရောရ။ E-02 ၏ "Owner decision, not silently fixed" သည် `GOV-05`/`GOV-07` နှင့် ကိုက်ညီသည်; E-02 နှင့် E-03 ၏ အခြေအနေများသည် ဤ repo ၏ လက်ရှိ snapshot တွင် `[H]` unverified သာ — `tools/` module နှင့် dev compose များ tracked tree ၌ မရှိပါ။)*

## Reproduce

```bash
# rows 1, 2, 4, 5 — everything the build host could not run itself is in CI
gh run view 49642488140 --json jobs -q '.jobs[] | "\(.name) \(.conclusion)"'

# row 3 — on a machine with Docker Desktop
make up && make status

# row 5 — local history scan
gitleaks detect --source . --log-opts=--all --no-banner --redact

# row 6 — after staging exists
curl -fsS "$STAGING/healthz" && curl -fsS "$STAGING/readyz"

# row 7 — after protection is added
gh api repos/cmasoftwarecom-cell/Nexus/branches/main/protection
```

> **Canonical မှတ်ချက်:** အထက်ပါ command များရှိ repo path `cmasoftwarecom-cell/Nexus` နှင့် run `49642488140` သည် ဤ repo ၏ origin (`NexusAppBuilder/nexus-production`) မဟုတ်ပါ — ထို snapshot အတွက်သာ။ ဤ repo အတွက် row 1/2/4/5 ကို လက်ရှိ `main` SHA ပေါ်တွင် ပြန်လည် run ရမည်; row 5 local scan ("23 commits") သည် ဤ repo ၏ လက်ရှိ commits 41 နှင့် မကိုက်ညီပါ။ Row 7 တွင် ဤ repo ၏ protection/rulesets API သည် HTTP 403 (plan limitation) ပြန်သဖြင့် ဤနေရာမှ မစစ်ဆေးနိုင်ပါ။

## Sign-off

- Engineering: ____________ date ______  (rows 3 and 6 owner-run output pasted above)
- Product: ________________ date ______
- Owner: __________________ date ______  (row 7 rule set added)

> **Canonical မှတ်ချက်:** လက်မှတ်နှင့် date များကို Engineering/Product/Owner ကိုယ်တိုင် ဖြည့်ရမည် — agent ကိုယ်တိုင် မဖြည့်ရ၊ မခန့်မှန်းရ (`GOV-04`, `GOV-09`)။ မပြည့်စုံသော sign-off သည် invalid ဖြစ်သည်; ဤဖိုင်၏ sign-off blank များကို မူရင်းအတိုင်း ထားထားသည်။ Sign-off ပြီးမချင်း ဂိတ်ကို ပိတ်သည်ဟု မဆိုရ။
