---
artifact_id: AHC-12-TODAY-DASHBOARD-WIREFRAME-v0.6
issue: AHC-12
dependency: AHC-11
artifact_type: low-fidelity-wireframe-package
owner_role: product-manager
status: approved
version: v0.6
created_at: 2026-08-13
updated_at: 2026-08-14
approver: Ben Wu
approved_at: 2026-08-14
supersedes: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-v0.6.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.6.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.6/approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md
---

# Today Dashboard Low-Fidelity Wireframe v0.6

> **APPROVED BY BEN WU ON 2026-08-14.** This approval authorizes UI/UX concept and high-fidelity design work. It is not visual-design approval and does not authorize Engineering.

## Review artifact

- Source: `today-dashboard-wireframe-v0.6.svg`
- Render: `today-dashboard-wireframe-v0.6.png`
- SVG SHA-256: `2e8705d6f75dd5a4438ec0ced65f4c22b01a70e044b31545f1af998c99f85d69`
- PNG SHA-256: `e52be4fd986861a6c3ee887ea7ac41281d31c09780430f7d215483136ea3f3b5`
- Render dimensions: 1800×2500 px.
- Four primary frames: Morning, Daytime, Evening, Why this plan.
- Four supporting frames: Quick check-in, Low confidence, Conflicting signals, Health data unavailable.

The large board is deliberately low fidelity: grayscale structure, numbered annotations, placeholder-quality copy, no final tokens, branding, colors, typography, materials, or bespoke graphics. UI/UX Design owns all high-fidelity decisions after approval.

## Annotation key

1. Daypart greeting and visible freshness establish temporal context.
2. Qualitative baseline-relative status leads; no prominent opaque score.
3. Energy/Soreness/Stress are optional, fast, editable, and neutral.
4. Exactly one prioritized plan contains bounds, rationale, and adjust/complete controls.
5. Observations are separate from recommendations and compactly summarize Sleep, Activity/load, Overnight signals.
6. Up to three user-ordered priorities route to Goals.
7. Nutrition behavior is optional, collapsed/low emphasis, and non-quantified.
8. Why this plan exposes confidence, freshness, contributors, missing/excluded data, and the observation/recommendation boundary.
9. Daytime preserves the plan, surfaces progress/recent load, and never silently escalates.
10. Evening prioritizes completion and wind-down; no new vigorous plan solely from readiness.
11. Check-in values can only maintain or lower plan intensity; Skip and Edit are first-class.
12. Conservative edge states retain manual context and safe action while suppressing numerical/escalatory output.

## Interaction notes

- The existing five-tab shell and trailing Settings control are inherited and unchanged.
- Tapping any check-in control opens the Quick check-in sheet. Save applies all three values and dismisses; Skip leaves them unset.
- `Why this plan` opens a sheet (not a new tab) and returns focus to its trigger.
- `Adjust` opens fixed context choices. It contains no symptom free text or clinical triage.
- Observation rows may deep-link to their existing domain tabs; no new Today sub-navigation hierarchy is required.
- Plan completion is reversible only within the local day; it does not trigger a harder replacement.
- Nutrition behavior check-in is optional and never modifies status or training plan.

## Required later high-fidelity coverage

If this wireframe is approved, UI/UX must render every distinct state in English and Traditional Chinese, Light and Dark, plus AX5 references:

1. Morning/default sufficient.
2. Daytime/in progress.
3. Evening/completed and evening/not completed.
4. Quick check-in unset, selected, saved/edited.
5. Why this plan sufficient and partial/missing.
6. Context adjustment and conservative override.
7. Baseline building.
8. Insufficient/missing.
9. Stale.
10. Contradictory.
11. Anomalous.
12. User/device conflict.
13. Offline with cached summary.
14. Loading with prior safe state.
15. Error/AI disabled/kill switch.
16. Health data unavailable/neutral access review.
17. No priorities and more than three priorities.
18. Production/ambiguous fail-closed.
19. DST/time-zone change.

## Approval status

Approved by Ben Wu on 2026-08-14. The exact approval and its boundary are archived in [`approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md`](approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md). UI/UX Designer is authorized to research and create two visual directions; Engineering remains blocked until one complete named high-fidelity package receives separate explicit approval.
