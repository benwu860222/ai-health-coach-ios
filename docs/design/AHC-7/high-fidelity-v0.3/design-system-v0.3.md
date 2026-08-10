---
artifact_id: AHC-7-HIGH-FIDELITY-DESIGN-SYSTEM-v0.3
issue: AHC-7
artifact_type: ui-ux-design-system
owner_role: ui-ux-designer
status: PENDING BEN WU HIGH-FIDELITY v0.3 REVIEW
version: v0.3
created_at: 2026-08-09
updated_at: 2026-08-09
approver: null
approved_at: null
data_classification: synthetic-example-only
contains_personal_data: false
related_artifacts:
  - docs/product/AHC-7/personal-goals-proposal-v0.1.md
  - docs/product/AHC-7/personal-goals-acceptance-criteria-v0.1.md
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/README.md
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/01-primary-navigation-v0.2.svg
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/01-primary-navigation-v0.2.png
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/02-goal-setup-flow-v0.2.svg
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/02-goal-setup-flow-v0.2.png
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/03-goal-management-flow-v0.2.svg
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/03-goal-management-flow-v0.2.png
  - docs/design/AHC-7/high-fidelity-v0.2/design-system.md
  - docs/design/AHC-7/high-fidelity-v0.2/today-light-v0.2.png
---

# AHC-7 High-Fidelity Design System v0.3

> **PENDING BEN WU HIGH-FIDELITY v0.3 REVIEW.** This package is a visual review draft. It does not inherit wireframe or v0.2 visual approval and is not an Engineering handoff.

## Design character

Premium, calm, native, supportive, and privacy-forward. The interface emphasizes user intent and sustainable routines rather than scores, streaks, prescriptions, or clinical authority.

## Information architecture

Five primary tabs, in stable order:

1. Today
2. Activity
3. Nutrition
4. Sleep
5. Goals

Guidance appears within Today. Settings is a labeled toolbar action from Today and is not a sixth tab.

## Proposed visual tokens

| Token | Light-mode proposal | Role |
|---|---|---|
| `surface.canvas` | warm off-white `#FBFAF7` | Main canvas |
| `surface.card` | `#FFFFFF` | Primary cards and grouped rows |
| `text.primary` | deep navy `#071D3D` | Titles, values, and key actions |
| `text.secondary` | slate `#4B5565` | Supporting copy |
| `signal.wellness` | teal `#128B81` | Selected goals, privacy, neutral positive state |
| `action.primary` | system-like blue `#1478F2` | Primary action and selected navigation |
| `signal.example` | amber `#D88400` | Synthetic/example disclosure and limited data |
| `domain.nutrition` | coral `#F26C4F` used sparingly | Nutrition illustration accent |
| `signal.destructive` | system-like red `#D92D20` | Remove only; never missing-data status |
| `separator` | navy/gray at 14–20% opacity | Grouped rows |

Final implementation colors must use semantic system behavior and measured Light/Dark contrast.

## Typography and layout

- System/SF Pro intent; no custom rasterized type in implementation.
- Large navigation titles: visually 34–38 pt, Bold.
- Hero state/value: visually 36–52 pt, Bold.
- Card title: visually 20–24 pt, Semibold/Bold.
- Body: visually 16–18 pt, Regular.
- Supporting labels: visually 13–15 pt, never the only carrier of essential meaning.
- 8-point spacing grid, 20–24 pt screen margins, 20–24 pt card padding, 20–24 pt card radius.
- Minimum interactive target 44 × 44 pt.
- Every long screen scrolls and remains safe-area aware.

## Component rules

### Example-data disclosure

Amber icon plus explicit text such as “Synthetic example data.” It precedes any fictional measurement. Example content cannot resemble a personal record without an adjacent label.

### Goal status

Status is always textual: `Active • Qualitative`, `Needs data`, or `Paused`. Color and icon are supplementary. Missing data is neutral and never a failed goal.

### Domain cards

Activity, Nutrition, and Sleep use a shared card grammar with distinct SF Symbol intent. Domain color accents must remain subtle so navigation is learned from label and icon, not hue alone.

### Setup choice cards

Large radio/check cards show selected state through outline, fill, icon, and control state. Intent precedes measurement. “Track without a number” is visually first-class and selected in the review path.

### Contextual Apple Health explanation

The explanation names one purpose and data type, states when the system permission will appear, and keeps Manual and Skip choices available. It must not imitate the system authorization sheet or Apple Health icon.

### Goal management

Edit preserves prior history. Pause uses supportive language and is reversible. Red appears only for Remove. Removal separates local goal data from Apple Health data in plain language.

### Safety footer

Use the exact paired statement near the end of health-related screens:

- `Fitness and lifestyle information only.`
- `This is not medical advice.`

## Accessibility handoff

- Native SwiftUI controls and SF Symbols should replace raster reference details.
- Selected state, status, sufficiency, and destructive meaning use text plus shape/icon, never color alone.
- Decorative illustrations are hidden from VoiceOver; cards expose concise combined labels, values, and hints.
- Reading order follows top-to-bottom visual order.
- Layout expands vertically for Traditional Chinese and Accessibility Dynamic Type; never shrink essential copy to fit.
- Reduce Motion must preserve all navigation and state meaning.

## Explicit exclusions

No camera, meal-photo capture, AI analysis, open-ended chat, account, cloud sync, billing, premium, subscription, notification, calorie target, weight-loss target, fasting flow, diagnosis, treatment, punitive streak, or automatic prescription appears in v0.3.
