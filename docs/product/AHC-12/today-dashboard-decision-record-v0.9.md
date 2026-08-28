---
artifact_id: AHC-12-TODAY-DASHBOARD-DECISION-RECORD-v0.9
issue: AHC-12
artifact_type: decision-record
owner_role: product-manager
status: proposed-awaiting-product-owner-approval
version: v0.9
created_at: 2026-08-23
updated_at: 2026-08-23
approver: null
approved_at: null
---

# AHC-12 Decision Record v0.9

| ID | Decision | Rationale | Status |
|---|---|---|---|
| D09-01 | Formalize Ben-selected Concept A only. | Direct Product Owner selection; avoids unrelated density/history scope. | Selected direction; wireframe pending. |
| D09-02 | Add strips only to Sleep and Activity & load. | Both already expose a single categorical relation that can map truthfully. | Proposed. |
| D09-03 | Use three equal categories: Below usual / Usual range / Above usual. | Answers relative-position question without numeric distance or population norm. | Proposed. |
| D09-04 | Use explicit text + diamond + selected shape; color is redundant. | Preserves comprehension across color and assistive settings. | Proposed. |
| D09-05 | Keep Overnight Mixed outside the strip. | Mixed components cannot truthfully occupy one category. | Proposed. |
| D09-06 | Remove the marker for missing/stale/excluded/unavailable and name the state/reason/freshness. | Prevents missing-as-zero/usual and permission inference. | Proposed. |
| D09-07 | Preserve all Observation text, destinations, full-row targets, and return behavior. | Visualization is supplemental, not a navigation redesign. | Proposed. |
| D09-08 | Make the strip noninteractive and one accessibility summary per row. | Avoids false selector behavior and excessive focus stops. | Proposed. |
| D09-09 | Directly compare comprehension, density, and time-to-answer against v0.8 text-only rows. | Tests whether the added density earns its place. | Proposed. |
| D09-10 | Exclude B, C, HealthKit/history/retention/AHC-11, scores, weights, Goals/nutrition charts. | Keeps the change truthful to existing synthetic categorical data. | Locked boundary. |
| D09-11 | Preserve all other v0.6–v0.8 Product and safety decisions. | Minimal visible amendment. | Inherited. |

## Gate decision

The Product Manager does not approve this record. Ben Wu’s explicit approval must name complete `today-dashboard-wireframe-v0.9`. Approval would authorize revised UI/UX work only—not high-fidelity approval, Engineering, Local UAT, QA, push, merge, or release.
