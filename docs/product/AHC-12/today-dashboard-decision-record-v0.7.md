---
artifact_id: AHC-12-TODAY-DASHBOARD-DECISION-RECORD-v0.7
issue: AHC-12
artifact_type: decision-record
owner_role: product-manager
status: proposed-awaiting-product-owner-approval
version: v0.7
created_at: 2026-08-17
updated_at: 2026-08-17
approver: null
approved_at: null
---

# AHC-12 Decision Record v0.7

| ID | Decision | Rationale | Status |
|---|---|---|---|
| D07-01 | Energy and Soreness use native compact menu rows. | Directly implements Ben’s UAT feedback and makes each single-select value recognizable as a control. | Proposed. |
| D07-02 | Stress uses the same menu-row pattern. | Same optional ordinal data type and commit behavior; consistency improves scanning and assistive-technology predictability without reducing safety. | Proposed. |
| D07-03 | Plan actions form a vertical full-width group with one prominent and two equally styled secondary actions. | Shared geometry creates symmetry; prominence still communicates completion as primary. Long localized labels can reflow safely. | Proposed. |
| D07-04 | Rename `Adjust` to `Update today’s context` / `更新今日情境`. | Names the user task rather than an ambiguous system operation. | Proposed. |
| D07-05 | Explain context effect before choices: may keep/reduce, never raise intensity. | Makes benefit and safety consequence understandable before disclosure. | Proposed. |
| D07-06 | Context is one fixed choice with `No additional context`; no Other/free text. | Minimizes symptom-adjacent data, prevents diagnostic drift, and offers an explicit clear action. | Proposed. |
| D07-07 | Fail closed on missing localization; raw keys never render. | Internal identifiers are unusable and undermine safety comprehension. | Required quality boundary. |
| D07-08 | Rename all Today priority vocabulary to Goals vocabulary. | Aligns the summary with the established Goals destination and user mental model. | Proposed. |
| D07-09 | Preserve all other v0.6 Product decisions. | Keeps the repair minimal and traceable to direct UAT feedback. | Inherited. |

## Approval boundary

The Product Manager does not approve these decisions. Ben Wu’s explicit approval must name the complete `today-dashboard-wireframe-v0.7`. Approval would authorize revised UI/UX work only, not high-fidelity approval, Engineering, UAT, QA, push, merge, or release.

