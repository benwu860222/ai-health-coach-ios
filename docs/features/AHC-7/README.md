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

# AHC-7 — Synthetic-only SwiftUI Scaffold

- Linear: [AHC-7](https://linear.app/benwu-workspace/issue/AHC-7/coding-engineer-scaffold-swiftui-architecture-synthetic-fixtures-and)
- Pull request: [Draft PR #1](https://github.com/benwu860222/ai-health-coach-ios/pull/1)
- Current owner: Product Manager
- Current stage: Product specification archive completion
- Design: v0.1, explicitly approved by Ben Wu on 2026-08-09
- Current human-testable build: none
- Production: unauthorized

## Gate summary

| Gate | State | Reason |
|---|---|---|
| Product specified | Pending migration review | Existing specification must be archived into the new product set |
| Visual approved | Passed | [Ben approved design v0.1](../../design/AHC-7/approvals/design-v0.1-ben-wu-2026-08-09.md) |
| Ready for development | Blocked | Product specification set and manifest evidence remain incomplete |
| Ready for QA | Blocked | Documentation changes create a new candidate requiring CI and QA |
| QA passed | Historical only | Earlier PASS predates the new documentation/design head |
| Ready for UAT | Blocked | No signed build and locked guide/build/commit tuple |
| UAT approved | Blocked | Ben or a designated human has not executed UAT |
| Release approved | Blocked | Release package does not exist |

## Artifact index

- Canonical manifest: [artifact-manifest.yaml](artifact-manifest.yaml)
- Global requirements: [PRD](../../PRD.md) and [Health Safety & Privacy](../../HEALTH_SAFETY_PRIVACY.md)
- Design package: [design v0.1](../../design/AHC-7/design-v0.1.md)
- Human UAT guide draft: [guide v0.1](../../user-testing/AHC-7-swiftui-scaffold.md)
- Engineering evidence: [implementation evidence](../../engineering/AHC-7/implementation-evidence.md)
- QA history: [QA result](../../qa/AHC-7/results/71faa98e5a1189c2f9560612b2d07ed856ea4e8e-run-1.md)

## Next action

Product Manager completes and archives the AHC-7 product specification set, acceptance criteria, decision log, flow, and locked UAT guide. Engineering may start only after `gate:product-specified` and `gate:ready-for-dev` have immutable evidence.
