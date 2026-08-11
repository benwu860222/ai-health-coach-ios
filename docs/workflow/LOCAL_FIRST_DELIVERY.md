---
artifact_id: AHC-workflow-local-first-v1.0
artifact_type: delivery-workflow
owner_role: primary-orchestrator
status: draft
version: v1.0
created_at: 2026-08-10
updated_at: 2026-08-10
candidate_commit: null
design_version: null
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/DELIVERY.md
  - docs/DOCUMENTATION_STANDARD.md
  - docs/HEALTH_SAFETY_PRIVACY.md
  - docs/handoffs/CURRENT.md
---

# Local-First Software Delivery

This document defines the durable delivery workflow for AI Health Coach iOS. The parent Desktop Codex Project task is the Primary Software Delivery Orchestrator and the only agent that reports consolidated status or requests decisions from Ben Wu. `docs/handoffs/CURRENT.md` is the sole current-status entry point; owner-specific folders retain historical evidence.

## Roles and authority

| Role | Owns | Cannot approve |
|---|---|---|
| Primary Orchestrator | Gate verification, role routing, consolidated status, `CURRENT.md`, human decision requests | Product, Design, UAT, QA, or Release on behalf of its owner |
| Product Manager | Scope, outcomes, acceptance criteria, information architecture, flows, low-fidelity wireframes, UAT guide draft | Its own Product/wireframe, visual design, UAT, QA, or Release |
| UI/UX Designer | Native-platform research, design system, every scoped high-fidelity screen/state, accessibility/localization handoff | Its own visual design or Engineering readiness |
| Coding Engineer | Approved local implementation, automated tests, exact-candidate evidence, rollback, candidate-locked UAT guide | Human UAT, independent QA, merge, or Release |
| QA Engineer | Independent exact-pushed-commit verification after UAT and GitHub integration | Human UAT or Production Release |
| Ben Wu | Product Owner, default human UAT tester, Product/wireframe/visual/UAT/Release decisions | Not a subagent; may explicitly designate another named human tester with bounded authority |

Human approval must preserve Ben's exact words, artifact/version or exact candidate, scope, exceptions, and date. Silence, encouragement, partial review, an earlier-version approval, a label, or an agent conclusion is not approval.

## Sequential state machine

```text
PRODUCT_DISCOVERY
  -> ACTION_REQUIRED_PRODUCT_DECISION
  -> WIREFRAME_REVIEW
  -> ACTION_REQUIRED_WIREFRAME_APPROVAL
  -> UI_UX_DESIGN
  -> ACTION_REQUIRED_VISUAL_APPROVAL
  -> READY_FOR_ENGINEERING
  -> ENGINEERING_IN_PROGRESS
  -> ENGINEERING_VALIDATION
  -> ENGINEERING_REPAIR
  -> ACTION_REQUIRED_READY_FOR_LOCAL_UAT
  -> LOCAL_UAT_IN_PROGRESS
  -> ENGINEERING_REPAIR
  -> UAT_APPROVED
  -> GITHUB_INTEGRATION
  -> QA_IN_PROGRESS
  -> ENGINEERING_REPAIR
  -> QA_PASSED
  -> RELEASE_READINESS
  -> ACTION_REQUIRED_RELEASE_APPROVAL
  -> TESTFLIGHT
  -> APP_STORE_SUBMISSION
  -> PHASED_PRODUCTION_ROLLOUT
  -> POST_RELEASE_MONITORING
  -> DONE
```

The state machine is sequential. Product approval, wireframe approval, visual approval, Engineering implementation, human UAT, QA, and Release do not run in parallel. The Orchestrator may delegate independent read-heavy audits in parallel when they cannot conflict, such as accessibility, localization, privacy, or codebase exploration.

## Evidence gates

