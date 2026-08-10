---
artifact_id: AHC-7-feature-index-1.0
issue: AHC-7
artifact_type: feature-index
owner_role: product-manager
status: in-review
version: 1.0
created_at: 2026-08-09
updated_at: 2026-08-09
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-7 — Synthetic-only Holistic Health and Personal Goals

- Linear: [AHC-7](https://linear.app/benwu-workspace/issue/AHC-7/coding-engineer-scaffold-swiftui-architecture-synthetic-fixtures-and)
- Pull request: [Draft PR #1](https://github.com/benwu860222/ai-health-coach-ios/pull/1)
- Current owner: Coding Engineer
- Current stage: Ready for Development
- Product: Personal Goals v0.1, explicitly approved by Ben Wu on 2026-08-09
- Wireframe: v0.2, explicitly approved by Ben Wu on 2026-08-09
- High-fidelity design: v0.4, explicitly approved for Engineering handoff by Ben Wu on 2026-08-09
- Current human-testable build: none
- Production: unauthorized

## Gate summary

| Gate | State | Reason |
|---|---|---|
| Product specified | Passed | Personal Goals proposal v0.1, acceptance criteria, and UAT guide v2.0 archived |
| Wireframe approved | Passed | [Ben approved Personal Goals wireframe v0.2](../../design/AHC-7/personal-goals-wireframe-v0.2/approvals/personal-goals-wireframe-v0.2-ben-wu-2026-08-09.md) |
| Visual approved | Passed | [Ben approved final high-fidelity v0.4](../../design/AHC-7/high-fidelity-v0.4/approvals/final-high-fidelity-approval-ben-wu-2026-08-09.md) |
| Ready for development | Passed | Product, wireframe, final UI, accessibility handoff, and UAT guide are complete |
| Ready for local testing | Blocked | Coding Engineer has not implemented and locally validated the approved v0.4 design |
| Ready for QA | Blocked | Documentation changes create a new candidate requiring CI and QA |
| QA passed | Historical only | Earlier PASS predates the new documentation/design head |
| Ready for UAT | Blocked | No signed build and locked guide/build/commit tuple |
| UAT approved | Blocked | Ben or a designated human has not executed UAT |
| Release approved | Blocked | Release package does not exist |

## Artifact index

- Canonical manifest: [artifact-manifest.yaml](artifact-manifest.yaml)
- Global requirements: [PRD](../../PRD.md) and [Health Safety & Privacy](../../HEALTH_SAFETY_PRIVACY.md)
- Approved Product proposal: [Personal Goals v0.1](../../product/AHC-7/personal-goals-proposal-v0.1.md)
- Approved Wireframe: [Personal Goals v0.2](../../design/AHC-7/personal-goals-wireframe-v0.2/README.md)
- Approved UI handoff: [High-Fidelity v0.4](../../design/AHC-7/high-fidelity-v0.4/handoff-status.md)
- Local Xcode UAT guide draft: [Personal Goals v2.0](../../user-testing/AHC-7/personal-goals-local-xcode-uat-v2.0.md)
- Engineering plan: [implementation plan v2.0](../../engineering/AHC-7/implementation-plan.md)
- Current Engineering evidence: [implementation evidence v2.0](../../engineering/AHC-7/implementation-evidence-v2.0.md)
- Linux-safe test evidence: [local worktree 2026-08-09-01](../../engineering/AHC-7/test-evidence/local-worktree-2026-08-09-01.md)
- Rollback plan: [rollback plan v1.0](../../engineering/AHC-7/rollback-plan.md)
- Historical Engineering evidence: [candidate 71faa98e](../../engineering/AHC-7/implementation-evidence.md)
- QA history: [QA result](../../qa/AHC-7/results/71faa98e5a1189c2f9560612b2d07ed856ea4e8e-run-1.md)

## Next action

Coding Engineer implements the approved v0.4 design locally, uses native SwiftUI and reviewed localization rather than PNG text, measures implementation accessibility/contrast, and prepares an exact candidate plus local evidence for Ben's Xcode UAT. GitHub integration, QA, and release remain blocked until local UAT passes.
