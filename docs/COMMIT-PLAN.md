# NEXUS — Commit Plan (Rev 2)

**Authorization:** repository owner, 2026-12-15 — commit sequence, `SHA256SUMS`, Qoder entry point.
**Supersedes:** Rev 1 of this file (which assumed zero commits — that assumption is now false).
**Scope:** rules install + baseline reconciliation commits. **No push, no branch, no tag, no merge** without separate authorization (`REPO-06`).

---

## §1. Actual repository state (as reported by the owner, 2026-12-15)

| Item | State |
|---|---|
| Repository | **`Nexus-Platform-ops`** |
| Commits | **2** — (1) `docs(baseline): establish NEXUS BASELINE v2.0 Rev A (Owner corpus gro…`, (2) `15b52a docs(baseline): revise NEXUS BASELINE v2.0 to Rev B (PARTIAL)` |
| Tracked content | `Baseline/` (corpus) + `NEXUS-BASELINE-v2.0.md` (Rev B, **PARTIAL**) |
| Rules directory | **absent** — `docs/rules/` does not exist yet |
| Push | none performed |

### What this changes in the plan

| Rev 1 assumption | Now |
|---|---|
| Zero commits | **Two commits exist** → this is no longer an "initial commit" procedure |
| Corpus `Baseline/` missing | **It is tracked in the repo** — the earlier loss alarm is resolved; **stop treating it as missing** |
| Three untracked `.md` files | Untracked set must be re-read before acting (`REPO-01`); the archived/scattered copies are not the source of truth |
| Baseline to establish = Rev A | **A Rev B (PARTIAL) already exists** → the next action is a *revision*, not an *establishment* |

**Consequence:** the baseline step is now a reconciliation step. `NEXUS-BASELINE-v2.0.md` **MUST NOT** be overwritten blind. A PARTIAL revision means content was changed without the full change being completed — the safest path is to diff before writing (`REPO-04`).

---

## Step 0 — Capture state and back up (`REPO-01`, `REPO-02`)

```bash
git rev-parse --show-toplevel
git branch --show-current
git log --oneline -5
git status --porcelain=v1
git ls-files | wc -l
```

Back up the whole tracked tree plus anything untracked, so the two existing commits are reproducible from disk:

```bash
stamp=$(date +%Y%m%d-%H%M%S); dest="../nexus-backup-$stamp"; mkdir -p "$dest"
git archive --format=tar HEAD | tar -x -C "$dest"          # exact committed state
cp -r . "$dest/worktree-copy" 2>/dev/null || true          # working tree incl. untracked
(cd "$dest" && find . -type f -exec sha256sum {} + | sort -k2 > BACKUP-SHA256SUMS.txt)
ls -la "$dest"
```
Windows PowerShell: `git archive` is unavailable; use `git bundle create ..\nexus-backup-$stamp.bundle --all` and copy the working tree with `Copy-Item -Recurse`.

**Gate:** the backup exists, and `BACKUP-SHA256SUMS.txt` contains a line for every file in `git ls-files` plus every untracked file. If not, **stop**.

---

## Step 0.5 — Remote (recorded, never assumed)

The plan still contains **no push**. Record what exists rather than what was expected:

```bash
git remote -v
```

| Item | Value |
|---|---|
| Repository reported now | `Nexus-Platform-ops` |
| URL previously named by the owner | `https://github.com/NexusAppBuilder/nexus-production` |
| Status | **unconfirmed which is canonical** — `git remote -v` decides |
| Push in this plan | **none** |

If `git remote -v` prints a URL that is neither of the above, **stop and report** — it means the local clone points somewhere the owner did not name. A push authorization must state remote, branch, and whether it is a first push.

---

## Step 1 — Install the rules (`GOV-08`)

```bash
mkdir -p docs/rules
cp RULES.md SHA256SUMS 00-program-index.md 01-project-governance.md 02-architecture.md \
   03-performance-engineering.md 04-security-privacy.md 05-testing-release.md \
   06-repository-protection.md docs/rules/
cd docs/rules && sha256sum -c SHA256SUMS
```

Every line must print `OK`. A `FAIL` means the file differs from the delivered copy — recopy, never commit a mismatch.

