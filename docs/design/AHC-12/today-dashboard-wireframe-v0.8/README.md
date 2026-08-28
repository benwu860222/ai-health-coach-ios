---
artifact_id: AHC-12-TODAY-DASHBOARD-WIREFRAME-v0.8
issue: AHC-12
artifact_type: low-fidelity-wireframe-package
owner_role: product-manager
status: complete-awaiting-product-owner-approval
version: v0.8
created_at: 2026-08-20
updated_at: 2026-08-20
approver: null
approved_at: null
supersedes: docs/design/AHC-12/today-dashboard-wireframe-v0.7/README.md
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.8.md
  - docs/user-testing/AHC-12/results/local-uat-v0.7-8e9e03f-ben-wu-2026-08-20.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.8.md
---

# Today Dashboard Low-Fidelity Wireframe v0.8

> **COMPLETE PACKAGE / AWAITING BEN WU APPROVAL / NOT UI/UX OR ENGINEERING AUTHORIZATION.** This Product-owned package resolves the exact v0.7 Local UAT changes request. It does not self-approve Product or wireframe direction.

## Review artifacts and validation

- Source: `today-dashboard-wireframe-v0.8.svg`
- Render: `today-dashboard-wireframe-v0.8.png`
- SVG SHA-256: `bb741e8f9135cc482e47474961e6349bf9f265da45368594c33919fa853cb706`
- PNG SHA-256: `73a6b7ab81d180be2dd87e417afadc036b3b5a333cc39553e38562d107b39397`
- Source and render dimensions: 2400×2400 px.
- Validation: SVG passed `xmllint --noout`; PNG dimensions passed `sips`; complete render visually inspected at original resolution on 2026-08-20; all six frames, lower boundaries, labels, and annotations are visible with no clipping/overlap.
- Low fidelity only: the restrained tint illustrates semantic role, not final color, typography, spacing token, material, or visual design.

## Complete six-frame set

1. **Today default:** one compact plan-action row; destination-explicit Observations; three distinct Goal rows.
2. **Action states + accessibility:** completed/Undo state, AX5 measured-fit vertical reflow, and non-color hierarchy legend.
3. **Adapt today’s plan:** purpose-first conservative disclosure, fixed choices, Apply/Cancel.
4. **Observation navigation:** three exact mappings, tab-root behavior, coherent return, and failure contract.
5. **Your Goals state matrix:** 0, 1–3, >3, overflow, stale/unsupported route, and no fabricated progress.
6. **Traditional Chinese parity:** compact actions, destinations, and distinct Goal rows using approved terminology.

## Annotation and interaction contract

- Standard-size action order is `Done`, `Adapt plan`, `Why` (`完成`, `調整計畫`, `原因`); all controls are equal width and ≥44×44 pt.
- VoiceOver order matches visual order. Visible `Why` receives the fuller accessible label “Why this plan.”
- When content does not fit or at Accessibility Dynamic Type sizes, actions reflow vertically in the same order without shrinking, truncating, or horizontally scrolling.
- Done is filled primary; Adapt is restrained tinted/bordered; Why is neutral/bordered. Icons, text, and shape duplicate color. Completed Undo becomes neutral/bordered and never creates harder guidance.
- Adapt’s destination explains before selection that one fixed circumstance may keep/reduce, never increase, plan intensity. No Other, free text, symptom detail, diagnosis, or treatment.
- Observation rows show identity, concise baseline-relative value/freshness, matching tab icon/name, and chevron. Exact routes: Sleep→Sleep; Activity & load→Activity; Overnight signals→Activity.
- Observation taps select the existing named tab root. Selecting Today returns coherently and preserves supported in-session state. Unavailable routing stays on Today with localized neutral copy.
- Each Goal is an independent ≥44 pt row with identity and supported category. Zero shows Choose a Goal; one-to-three preserve user order; overflow shows accurate +N; unsupported/stale detail falls back to Goals root.
- No Goal percentage, ring, streak, completion, pace, health rank, or inferred priority is invented.
- English/Traditional Chinese, Light/Dark, Increased Contrast, Differentiate Without Color, Button Shapes, AX5, VoiceOver, Voice/Keyboard/Switch Control, and raw-key fail-closed behavior are mandatory later design/implementation states.

## Gate impact and required later coverage

This visible revision invalidates prior visual approval for the new behavior. After explicit v0.8 wireframe approval, UI/UX must produce a complete new named high-fidelity package covering at minimum: both locales; Light/Dark and increased contrast; default/completed plan action rows; measured-fit and AX5 reflow; every Adapt state; all three Observation routes plus unavailable return; Goals 0/1/2/3/>3/stale states; VoiceOver/focus annotations; localization failure; and inherited conservative/synthetic/fail-closed states. Ben must separately approve that complete high-fidelity version before Engineering.

Candidate `8e9e03f` remains historical changes-requested evidence and is not UAT-approved. This package authorizes no app/test change, push, QA, merge, or release.

## Exact approval request

Ben Wu: please review the complete named low-fidelity package **`today-dashboard-wireframe-v0.8`**, including all six frames, annotations, compact labels and action hierarchy, `Adapt plan` purpose, exact Observation mappings/return behavior, Goal state model, English/Traditional Chinese parity, and required accessibility reflow. Please reply with either **“I approve the complete `today-dashboard-wireframe-v0.8`”** or the specific revisions required. Approval would authorize UI/UX to create a new complete high-fidelity version only; it would not approve high-fidelity design, Engineering, Local UAT, QA, push, merge, or release.