| Gate | Minimum durable evidence |
|---|---|
| `gate:product-specified` | Versioned discovery, specification, scope/non-goals, risks, acceptance criteria, flows, and UAT guide draft |
| `gate:wireframe-approved` | Complete named low-fidelity package plus Ben Wu's exact approval record |
| `gate:visual-design-ready-for-review` | Complete named high-fidelity package with every scoped screen/state and handoff evidence; approval is not implied |
| `gate:visual-approved` | Ben Wu's exact approval for the complete named high-fidelity version |
| `gate:ready-for-dev` | All prior Product/Design evidence, linked UAT guide, and no blocking decision |
| `gate:ready-for-local-testing` | Approved code complete; full Debug/Release, unit/UI, scope/secret/localization/design/documentation checks PASS; immutable local candidate; exact environment/evidence; candidate-locked guide |
| `gate:uat-approved` | Ben or his named designated tester manually executed the locked guide and recorded PASS against the exact candidate/build |
| `gate:ready-for-qa` | UAT-approved candidate pushed, exact PR/integration commit linked, required CI green |
| `gate:qa-passed` | Independent QA plan, traceability, and PASS for the exact pushed integration commit |
| `gate:release-approved` | Exact-candidate QA/UAT, privacy and health-safety, signed provenance, TestFlight smoke, App Store metadata/privacy, monitoring, rollback, kill switch, and Ben's explicit approval |

Missing evidence is a failed gate. A Linear label, previous chat, historical candidate, or partial test run never substitutes for the linked artifact and provider/local result.

## Invalidation and repair routing

- A material Product change invalidates dependent Product and Design approvals.
- A user-visible behavior or visual change invalidates `gate:visual-approved` and `gate:ready-for-dev` until a new version is approved.
- Any candidate-code change invalidates `gate:ready-for-local-testing` and UAT for the new candidate.
- Any pushed integration-commit change invalidates QA PASS for the new commit.
- Build or automated-test failure routes automatically from Engineering Validation to Coding Engineer repair. The engineer records the first real failure, makes the smallest defensible repair, reruns the full required checks, and returns evidence to the Orchestrator.
- Human UAT failure returns to Engineering repair, exact-candidate validation, and a new UAT execution.
- QA failure returns through the Orchestrator to Engineering. Two Engineering-to-QA repair loops are allowed in one unattended run; the third failure requires Ben's decision.
- A required user-visible deviation returns to UI/UX Design and renewed Ben approval instead of being silently implemented.

## Environment boundaries

### Local repository, Xcode, and Simulator

- Product/Design documentation and approvals
- Local Git branches or Codex worktrees
- Engineering implementation and automated Xcode tests
- Simulator/device rendering
- Ben's manual exact-candidate Local UAT

### GitHub integration

Begins only after exact-candidate Local UAT approval. It may push the approved candidate, open or update a PR, run required CI on the exact commit, and start independent QA. Before UAT approval, GitHub push is `NOT_AUTHORIZED`.

### Production

Requires every Release gate for the same exact commit, including QA and UAT, safety/privacy, signed provenance, TestFlight smoke, store metadata, monitoring, alerts, rollback, recommendation kill switch, and explicit Release approval. Merge and Production deployment remain `NOT_AUTHORIZED` until their exact gates pass. Submission, acceptance, release, phased rollout, and healthy Production are distinct states.

## Current-status update contract

Every phase transition updates `docs/handoffs/CURRENT.md` with timestamp/timezone, feature, phase/status, action owner, active role, approved artifact versions, branch/full candidate SHA, working-tree state, Debug/Release and unit/UI results, xcresult/build paths, UAT guide/status, GitHub/CI/QA/Release status, blockers, next action, and explicit push/merge/Production authorization.

The Primary Orchestrator reports one banner:

- `IN PROGRESS — NO ACTION REQUIRED`
- `BLOCKED — DECISION REQUIRED`
- `ACTION REQUIRED — PRODUCT REVIEW`
- `ACTION REQUIRED — WIREFRAME REVIEW`
- `ACTION REQUIRED — VISUAL DESIGN REVIEW`
- `ACTION REQUIRED — READY FOR LOCAL UAT`
- `ACTION REQUIRED — RELEASE APPROVAL`
- `COMPLETED — NO ACTION REQUIRED`

When Engineering is ready for Local UAT, the report includes the exact branch and candidate commit, scheme/configuration, simulator/device and OS, Debug/Release result, unit/UI totals, evidence path, locked guide path, known limitations, and exact instructions for Ben to begin testing.

Agents never ask Ben to relay messages between roles. The Orchestrator asks Ben only for a real human approval, UAT execution, ambiguous Product decision, missing authority, permission escalation, Release approval, or a blocker that cannot be resolved safely.
