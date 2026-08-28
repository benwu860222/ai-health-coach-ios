# Engineering handoff contract

Engineering remains blocked until Ben explicitly approves complete `high-fidelity-v0.4`.

After approval, implement with native SwiftUI `Button`, `Menu`, `NavigationStack`/sheet, tab selection, semantic text styles, SF Symbols, String Catalogs, accessibility focus state, and measured layout. Do not transcribe raster coordinates.

Implementation contract:

- Measure the complete action group at intrinsic localized size. Use horizontal only if all three equal controls fit at ≥44 pt without shrinking/truncation; otherwise render a vertical full-width group in the same visual/VoiceOver order.
- Preserve exact role style and neutral Undo. Completion never adds harder guidance.
- Adapt staging/commit/clear/cancel and conservative plan logic remain v0.7 behavior with v0.8 copy.
- Observation taps select only the named existing tab root. Sleep→Sleep; both Activity rows→Activity. Preserve supported Today state on return; unavailable route remains on Today.
- Goal rows use stable identity when available; unsupported/stale routes truthfully to Goals root. Never substitute or fabricate progress.
- Preserve confidence, freshness, contributors, missing/excluded status, offline/cache, AI-disabled, kill-switch, Production fail-closed, and non-diagnostic boundaries.
- Accessibility identifiers are stable semantic names, never health/Goal values. Logs/analytics must not capture raw health, check-in, circumstance, or Goal content.

Any user-visible deviation in wording, action geometry/order, fit threshold, destination, Goal model, mode/locale state, or safety presentation requires a new design version and renewed Ben approval.

