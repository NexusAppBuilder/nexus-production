# NEXUS — Commit Plan (Rev 3)

**Authorization:** owner, 2026-12-15.
**Supersedes:** Rev 2 (wrong paths: it assumed `docs/rules/` and a missing archive).
**Scope:** make the working tree rule-conformant, then commit rules and the reconciled baseline. **No push.**

---

## §1. Working tree as reported, 2026-12-15 10:34

```
C:\Users\KoMaw\Documents\nexus-production\
  Baseline\
    [H]\                        (archive folder, 12/14 18:31)
    ABUSE-OFFLINE.md            12,637
    BUILD-GUIDE.md              41,449
    CONSOLIDATED-BUILD.md       54,632
    DECISION-RATIFICATION.md     8,689
    IDENTITY-DESIGN-GUIDE-v1.2.md 28,489
    IDENTITY-TECH-SUMMARY.md    19,429
    LOCATION-NEARBY.md          24,220
    MASTER-ENGINEERING-INSTRUCTIONS.md 20,134
    owner-corpus-8-files.zip    65,130
    SHA256SUMS                     807
  rules\                         (12/15 10:27)
  NEXUS-BASELINE-v2.0-RevA.md   29,114   (12/15 10:15)
  NEXUS-BASELINE-v2.0.md        36,251   (12/14 18:46)  ← committed, Rev B "PARTIAL"
```

Tracked: two commits (`… Rev A (Owner corpus gro…`, `15b52a … Rev B (PARTIAL)`).
Not tracked yet: `rules\`, `NEXUS-BASELINE-v2.0-RevA.md`.

---

## §2. Conformance findings

| # | Finding | Rule | Action |
|---|---|---|---|
| 1 | **Two baseline files at the root with the same canonical intent** (`v2.0.md` Rev B and `v2.0-RevA.md`) | `REPO-04`, `REPO-14` | Resolve to **one** canonical file; archive the other — never delete |
| 2 | `NEXUS-BASELINE-v2.0.md` is marked **PARTIAL** and sits in the committed tree | `GOV-02`, `GOV-09` | Its unfinished sections must carry `PENDING`/`[GAP]`, and the document must not read `FROZEN` |
| 3 | `Baseline/owner-corpus-8-files.zip` duplicates the eight `.md` files beside it | `REPO-14` | **Move** to `Baseline\[H]\recovery\` — it is a recovery artifact, not corpus |
| 4 | `Baseline/SHA256SUMS` (807 B) may cover the zip, not only the eight documents | `REPO-11` | Re-verify; the sums must describe exactly the files that are the source of truth |
| 5 | `rules\COMMIT-PLAN.md` sits among the rule files | `GOV-08` | **Move out** of `rules\` (a plan is not a rule; agents that load the folder would treat it as one) |
| 6 | Plan paths said `docs/rules/`, tree has `rules/` | `REPO-11` | Rules stay at `rules/`; this file is corrected |
| 7 | Provenance: the eight `.md` files carry the timestamp of the delivered recovery copy, not of the originals | `GOV-09` | State provenance in the commit message; diff once against any original the owner still holds |

Nothing in the eight corpus files needs **editing**. They are the authority; rules do not rewrite source documents.

---

## §3. Step A — Move the plan out of `rules\`

```powershell
mkdir ..\docs -Force
Move-Item .\rules\COMMIT-PLAN.md .\docs\COMMIT-PLAN.md
```
`rules\` must then contain exactly nine files: `RULES.md`, `SHA256SUMS`, `00`…`06`.

**Verify:**
```powershell
Get-ChildItem .\rules | Select-Object Name, Length
Get-Content .\rules\SHA256SUMS
Get-Content .\rules\SHA256SUMS | ForEach-Object {
  $h,$f = $_ -split '\s+',2
  $a = (Get-FileHash (".\rules\" + $f.Trim()) -Algorithm SHA256).Hash.ToLower()
  if ($a -eq $h) { "OK   $f" } else { "FAIL $f" }
}
```
All eight lines must print `OK`.

---

## §4. Step B — Fix the corpus folder (`REPO-14`)

```powershell
mkdir ".\Baseline\[H]\recovery" -Force
Move-Item ".\Baseline\owner-corpus-8-files.zip" ".\Baseline\[H]\recovery\owner-corpus-8-files.zip"
```

Regenerate the sums so they describe only the eight documents:

```powershell
cd .\Baseline
Get-ChildItem -File -Filter *.md | Sort-Object Name |
  ForEach-Object { "$((Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower())  $($_.Name)" } |
  Set-Content -Encoding utf8 SHA256SUMS
Get-Content SHA256SUMS
```

Then archive the previous sums next to the zip so history is not lost:
```powershell
Copy-Item .\Baseline\[H]\recovery\owner-corpus-8-files.zip .\Baseline\[H]\ 2>$null
```
(Optional; skip if the duplicate bothers you — the zip in `[H]\recovery\` is enough.)

Commit:
```
chore(corpus): keep eight documents as source; move recovery zip to [H] [REPO-14] [APPROVED]
```

---

## §5. Step C — Resolve the two baselines (blocked on one diff)

```powershell
git show HEAD:NEXUS-BASELINE-v2.0.md > "$env:TEMP\revB.md"
git diff --no-index --stat "$env:TEMP\revB.md" .\NEXUS-BASELINE-v2.0-RevA.md
git diff --no-index "$env:TEMP\revB.md" .\NEXUS-BASELINE-v2.0-RevA.md | Select-Object -First 120
```

| Path | Condition | Result |
|---|---|---|
| **A** | Rev B contains everything in Rev A plus correct additions | Rev B becomes **Rev C**; Rev A file archived |
| **B** | Rev B contains a regression (phone column, changed HMAC scheme, invented tests, `FROZEN` without signature) | Rev A content becomes **Rev C**; Rev B archived |
| **C** | Diff is too large or ambiguous | **Stop.** Commit the rules only; report the diff summary |

The single canonical file must be **`NEXUS-BASELINE-v2.0.md`**. The other goes to `Baseline\[H]\`.

Commit template:
```
docs(baseline): NEXUS BASELINE v2.0 Rev C - closes Rev B PARTIAL [GOV-01] [DRAFT]
```

---

## §6. Step D — Commit the rules (`GOV-08`)

One commit, rules only, no baseline change:

```
docs(rules): add Global Production Engineering Program rules 00-06 [GOV-08] [PROPOSED]
```

**Verify:**
```powershell
git show --stat --oneline HEAD
git ls-tree -r --name-only HEAD rules | Measure-Object -Line
```
Expect nine paths under `rules\`.

---

## §7. Step E — Report state

```powershell
git log --oneline --graph -6
git status --porcelain
git ls-files | Measure-Object -Line
```
Report the literal output. **Never** state a commit or push that did not happen (`REPO-P8`).

---

## §8. Rollback

```powershell
git reset --soft HEAD~1
git restore --staged rules
```
`git reset --hard`, `git clean -fd`, force-push: **prohibited** (`REPO-P1`, `REPO-P2`). Two commits exist that are not backed up anywhere else.

---

## §9. Not authorized by this plan

| Item | Rule |
|---|---|
| `git push`, branch, tag, PR | `REPO-06` |
| Editing any of the eight corpus documents | `GOV-04`, `REPO-04` |
| Deleting `Baseline\[H]\` or the recovery zip | `REPO-03`, `REPO-15` |
| Closing `C-01` / `C-02` / `C-03` | owner decision; baseline stays `DRAFT` |

---

## §10. Commit message convention

```
<type>(<area>): <what> [<RULE-ID>] [<state>]
```
