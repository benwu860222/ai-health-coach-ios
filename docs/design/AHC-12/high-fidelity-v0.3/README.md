# AHC-12 Today dashboard — high-fidelity v0.3

Status: `gate:visual-design-ready-for-review` (not self-approved)  
Direction: **Direction C — Teal Momentum**  
Canvas: 430 × 932 pt, exported at 2× as 860 × 1864 PNG  
Gate basis: Ben Wu’s explicit approval of `today-dashboard-wireframe-v0.7`, archived at `../today-dashboard-wireframe-v0.7/approvals/today-dashboard-wireframe-v0.7-ben-wu-2026-08-18.md`.

This revision retains the approved v0.2 visual system and changes only the v0.7 interaction/terminology surfaces. It contains 49 standard state families in Light/Dark × English/Traditional Chinese (196 renders), 16 representative AX5 families in both locales (32 renders), and 3 contact sheets: 231 PNG artifacts total.

## Review first

1. `review/01-primary-flow-light-en-contact-sheet-v0.3.png` — revised action hierarchy, menus, context, Goals.
2. `review/02-conservative-states-dark-zh-Hant-contact-sheet-v0.3.png` — inherited conservative edge behavior.
3. `review/03-ax5-family-contact-sheet-v0.3.png` — revised controls at AX5.

Raster text is review evidence, not authoritative Production copy. Engineering must use native SwiftUI controls, SF Symbols, and String Catalog values. This package does not authorize Engineering; complete named-version approval by Ben is required.

## Package map

- `screen-inventory.md`: exact state/mode inventory and filenames
- `design-tokens.md`: retained Direction C tokens and measured contrast intent
- `component-interaction-motion.md`: revised component, interaction, focus, and motion rules
- `accessibility-localization.md`: VoiceOver, Dynamic Type, Reduce Motion, and locale rules
- `uat-traceability.md`: before/after mapping to all four v0.7 UAT findings
- `engineering-handoff.md`: implementation contract and deviation rule
- `construction-notes.md`, `research-sources.md`, `asset-register.md`, `limitations.md`
- `validation-report.md`, `screen-checksums.sha256`, `package-checksums.sha256`
- `approvals/APPROVAL-REQUEST.md`: exact request; no approval is claimed

