# 06 — Repository Protection

**Rule ID:** `REPO` · **Version:** 0.1 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15 · **Accountable roles:** repository owner

---

## 1. Purpose

Protect the repository, the source code, the owner's prior work and the project history from accidental or unauthorized change — including the most common destructive action in agent-driven work: rewriting history or deleting files that were never committed anywhere else.

## 2. Scope

Repository as source of truth, preservation of existing work, history protection, file modification authority, destructive command restrictions, branch/commit/push permissions, migration and database mutation limits, deployment and production configuration, secrets and environment files, evidence and traceability, owner approval boundary, and the distinction between review-only and implementation authorization.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | Nothing — and that is the point: no performance work may be bought with lost history |
| Android + iOS | Both platform projects and their signing material are protected assets |
| Global Grade | Traceable change is part of a global-grade engineering record |
| Staged Production | Production configuration is changed only through the approved path |
| Feature preservation | Uncommitted owner work is the highest-risk asset in the repository and is protected first |

## 4. Core Principles

1. **The repository is the source of truth.** A change that exists only on a laptop does not exist.
2. **Uncommitted work is fragile.** It is backed up before anything else happens.
3. **History is append-only.** Rewriting published history is prohibited.
4. **Authorization precedes action.** Review-only means read.
5. **Destructive commands are never routine.**
6. **Evidence of change is part of the change.**

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `REPO-01` | An agent **MUST** establish the repository state before acting: branch, HEAD, working-tree status, and the exact list of untracked files. |
| `REPO-02` | Untracked or uncommitted owner work **MUST** be preserved before any operation that could affect it: copied to a backup location and recorded with a hash. |
| `REPO-03` | `git reset --hard`, `git clean -fd`, `git checkout -- .`, force-push, history rebase of published commits, `rm -rf` on project paths, and deletion of branches with unpublished work are **PROHIBITED** without an explicit written owner instruction naming the command. |
| `REPO-04` | Existing files **MUST NOT** be modified unless the task authorizes modifying that exact file; unauthorized edits are reverted and reported. |
| `REPO-05` | Commits **MUST** be small, scoped, and carry a message naming the rule and the decision (or the `[GAP]`/`PENDING` state) they implement. |
| `REPO-06` | Push, branch creation, tag creation, PR creation and merge **MUST** each be explicitly authorized; authorization for one does not imply the others. |
| `REPO-07` | Migrations **MUST** be additive and forward-only; an applied migration **MUST NOT** be edited; a destructive migration **MUST** have a backup and an owner instruction. |
| `REPO-08` | Production database mutation **MUST NOT** be performed by an agent; it requires the owner's explicit instruction and a confirmed backup. |
| `REPO-09` | `.env` files, keystores, service-account JSON, and any credential **MUST NOT** be committed, printed, attached, or pasted into chat; a discovered secret triggers rotation. |
| `REPO-10` | Production configuration and deployment scripts **MUST** be changed only through the approved pipeline and reviewed before use. |
| `REPO-11` | Every change **MUST** be traceable: commit SHA, author/agent identity, task reference, and the evidence it produced. |
| `REPO-12` | State **MUST** be reported honestly: if nothing was committed, the report **MUST** say so; if a file is missing, the report **MUST** say so rather than assume it exists. |
| `REPO-13` | **Review-only** mode **MUST** be the default: reading, searching and reporting only. Any write requires a stated authorization with date and scope. |
| `REPO-14` | Superseded documents **MUST** be archived (moved, hashed, linked), never deleted, so that citations remain resolvable. |
| `REPO-15` | Archive directories and recovery copies **MUST NOT** be touched except to add. |

## 6. Implementation Guidance

- **Session start:** capture `git status --porcelain`, `git log -1`, `git branch --show-current`, and a hash of every untracked file. Report it before the first write.
- **Backup first:** copy untracked work outside the repository tree, record SHA-256, and only then proceed.
- **Scoped writes:** list the exact files the task will create or modify, then verify the diff touches nothing else (`git status` after the change).
- **Commit discipline:** one intent per commit; message states what changed and why, with rule/decision IDs.
- **Migrations:** new numbered file, never an edit; verify on a fresh database; keep a restore path.
- **Secrets:** scan before every commit; a hit stops the commit.
- **Missing assets:** if a referenced file or directory has disappeared, report the discrepancy and the recovery options — do not silently continue as if the state were as expected.
- **Review-only output:** findings, line references, and recommendations; no files created unless the task explicitly asks for a deliverable.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| State report at session start | branch, HEAD, status, untracked list + hashes |
| Backup record | destination path + SHA-256 per file |
| Scoped diff | changed-file list vs authorized list |
| Commit trail | SHA + message + decision reference |
| Migration check | new file number, fresh-DB run |
| Secret scan | clean output |
| Authorization record | who authorized what, when, with which scope |
| Honest state statement | explicit "committed / not committed" line |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `REPO-P1` | Destroying, resetting or cleaning a repository without a written owner instruction |
| `REPO-P2` | Force-pushing or rewriting published history |
| `REPO-P3` | Deleting untracked owner work, archives, or recovery copies |
| `REPO-P4` | Editing files outside the authorized scope |
| `REPO-P5` | Committing, pushing, tagging or merging without authorization |
| `REPO-P6` | Editing an applied migration or running an unverified migration on production |
| `REPO-P7` | Committing secrets, or reproducing them in reports and chat |
| `REPO-P8` | Reporting a commit, push, or file as done when it was not |

## 9. Source References

R2 numbered guide (repository rules, migration discipline, secret handling); `NEXUS-BASELINE-v2.0` Rev A §13 (repository state: zero commits, three untracked documents, missing corpus directory, untouched archive); owner corpus preservation requirements in Building Documents v1.0 and Identity v1.2.

## 10. Approval & Change Control

This rule may be tightened at any time by the repository owner and may only be loosened in writing. Any authorization granted under it is scoped to the named task and expires with it.
