# Accessibility and localization

## Dynamic Type and fit

Twenty-one AX5 families in both locales cover revised actions, both Why sufficient/partial used-signal states, check-in/menu, Adapt, Observation route/failure, safety, access, Goals 0/3/>3, and nutrition. At AX5 the plan group always reflows vertically in unchanged order. Rows grow and sheets scroll; no text shrinks, clips, overlaps, or requires horizontal scrolling. Maintain ≥44×44 pt targets and 8 pt separation where independent controls are adjacent.

## VoiceOver / assistive control

- Actions announce unique labels, button role, completion state, and hints; Why announces “Why this plan.”
- Observation label order: identity, value, freshness/availability, “opens [tab], button.” Overnight explicitly announces Activity.
- Goal label: Goal name, supported category, “opens Goals,” button. Overflow announces count and Goals-root destination.
- Why signal row: signal name, direction/value, freshness, then exactly `used for this plan` / `not used for this plan`. The visual checkmark is hidden as redundant after this state is announced. Stale/excluded/unavailable reason is included before `not used`.
- Context choices use radio semantics and selected state. Menus retain v0.3 semantics.
- Decorative duplicate icons are hidden; meaningful symbols have localized labels.
- Voice Control names are concise and unique. Switch/keyboard activates the whole row. Focus restoration is deterministic.

Differentiate Without Color, Button Shapes, Increase Contrast, Bold Text, Light/Dark, and Reduce Motion preserve hierarchy through icon/text/fill/border/selection. No state is color-only.

## Localization

English and Traditional Chinese have semantic parity across every standard state. Use the exact v0.8 labels/purpose and v0.7 fixed choices. Use String Catalog plural rules for `+N more Goals` / `另有 N 個目標`; never concatenate grammar-bearing fragments. Dates/times use locale-aware formatters. No visible or spoken localization key or mixed-language fallback is allowed. A missing optional localized action is suppressed and applies no change; safety-critical missing copy fails closed to the generic conservative state. Pseudolocalization must trigger measured-fit fallback rather than truncation.