---

## Step 2 — Commit: rules only, separate from the baseline

One commit, one intent. This commit must not touch `Baseline/` or `NEXUS-BASELINE-v2.0.md`.

```bash
git add docs/rules
git status --porcelain                    # only docs/rules/* may appear
git commit -m "docs(rules): add Global Production Engineering Program rules 00-06 [GOV-08] [PROPOSED]" \
           -m "Spine binds six rules into one pipeline: 01 decides, 02+03 build, 04 constrains, 05 proves, 06 protects. Numeric targets and stack omitted on purpose - C-01 and C-04 remain OPEN."
```

Verify:

```bash
git show --stat --oneline HEAD
git ls-tree -r --name-only HEAD docs/rules | wc -l     # expect 9 (8 rules + SHA256SUMS is included in the 8)
```

---

## Step 3 — Baseline reconciliation (blocked until the diff is seen)

**Do not overwrite `NEXUS-BASELINE-v2.0.md`.** Rev B is marked PARTIAL, so first extract what changed:

```bash
git show HEAD:NEXUS-BASELINE-v2.0.md > /tmp/baseline-revB.md
git show HEAD~1:NEXUS-BASELINE-v2.0.md > /tmp/baseline-revA.md 2>/dev/null || echo "not in parent"
diff -u /tmp/baseline-revA.md /tmp/baseline-revB.md | head -200
wc -l /tmp/baseline-revA.md /tmp/baseline-revB.md
```

Then choose exactly one path, and state it in the commit message:

| Path | When | Action |
|---|---|---|
| **A. Rev B is a superset** (its partial edits are correct and complete enough) | diff shows only additive/editorial change | Commit the corrected Rev B as **Rev C**, closing the PARTIAL marker |
| **B. Rev B is a regression** (phone column, HMAC change, invented tests, or `FROZEN` without signature) | diff shows any of the known defects | Commit the owner-corpus Rev A content as **Rev C**, and archive Rev B under `docs/archive/H-baselines/` |
| **C. Unclear** | diff is large or ambiguous | **Stop.** Commit nothing. Report the diff summary and request a decision |

Commit template for A or B:

```bash
git add NEXUS-BASELINE-v2.0.md
git commit -m "docs(baseline): NEXUS BASELINE v2.0 Rev C - closes Rev B PARTIAL [GOV-01] [DRAFT]" \
           -m "Path <A|B>: <one line on what was reconciled>. Still DRAFT - section 15 unsigned; C-01/C-02/C-03 remain OPEN."
```

**Never** commit two baseline files with the same canonical name, and never delete the superseded one — archive it (`REPO-14`).

---

## Step 4 — Verify and report honestly

```bash
git log --oneline --graph -6
git status --porcelain
git ls-files | wc -l
git show --stat HEAD
```

Report the literal output: commit SHAs, files per commit, and any deviation from this plan. A commit that did not happen is never reported as done (`REPO-P8`).

---

## Rollback (local, non-destructive)

```bash
git reset --soft HEAD~1        # undo the last commit, keep the files
git restore --staged docs/rules # unstage only
```

**Prohibited:** `git reset --hard`, `git clean -fd`, force-push, history rewrite (`REPO-P1`, `REPO-P2`). With two existing commits, a hard reset would destroy committed work that exists nowhere else.

---

## Not in this plan (each needs its own authorization)

| Item | Reason |
|---|---|
| `git push` / branch / tag / PR | `REPO-06` |
| Deleting or replacing `Baseline/` | it is now tracked owner work — protected by `REPO-03`/`REPO-14` |
| Closing `C-01` / `C-02` / `C-03` | owner decisions; baseline stays `DRAFT` |
| Corpus `SHA256SUMS` | generate after the corpus is confirmed complete in `Baseline/` |
| Editing an applied migration | `REPO-07` — prohibited |

---

## Commit message convention

```
<type>(<area>): <what> [<RULE-ID>] [<state>]
```
Valid `<state>`: `APPROVED`, `PROPOSED`, `PENDING`, `OPEN`, `[GAP]`, `[H]`, `DRAFT`, `BLOCKED: <decision-id>`.
