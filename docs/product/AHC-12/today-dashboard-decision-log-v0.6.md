---
artifact_id: AHC-12-TODAY-DASHBOARD-DECISIONS-v0.6
issue: AHC-12
artifact_type: decision-log
owner_role: product-manager
status: approved-product-baseline
version: v0.6
created_at: 2026-08-13
updated_at: 2026-08-14
approver: Ben Wu
approved_at: 2026-08-14
---

# AHC-12 Today Dashboard — Decision Log v0.6

| ID | Decision | Rationale | Status / owner |
|---|---|---|---|
| D-01 | Lead with a qualitative baseline-relative status; no prominent opaque number. | Comprehension/action should precede false precision. AHC-11 owns calculation. | Approved through exact wireframe v0.6 approval. |
| D-02 | Show exactly one prioritized plan. | Reduces cognitive load and competing advice. | Approved through exact wireframe v0.6 approval. |
| D-03 | Collect optional Energy/Soreness/Stress context with fixed values. | Adds user-known context while avoiding open symptom capture. | Approved through exact wireframe v0.6 approval. |
| D-04 | User context can only maintain or reduce intensity. | Prevents self-report from unlocking unsafe escalation. | Product safety requirement. |
| D-05 | Compact observations are Sleep, Activity & load, and Overnight signals. | Maps to approved PRD domains while keeping the root scannable. | Approved through exact wireframe v0.6 approval. |
| D-06 | Explanation is progressive disclosure through `Why this plan`. | Keeps the root action-first while meeting AHC-11/AHC-12 transparency. | Approved through exact wireframe v0.6 approval. |
| D-07 | Show at most three user-ordered priorities. | Preserves focus; avoids algorithmic goal ranking from health data. | Approved through exact wireframe v0.6 approval. |
| D-08 | Nutrition input is optional, qualitative behavior only, never changes recovery, and remains collapsed/low-emphasis on Today. | Keeps nutrition within lifestyle boundaries and avoids precision/moralization. | Approved through exact wireframe v0.6 approval. |
| D-09 | Morning 04:00–11:59, daytime 12:00–17:59, and evening 18:00–03:59 change emphasis, not baseline logic. | Supports daily utility without presenting different physiological truth by clock time. | Approved through exact wireframe v0.6 approval. |
| D-10 | Preserve AHC-7 synthetic-only/fail-closed boundary. | Real HealthKit and Production data are not authorized. | Locked inherited constraint. |
| D-11 | Preserve five-tab shell and Settings behavior. | Avoids invalidating unrelated approved navigation scope. | Locked inherited constraint. |
| D-12 | AHC-12 may not define or approve AHC-11’s weights/thresholds. | Separates dashboard presentation from recovery-model validity. | Locked dependency boundary. |
| D-13 | Include `Mark done`; plan completion does not trigger harder replacement. | Avoids compulsive escalation and respects a single-day plan. | Approved through exact wireframe v0.6 approval. |
| D-14 | Context categories include travel, planned rest, `Feeling unwell`, pain/injury, and unusual fatigue. | Enables conservative correction without diagnosis; no symptom assessment or free text is added. | Approved through exact wireframe v0.6 approval. |

## Explicit approval boundary

Ben Wu approved the complete named `today-dashboard-wireframe-v0.6` package on 2026-08-14. The exact words, artifact checksums, interpretation, and approval boundary are archived in [`../../design/AHC-12/today-dashboard-wireframe-v0.6/approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md`](../../design/AHC-12/today-dashboard-wireframe-v0.6/approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md). This is Product/wireframe approval only; it does not approve a visual direction or Engineering.
