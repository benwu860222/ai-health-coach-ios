# Accessibility and localization

## Dynamic Type / AX5

Sixteen AX5 references cover each distinct revised surface and inherited safety family in both locales. At AX5, rows expand vertically, labels may wrap, values remain separate trailing elements, and sheets scroll. Do not truncate purpose, safety, choice, confidence, freshness, or contributor copy. Keep 44×44 pt minimum targets and at least 8 pt separation.

## VoiceOver

- Menu row: `Energy, Okay, button, menu` (localized); value is not duplicated.
- Open item: option label + `selected` trait for current choice.
- Context option: label + radio-button semantics + selected state.
- Status cards announce status, confidence, freshness, then contributing signals.
- Plan actions are three distinct buttons in displayed order. Completion announces state change without praise/shame.
- Goals summary announces visible goals and `N more Goals`, then `Review Goals, button`.
- Icons are hidden when redundant; meaningful warning/status symbols have localized labels.

Focus restoration follows the interaction spec. Switch Control and keyboard activation use the entire row. No drag-only action exists.

## Localization

English and Traditional Chinese are complete across every standard mode/state. Fixed context copy and choices exactly match v0.7 Product amendment. Use String Catalog pluralization for `+N more Goals` / `另有 N 個目標`; never concatenate grammar-bearing fragments. Pseudolocalize before implementation sign-off. Visible `today.*`, `nav.*`, `fixture.*`, or any localization key is a release-blocking defect. Missing/malformed optional strings suppress the affected optional action and apply no change; core safety copy fails closed to the conservative non-personalized view.

Bidirectional layout is not in v0.7 scope, but native leading/trailing APIs are required. Date/time uses locale-aware formatters. Generated raster text is non-authoritative.

