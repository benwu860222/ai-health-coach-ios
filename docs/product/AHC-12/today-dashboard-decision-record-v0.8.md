---
artifact_id: AHC-12-TODAY-DASHBOARD-DECISION-RECORD-v0.8
issue: AHC-12
artifact_type: decision-record
owner_role: product-manager
status: proposed-awaiting-product-owner-approval
version: v0.8
created_at: 2026-08-20
updated_at: 2026-08-20
approver: null
approved_at: null
---

# AHC-12 Decision Record v0.8

| ID | Decision | Rationale | Status |
|---|---|---|---|
| D08-01 | Use compact `Done`, `Adapt plan`, `Why` (`完成`, `調整計畫`, `原因`) labels. | Short verb/outcome labels fit a three-control group; accessible labels retain fuller purpose. | Proposed. |
| D08-02 | Keep one horizontal equal-width row at standard sizes and measured-fit vertical reflow at large accessibility sizes. | Implements the requested compact hierarchy without truncation or undersized targets. | Proposed. |
| D08-03 | Completion is filled primary; Adapt is restrained tinted/bordered; Why is neutral/bordered; every role also has icon/text/shape. | Clarifies priority while preventing color-only or health-status meaning. | Proposed. |
| D08-04 | `Adapt plan` opens purpose-first fixed context disclosure that may keep/reduce and never increase intensity. | “Adapt” names the safe user outcome more clearly than “Update today’s context”; the destination carries the full consequence. | Proposed. |
| D08-05 | Convert Observations to individual destination-explicit navigation rows. | Users can predict the route before tapping; list/chevron semantics fit navigation. | Proposed. |
| D08-06 | Preserve existing Sleep→Sleep, Activity/load→Activity, Overnight→Activity mappings. | This revision clarifies current information architecture and does not invent a new tab or domain model. | Proposed. |
| D08-07 | Convert Goals to independent rows; show category but no progress model. | Establishes distinct identity and tap targets without fabricating unsupported progress. | Proposed. |
| D08-08 | Show 0, 1–3, and >3 Goal states; route unsupported detail/stale identity to Goals root. | Covers deterministic edges while staying truthful to existing navigation capabilities. | Proposed. |
| D08-09 | Preserve all other v0.6/v0.7 scope and safety decisions. | Keeps the repair minimal and traceable to direct UAT feedback. | Inherited. |

## Gate decision

The Product Manager does not approve this record. Ben Wu’s explicit approval must name complete `today-dashboard-wireframe-v0.8`. Approval authorizes revised UI/UX work only—not high-fidelity approval, Engineering, Local UAT, QA, push, merge, or release.
