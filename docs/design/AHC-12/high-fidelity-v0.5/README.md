# AHC-12 Today dashboard — high-fidelity v0.5

**Review status:** complete package ready for Ben Wu visual review; not approved; not Engineering-ready.

**Direction:** Direction C — Teal Momentum, with approved v0.9 Concept A qualitative personal-baseline strips.

**Canvas:** 430 × 932 pt intent, exported at 2× as 860 × 1864 PNG.
**Inventory:** 336 individual renders: 70 states × four appearance/locale combinations (280), plus 28 AX5 families × two locales (56). Three review contact sheets are supplemental.

## Durable gates and scope

- Ben Wu explicitly approved `today-dashboard-wireframe-v0.9` on 2026-08-24 in `../today-dashboard-wireframe-v0.9/approvals/today-dashboard-wireframe-v0.9-ben-wu-2026-08-24.md`.
- Product authority is the approved AHC-12 v0.9 Product/acceptance-criteria/decision/UAT set and wireframe README/SVG.
- This package implements Concept A only. Sleep and Activity & load receive categorical baseline strips; Overnight Mixed remains text plus split symbol.
- Unaffected v0.4 Teal Momentum components, safety behavior, navigation, and copy remain visually stable.
- No app code, Product artifact, candidate, or delivery gate is changed by this package.

## Review first

1. `review/01-primary-concept-a-light-en-contact-sheet-v0.5.png`
2. `review/02-edge-navigation-dark-zh-Hant-contact-sheet-v0.5.png`
3. `review/03-ax5-reflow-family-contact-sheet-v0.5.png`
4. Individual examples: `renders/light-en/43-observation-strip-usual-light-en-v0.5.png`, `renders/dark-zh-Hant/49-observation-strip-unavailable-dark-zh-Hant-v0.5.png`, and `renders/accessibility/zh-Hant/ax5-52-observation-long-locale-reflow-light-zh-Hant-v0.5.png`.

## Package map

- `design-tokens.md` — inherited and Concept A token intent
- `component-interaction-motion.md` — component anatomy, states, navigation and motion
- `accessibility-localization.md` — VoiceOver, AX5, contrast and localization
- `screen-inventory.md` — complete state/mode inventory
- `uat-traceability.md` — v0.9 and Concept A traceability
- `engineering-handoff.md`, `construction-notes.md`, `limitations.md`
- `research-sources.md`, `asset-register.md`
- `screen-checksums.sha256`, `package-checksums.sha256`, `validation-report.md`

Rendered raster text is review evidence only. Production copy must use approved localized strings in native SwiftUI; SF Symbols shown here are implementation intent.
