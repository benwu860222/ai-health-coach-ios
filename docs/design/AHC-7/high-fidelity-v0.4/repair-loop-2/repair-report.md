# Designer Repair Loop 2

Date: 2026-08-09
Status: completed visual repair; package remains **PENDING BEN WU FINAL HIGH-FIDELITY v0.4 REVIEW**
Engineering ready: **false**

## Blocking defects and replacements

| File | Defect | Deterministic repair |
|---|---|---|
| `light-zh-Hant/02-activity-home-light-zh-Hant-v0.4.png` | Filename contained the Nutrition screen | Swapped exact archived bitmaps so title/content now match Activity |
| `light-zh-Hant/03-nutrition-home-light-zh-Hant-v0.4.png` | Filename contained the Activity screen | Swapped exact archived bitmaps so title/content now match Nutrition |
| Light and Dark zh-Hant `07-choose-domains...` | Sleep description contained unapproved English “routine” | Removed only the English suffix; authoritative visible phrase remains「支持一致的作息與睡前放鬆」; overlay spec archived |
| `light-zh-Hant/09-tracking-mode...` | Duplicate left and centered Step 3 labels obscured back-flow semantics | Removed duplicated left label, preserved back chevron and centered「第3步（共5步）」; overlay spec archived |
| `light-zh-Hant/04-sleep-home...` | Fixture time used unlocalized “PM” suffix | Removed suffix; production requirement is system locale formatting |

Prior draft bitmaps are preserved under `replaced-originals/`. Editable overlay specifications are under `overlays/`.

## 21-screen zh-Hant audit

All 15 Light and 6 Dark zh-Hant files were inspected at original resolution and compared with their approved English structure. Verified: screen identity/title; goal-setup steps 1–5; back/forward flow; qualitative/manual tracking semantics; optional and revocable Apple Health access; manual fallback; local-only removal semantics; nonjudgmental safety language; and absence of camera, chat, account/cloud, billing, notification, diagnosis, calorie, weight-loss, and fasting flows.

Approved preserved English is limited to `Apple Health` and `App` where it is an Apple platform/product term in the approved copy. No stray “routine” or “PM” remains in accepted zh-Hant screens.

## Validation

- 21/21 accepted zh-Hant PNGs: correct named screen identity.
- 21/21: portrait, screen-only; no presentation canvas or exterior device frame.
- 21/21: inspected at original resolution after repair.
- Repair contact sheets regenerated after corrections.
- Deliverable SHA-256 manifest regenerated for exactly 42 accepted PNGs and verified.

Generated bitmaps remain visual-review references. Exact production copy, accessibility labels, date/time formatting, and controls must be native SwiftUI/localization resources.
