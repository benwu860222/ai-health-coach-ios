---
artifact_id: AHC-7-navigation-settings-product-delta-v0.2
issue: AHC-7
artifact_type: product-delta
owner_role: product-manager
status: final-product-direction-recorded
version: v0.2
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: null
design_version: navigation-settings-wireframe-v0.3
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: Ben Wu
approved_at: 2026-08-11
supersedes: null
related_artifacts:
  - docs/user-testing/AHC-7/results/first-round-feedback-7cbd091-ben-wu-2026-08-11.md
  - docs/product/AHC-7/decisions/navigation-tab-order-decision-ben-wu-2026-08-11.md
  - docs/design/AHC-7/navigation-settings-wireframe-v0.3/README.md
  - docs/product/AHC-7/personal-goals-proposal-v0.1.md
---

# AHC-7 Navigation and Settings Product Delta v0.2

## Problem and desired outcome

First-round Local UAT found that the approved navigation no longer matches the desired global access and hierarchy model. Settings is reachable only from Today, Goals is not centered, and Sleep is not anchored at the right edge.

The revised shell must be easier to scan and provide predictable Settings access from every primary destination without adding a sixth tab or changing health, nutrition, sleep, or goal capability.

## Product Owner direction

Ben Wu selected the complete order on 2026-08-11. His exact words were:

> “順序我還是喜歡 Today, Activities/goals/nutrituoins/sleep”

For AHC-7 this is recorded as **Today / Activity / Goals / Nutrition / Sleep**. `Activities` maps to the existing singular destination label `Activity`; `nutrituoins` is interpreted as `Nutrition`. This interpretation is limited to the tab order and does not infer wireframe approval. See the immutable decision record linked above.

## Final scope

- Today is tab position 1.
- Activity is tab position 2.
- Goals is the ordinary centered navigation destination at position 3; it is not a floating create action.
- Nutrition is tab position 4.
- Sleep is tab position 5.
- Every primary tab root exposes the same native Settings control in the top-right toolbar.
- Closing Settings returns to the originating tab without changing its selection or losing its root/navigation state.
- Settings remains outside the tab bar; Guidance remains within Today.
- Existing English and Traditional Chinese localization, system Light/Dark adaptation, accessibility, synthetic-data, privacy, and fitness/lifestyle boundaries remain required.

## Existing language and appearance baseline

- English and Traditional Chinese resources are implemented with 133 matching keys per locale.
- Normal locale selection follows iOS App Language; the app has no in-app language selector.
- SwiftUI semantic colors follow the iOS Light/Dark system appearance; the app has no in-app appearance selector.
- The approved Settings concept included a Language & Accessibility system-settings entry, but the candidate does not implement that row.
- Full Traditional Chinese flows, Dark Mode visual fidelity, and rendered contrast remain human verification work and require stronger automated coverage in the revised candidate.

## Non-goals

- No sixth Settings tab.
- No new HealthKit type, permission, data flow, recommendation, notification, analytics, subscription, meal-image, or Production behavior.
- No new diagnosis, treatment, disease prediction, calorie prescription, weight-loss target, clinical sleep interpretation, or unsafe exercise escalation.
- No goal-taxonomy or goal-management redesign beyond navigation entry and return behavior.
- No in-app language or appearance selector is added by this delta unless Ben separately requests it.

## Information architecture and flow

`Today / Activity / Goals / Nutrition / Sleep`

From any primary root, the user activates the top-right Settings control, reviews scaffold-safe Settings content, and returns to the same originating tab. The selected tab, navigation state, and root content remain coherent. Guidance stays within Today; goal creation and management remain within their approved surfaces.

## Acceptance-criteria delta

- `NAV-D01`: The tab bar contains exactly five destinations in this order: Today, Activity, Goals, Nutrition, Sleep.
- `NAV-D02`: Goals is the centered third destination; it remains an ordinary navigation tab rather than an add/create action.
- `NAV-D03`: Every primary root exposes a Settings control in the top-right toolbar.
- `NAV-D04`: Settings is not a sixth tab and no tab performs a destructive or goal-editing action.
- `NAV-D05`: Closing Settings returns to the originating selected tab without corrupting its root/navigation state.
- `NAV-D06`: Settings controls have meaningful English/Traditional Chinese accessibility labels, logical VoiceOver order, and platform-appropriate targets.
- `NAV-D07`: Guidance remains within Today and existing domain/goal functionality is unchanged.
- `NAV-D08`: Navigation and Settings access work in English/Traditional Chinese, Light/Dark, VoiceOver, largest Dynamic Type, and Reduce Motion.
- `NAV-D09`: No new sensitive integration, permission, collection, health claim, or medical behavior is introduced.

## Gate impact

The previous Product, wireframe, visual, Engineering-readiness, exact-candidate, and Local-UAT-readiness gates do not cover this revised experience. Candidate `7cbd091…` becomes historical for the requested delta. A complete new wireframe, high-fidelity version, Engineering candidate, automated validation, and human UAT are required.

The Product-order decision is resolved. The next gate is Ben Wu's explicit review of the complete named **AHC-7 Navigation and Settings Low-Fidelity Wireframe v0.3**. This delta does not grant wireframe or visual approval.

## UAT revision requirements

The next versioned guide must replace v2.0's old order and Today-only Settings path. It must require the tester to verify the exact five-tab order, open Settings from each of the five tab roots, return to the originating tab without state loss, and repeat the navigation checks in English/Traditional Chinese, Light/Dark, VoiceOver, largest Dynamic Type, and Reduce Motion. The full guide must be locked to a new exact candidate before human execution.
