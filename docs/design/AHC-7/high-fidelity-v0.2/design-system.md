---
artifact_id: AHC-7-design-system-v0.2
issue: AHC-7
artifact_type: ui-ux-design-system
owner_role: ui-ux-designer
status: pending-ben-wu-review
version: v0.2
created_at: 2026-08-09
updated_at: 2026-08-09
design_version: v0.2
locales: [en, zh-Hant]
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
---

# AHC-7 High-Fidelity Design System v0.2

## Status

**PENDING BEN WU REVIEW.** Values below are proposed handoff tokens, not approved implementation requirements.

## Visual character

Calm, premium, native, human, privacy-forward, and non-clinical. The interface should feel supportive without overstating the precision or authority of synthetic health information.

## Proposed tokens

| Token | Light-mode proposal | Use |
|---|---|---|
| `surface.canvas` | warm off-white `#FBFAF7` | Main background |
| `surface.card` | near-white `#FFFFFF` | Primary cards |
| `text.primary` | deep navy `#071D3D` | Titles and key values |
| `text.secondary` | slate `#4B5565` | Explanatory copy |
| `signal.wellness` | teal `#12978C` | Recovery and privacy signals |
| `action.primary` | system-like blue `#1478F2` | Selected tab and primary action |
| `signal.caution` | amber `#D88400` | Synthetic disclosure and limited confidence |
| `accent.meal` | coral `#F26C4F` | Meal illustration and category accent |
| `separator` | cool gray at 16–22% opacity | Grouped rows |
| `shadow.card` | navy at 7–10% opacity, low blur | Subtle hierarchy only |

Final implementation colors must be semantic and contrast-tested in Light and Dark appearance.

## Type hierarchy

- Large navigation title: SF Pro Display / system rounded where appropriate, Bold, visually 34–38 pt.
- Hero value: system, Bold, visually 44–56 pt.
- Card title: system, Semibold/Bold, visually 20–24 pt.
- Body: system, Regular, visually 16–18 pt.
- Supporting label: system, Regular/Medium, visually 13–15 pt and never used for essential meaning at insufficient contrast.
- All text must use Dynamic Type in implementation; screenshots show nominal sizes only.

## Geometry and spacing

- 8-point base grid.
- Horizontal screen margin: 20–24 pt.
- Card internal padding: 20–24 pt.
- Card radius: 20–24 pt; disclosure banners 14–16 pt; primary button 16–18 pt.
- Minimum interactive target: 44 × 44 pt.
- Prefer one full-width hero card followed by grouped supporting cards.
- Use safe-area-aware scrolling; no fixed content may obstruct the tab bar or home indicator.

## Components

### Synthetic disclosure banner

Amber information icon + explicit text. It remains above any synthetic health or meal content and cannot be dismissed in this scaffold.

### Signal card

Icon, textual label, primary value/state, and supporting explanation. Color is supplementary. The recovery score uses a single-track gauge visually distinct from Apple Activity Rings.

### Privacy boundary card

Teal icon and plain-language title/body. Decorative flow art must not imply a real network connection or implemented storage capability.

### Grouped information list

Soft card surface, 1 px separators, 44 pt minimum row target. Chevron appears only on an actual navigation row.

### Safety footer

Shield icon plus two exact lines: “Fitness and lifestyle information only.” and “This is not medical advice.” It remains visible near the bottom of every shell destination.

### Tab bar

Five stable destinations in this order: Today, Health, Meals, Guidance, Settings. Selected state uses icon + blue label; unselected states remain legible and expose their names to VoiceOver.

## Screen-specific visual intent

- **Onboarding:** welcoming brand moment, then a single grouped trust card and one primary action; no tab bar.
- **Today:** recovery is the dominant glanceable signal; guidance is secondary; disclosure precedes both.
- **Health:** privacy and data provenance are the content, not fake health charts.
- **Meals:** original editorial meal illustration creates warmth while copy makes the non-capture boundary explicit.
- **Guidance:** supportive outdoor-walk illustration, clear duration/intensity, transparent reasoning, and conservative stop guidance.
- **Settings:** privacy summary first; grouped app-boundary rows; Review onboarding is the only navigable row.

## Localization and accessibility handoff

- English review renders are the first visual pass. Traditional Chinese high-fidelity renders remain required before final visual approval.
- Layout must expand vertically for `zh-Hant` and Accessibility sizes rather than reduce type below readable sizes.
- Icons require accessibility labels; decorative artwork is hidden from VoiceOver.
- Reading order follows visual order. Multi-element metric cards should expose concise combined labels and values.
- Meaning cannot depend on teal/blue/amber alone.
- Dark-mode renders and measured contrast validation remain required before Engineering handoff.
