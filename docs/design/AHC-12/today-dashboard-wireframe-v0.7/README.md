---
artifact_id: AHC-12-TODAY-DASHBOARD-WIREFRAME-v0.7
issue: AHC-12
artifact_type: low-fidelity-wireframe-package
owner_role: product-manager
status: complete-awaiting-product-owner-approval
version: v0.7
created_at: 2026-08-17
updated_at: 2026-08-17
approver: null
approved_at: null
supersedes: docs/design/AHC-12/today-dashboard-wireframe-v0.6/README.md
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.7.md
  - docs/user-testing/AHC-12/results/local-uat-v0.6-0b59d4a-ben-wu-2026-08-17.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.7.md
---

# Today Dashboard Low-Fidelity Wireframe v0.7

> **COMPLETE PACKAGE / AWAITING BEN WU APPROVAL / NOT UI/UX OR ENGINEERING AUTHORIZATION.** This Product-owned low-fidelity package addresses the exact v0.6 Local UAT changes request. It does not self-approve Product or wireframe direction.

## Review artifact

- Source: `today-dashboard-wireframe-v0.7.svg`
- Render: `today-dashboard-wireframe-v0.7.png`
- SVG SHA-256: `c378a65b860fbabfc866bfb44d3eb2a767a0a9ed758b73d9bdce064522b6ce1f`
- PNG SHA-256: `8a7bdaedbdffde83b2de777b3596ee775c72dfe4088d8f19fe7bf337260d7940`
- Render dimensions: 1800×2400 px.
- Six required frames: Today action/Goals; check-in closed; menu open; context purpose/choices; Traditional Chinese Today; Traditional Chinese check-in/context wording.
- Low fidelity only: structure, labels, hierarchy, states, annotations, and accessibility intent—not final color, typography, tokens, materials, or visual styling.

## Annotation key

1. Energy, Soreness, and Stress use the same compact native menu-row pattern.
2. A menu shows `Not set` plus exactly three localized choices and the selected state; choices are not displayed as sequential prose.
3. Save commits all three values atomically; Skip/dismiss changes nothing.
4. Plan actions share identical full-width geometry and spacing. Mark done is prominent; the two secondary actions share one bordered treatment.
5. `Update today’s context` / `更新今日情境` replaces every visible/accessibility use of `Adjust`.
6. Purpose is disclosed before context choices: selection may keep/reduce, never raise, intensity; no free text or symptom details.
7. Context uses one fixed localized choice and supports explicit clearing with `No additional context`.
8. `Your Goals` / `你的目標` and related Goals terminology preserve navigation to the existing Goals tab.
9. No raw localization key/internal identifier may render. Missing localization suppresses the optional action and applies no change.
10. At AX5, menu rows and action rows grow vertically; labels do not truncate and targets remain at least 44×44 pt.

## Interaction contract

- Activating a check-in row opens a native menu; menu dismissal keeps the staged value unchanged.
- Selecting a menu item stages it and returns focus to the source row. Save commits the three staged selections together.
- `Mark done` becomes `Undo completion` without changing the action-group geometry or creating a harder plan.
- `Update today’s context` opens the purpose-first sheet. Apply commits one fixed choice; Cancel/dismiss commits nothing and restores focus.
- Context may preserve or lower the plan only. No option raises duration, intensity, load, urgency, or confidence.
- `Why this plan` retains the v0.6 explanation sheet and focus return.
- Review Goals routes to the existing Goals tab; Today does not create, infer, reorder, or health-rank Goals.

## Required subsequent high-fidelity coverage

After explicit wireframe approval, UI/UX must create a complete new named high-fidelity version. At minimum, it must separately render both launch locales and Light/Dark for:

1. Today default with revised action group and Your Goals.
2. Today completed/Undo state.
3. Check-in unset, menu closed with values, each menu open, staged, saved, edited, skipped/dismissed.
4. Context purpose, each fixed choice, applied conservative result, cleared context, and Cancel/dismiss.
5. No Goals, one-to-three Goals, and `+N more Goals`.
6. Missing-localization fail-closed reference with no key visible.
7. Limited/stale/conflicting/anomalous/offline/unavailable states where revised manual/context actions remain appropriate.
8. AX5 English and Traditional Chinese references for Today, all three menus, action group, context, and Goals variants.

All prior v0.6 visual approval is historical for candidate `0b59d4a`; it does not authorize these revisions.

## Exact approval request

Ben Wu: please review the complete named low-fidelity package **`today-dashboard-wireframe-v0.7`**, including all six frames, annotations, interaction contract, English/Traditional Chinese wording, and required later state coverage. Please reply with explicit approval of **`today-dashboard-wireframe-v0.7`** or specify revisions. Approval would authorize UI/UX to create a new complete high-fidelity version only; it would not approve high-fidelity design, Engineering, UAT, QA, push, merge, or release.
