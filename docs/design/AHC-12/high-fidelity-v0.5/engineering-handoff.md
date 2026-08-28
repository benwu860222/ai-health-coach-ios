# Engineering handoff — v0.5 (pending visual approval)

This is a design handoff, not authorization to begin Engineering. Ben must explicitly approve the complete named `AHC-12 high-fidelity-v0.5` package first.

## Native structure

- Preserve existing Today `ScrollView` and destination routes.
- Implement each Observation as one SwiftUI `Button`; place icon/name, explicit category/freshness, destination/chevron, and a presentation-only strip inside its label.
- Use three equal `GridItem(.flexible())` cells at measured normal width. Reflow to a vertical `Grid`/`VStack` at AX5, long locale, or insufficient width. Do not scale text to force fit.
- Use `accessibilityElement(children: .ignore)` or equivalent on visual strip descendants and provide one approved combined row label/hint.
- Use SF Symbols with semantic foreground styles; no raster asset is shipped.
- Use String Catalogs and locale-aware date/time formatting. Raster copy is illustrative only.

## Data contract

Input is an approved categorical relation: below/usual/above, or explicit missing/stale/excluded/unavailable. Do not calculate marker coordinates from numeric values. Never interpolate, expose a hidden continuous scale, infer permission status, or map Overnight Mixed to the strip.

## Acceptance checks before implementation can be called conformant

1. exactly three equal semantic categories and exact localized terms;
2. one and only one selected diamond/container for supported current categories;
3. zero markers for missing/stale/excluded/unavailable/fail-closed;
4. full row target ≥44 pt; strip creates no separate focus/tap stops;
5. destination and return behavior unchanged;
6. VoiceOver summary announces source, category/state, freshness, categorical/no-distance meaning, and destination;
7. AX5 and both locales reflow without clipping, overlap, truncation, or horizontal scroll;
8. Increase Contrast, Differentiate Without Color, Reduce Motion, offline and Production fail-closed verified in native builds.

Any user-visible deviation requires a new design version and renewed Ben visual approval.
