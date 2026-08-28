# Accessibility and Localization Specification

## Dynamic Type

- Support all categories through AX5. Cards grow vertically and the root remains vertically scrollable.
- At accessibility sizes, trailing metadata moves below its label; check-in choices may become a vertical list; button groups stack.
- Never truncate plan rationale, confidence definition, freshness, missing/excluded inputs, safety boundary, or access ambiguity copy.
- SF Symbols scale with adjacent text. Touch targets remain at least 44×44 pt.
- The AX5 Quick check-in render is a direction-survival reference, not runtime proof.

## VoiceOver order and names

Root: daypart title → Settings → freshness/synthetic label → status → check-in → one plan and actions → observations → priorities → nutrition → boundary → tabs.

- Combine status heading, baseline relationship, confidence, freshness, and synthetic status into one concise element.
- Each check-in item announces label, current value, optional state, and adjustable trait.
- Plan announces title, duration/intensity bound, rationale, completion state, then actions.
- Observation announces name, direction vs personal baseline, freshness, availability, and link destination.
- Confidence explicitly says it reflects data coverage, freshness, and agreement—not medical accuracy.
- Announce a saved plan change once; do not repeatedly announce passive freshness changes.
- Settings: `Settings` / `設定`, hint `Opens app settings` / `開啟 App 設定`.

## Other accommodations

- Increase Contrast supplies stronger surface/border and accent variants.
- Differentiate Without Color retains text, symbols, and shape for all states.
- Button Shapes and Bold Text must preserve hierarchy and wrapping.
- Voice Control uses visible labels; avoid duplicate ambiguous “Edit” names by adding context.
- All core interactions have visible buttons; no gesture-only action.
- Reduce Motion contract is in `component-interaction-spec.md`.

## English / Traditional Chinese

- Use String Catalog keys; generated raster strings are non-authoritative.
- Taiwan Traditional Chinese terminology and punctuation; maintain equal disclaimer, privacy, conservative fallback, and confidence meaning.
- Use locale-aware date/time/duration/number formatting; never concatenate units or AM/PM.
- `Apple Health` is a product name. Never translate synthetic content as personal data.
- Pseudolocalize at 30–40% expansion. Do not shrink type to fit.
- Test system language selection only; no in-app language selector.

