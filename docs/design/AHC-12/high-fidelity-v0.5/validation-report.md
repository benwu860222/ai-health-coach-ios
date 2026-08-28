# Validation report — v0.5

Validated 2026-08-24 after the final diamond-legibility repair and complete deterministic rerender.

## Results

| Check | Result |
|---|---|
| Standard state inventory | PASS — 70 each in Light EN, Dark EN, Light zh-Hant, Dark zh-Hant = 280 |
| AX5 inventory | PASS — 28 each in EN and zh-Hant = 56 |
| Individual render total | PASS — 336 |
| Review sheets | PASS — 3 supplemental sheets |
| Individual dimensions | PASS — 336/336 are 860 × 1864 PNG |
| PNG checksum manifest | PASS — 339/339 individual + review PNG entries verify |
| Durable package manifest | PASS — every non-PNG durable entry except the self-excluded package manifest verifies |
| Locale/appearance coverage | PASS — all 70 standard states in both locales and both appearances |
| Concept A categorical states | PASS — default/usual, below, above, Mixed, missing, stale/excluded, unavailable, contrast variants, long-locale |
| Marker absence | PASS by renderer/state inspection — missing/stale/excluded/unavailable have no diamond/selected slot |
| Overnight boundary | PASS — split symbol/text only, no strip |
| AX5 order/reflow | PASS by representative visual inspection — stacked Below → Usual → Above; no horizontal scroll |
| Navigation/return/failure | PASS by inventory/render inspection — existing tab roots, preserved return, failed route retains Today |
| Visual QA | PASS — primary Light EN, Dark zh-Hant edge, full-size marker, unavailable, and AX5 zh-Hant inspected |
| Git whitespace validation | PASS — `git diff --check -- docs/design/AHC-12/high-fidelity-v0.5` |
| Scope | PASS — package is new under v0.5; no app/Product/Engineering/QA/UAT/CURRENT/AHC-7 file intentionally modified |

## Repair record

Initial visual inspection found the custom vector diamonds too subtle at full-size. Construction was changed to explicit `diamond` / `diamond.fill` SF Symbol intent for unselected/selected categories, the complete matrix and all contact sheets were regenerated, and visual/checksum validation rerun. Content, state mapping, category geometry, safety behavior, and navigation did not change.

## Integrity model

`screen-checksums.sha256` covers all 336 individual renders and three contact sheets. `package-checksums.sha256` covers all durable non-PNG package entries, including the screen manifest and this report, while excluding itself to avoid recursion. Approval records, if later added, must be additive and explicitly reconciled without rewriting approved render/design content.

This validation is design-package integrity evidence, not native runtime QA, human UAT, visual approval, or Engineering authorization.
