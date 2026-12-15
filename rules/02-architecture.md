# 02 — Architecture

**Rule ID:** `ARC` · **Version:** 0.2 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15 · **Accountable roles:** product owner + engineering lead

---

## 1. Purpose

Preserve and evolve the NEXUS product and platform architecture: carry the HTML prototype's design and behavior into a native application without losing what already works, and keep the system maintainable and extensible as it grows.

## 2. Scope

Client architecture (Android + iOS), service boundaries, API surface, data ownership, integration and data flow, modularity, scalability. Covers both the migration from the prototype and every later structural change.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | Structure is chosen partly for latency: fewer hops, fewer round trips, predictable data paths |
| Android + iOS | One cross-platform client architecture, with platform-specific edges (auth, attestation, store billing) isolated |
| Global Grade | Layering, boundaries and ownership that survive scale and audits |
| Staged Production | Architecture supports feature flags and partial rollout from the first release |
| Feature preservation | Every approved screen, flow and rule in the prototype is an architectural requirement, not a suggestion |

## 4. Core Principles

1. **Audit before rebuild.** The existing architecture is inspected and documented before any structural change is proposed.
2. **Preserve observable behavior.** The prototype defines behavior; the native app reproduces it, with platform-native interactions.
3. **One owner per datum.** Each entity has exactly one service that may write it.
4. **Thin client, authoritative server.** Client state is a projection; server state is truth.
5. **Bounded modules.** A module may be replaced without touching unrelated modules.
6. **Contracts before code.** API and data contracts are written before implementation.
7. **Scale by evidence.** No partition, shard, cache tier or service split without a measured trigger.

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `ARC-01` | The prototype (`nexus-social-shell-v16.html`) **MUST** be treated as the behavioral reference for layout, navigation, flows, labels and interaction rules. |
| `ARC-02` | Migration **MUST** be incremental: screen by screen, flow by flow, with a runnable app at every step. A big-bang rewrite is prohibited. |
| `ARC-03` | Client architecture **MUST** be cross-platform (single codebase, single design system) with platform-specific code isolated behind explicit interfaces: sign-in, attestation, secure storage, billing, push, deep links. |
| `ARC-04` | Responsibilities **MUST** be separated: client (presentation + local cache) / API (contract, auth, aggregation) / domain services (business rules) / database (integrity). No layer may take over another's responsibility. |
| `ARC-05` | Every entity **MUST** have exactly one writing service; cross-module writes **MUST NOT** occur except through that service's API. |
| `ARC-06` | Modules **MUST** be independently testable; a module that cannot be tested alone is a design defect. |
| `ARC-07` | Every API and data contract **MUST** be written and reviewed before implementation, and **MUST** change additively (expand → migrate → contract). |
| `ARC-08` | Architectural decisions **MUST** be recorded as ADRs: context, options, decision, consequences, and the owner decision ID if one exists. |
| `ARC-09` | Existing architecture **MUST NOT** be rebuilt without a written audit: inventory, current behavior, defects, cost of change. |
| `ARC-10` | Owner-approved architecture **MUST** take precedence over an engineer's preference; a disagreement is a decision request, not a unilateral refactor. |
| `ARC-11` | Scalability changes **MUST** cite the measured trigger that justifies them. |
| `ARC-12` | Offline behavior **MUST** be part of the architecture, not an afterthought: local store, queue, reconciliation and conflict rules are designed with the feature. |

## 6. Implementation Guidance

- Produce a **screen inventory** from the prototype and map each screen to its flow, state and data needs. Unmapped screens are unbuilt work.
- Draw the **data-flow map** per feature: client action → API call → service → table → cache → response. Any path with two writers is a defect.
- Keep a **module map** with owner service, tables, events, and public operations.
- Place integration points explicitly: identity providers, push, media storage, billing, analytics, moderation, email. Each has one adapter.
- For cross-platform edges, define an interface in the shared layer and implement it per platform; do not branch on platform inside shared UI.
- Record ADRs in the repository, one file per decision, linked from the module map.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| Prototype inventory | screen/flow list with status |
| Layer and module map | diagram + table of owners |
| API/data contracts | schema files, reviewed |
| ADRs | one file per decision, linked |
| Data-flow map | per feature |
| Preservation check | side-by-side behavior notes (prototype ↔ native) |
| Regression proof after refactor | test evidence per rule 05 |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `ARC-P1` | Rebuilding an unscoped system because it "looks legacy" |
| `ARC-P2` | Introducing a second writer for an existing entity |
| `ARC-P3` | Adding a service, cache tier or queue without a measured trigger |
| `ARC-P4` | Changing a contract in a breaking way without a versioned transition |
| `ARC-P5` | Silently dropping a prototype screen, flow, or rule |
| `ARC-P6` | Choosing a stack or framework that a pending owner decision has not settled |

## 9. Source References

`nexus-social-shell-v16.html` (prototype behavior), `nexus-v15-production-blueprint.md` (product blueprint), Building Documents v1.0 (navigation, tabs, flows), Identity v1.2 + Detailed Technical Summary (identity architecture), Location / Nearby (module isolation), Abuse & Offline-First (offline architecture), `NEXUS-BASELINE-v2.0` Rev A §10 (`C-01` stack conflict — closed by `[O]-01`; `rules/OWNER-DECISIONS.md`).

## 10. Approval & Change Control

An architecture change requires: an ADR, the owning rule reference, a preservation check, and owner approval when it alters approved product behavior. Stack-level changes additionally require the owner to close the relevant decision record before any code is written.

Change log: `0.2` — §9 source reference updated: `C-01` closed by `[O]-01` (`rules/OWNER-DECISIONS.md`, 2026-12-15).
