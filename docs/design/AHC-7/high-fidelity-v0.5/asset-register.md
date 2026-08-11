# Asset and Source Register v0.5

## Reviewed assets

No custom logo, illustration, photo, texture, generated bitmap asset, or third-party icon is introduced. The only icon intent is Apple SF Symbols, listed in `design-tokens.md`. Symbols in the PNGs are rendered from the host OS solely for design review; Engineering must use `Image(systemName:)` and verify deployment-target availability.

## Authoritative source artifacts

- `source/render-v0.5.swift` — deterministic construction source for all 80 PNGs.
- `design-tokens.md` — semantic token and native-component intent.
- `interaction-engineering-handoff.md` — navigation, Settings origin/return, state, and deviation contract.
- `accessibility-localization.md` — Dynamic Type, VoiceOver, motion, language, and verification contract.
- `research/apple-platform-research-2026-08-11.md` — dated authoritative platform research.
- `construction-notes.md` — complete design brief and reproduction command.

## Production authority

The app’s approved localization resources are authoritative for Production strings. The PNGs are not source assets and must not be shipped, overlaid, sliced, OCR-extracted, or used as text-bearing UI. No package bitmap contains personal or real health data.
