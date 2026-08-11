# Construction Notes and Prompt Archive v0.5

## Inputs

- Approved Product delta: `docs/product/AHC-7/navigation-settings-delta-v0.2.md`
- Exact Product Owner order decision: `docs/product/AHC-7/decisions/navigation-tab-order-decision-ben-wu-2026-08-11.md`
- Approved low-fidelity package: `docs/design/AHC-7/navigation-settings-wireframe-v0.3/`
- Historical visual/content baseline: `docs/design/AHC-7/high-fidelity-v0.4/`
- Safety/privacy policy: `docs/HEALTH_SAFETY_PRIVACY.md`
- Current Apple sources: `research/apple-platform-research-2026-08-11.md`

## Construction brief

“Create a complete native iOS high-fidelity review matrix for AHC-7. Preserve the calm v0.4 wellness system and existing root content. Set the five persistent top-level destinations in the exact order Today / Activity / Goals / Nutrition / Sleep. Make Goals an ordinary third tab. Put one consistent top-right gear Settings command on every root. Render Settings separately for every origin and specify safe return to the same tab/path. Cover Light/Dark, English/Traditional Chinese, AX5, and empty/loading/error/offline/denied-or-unavailable/stale/conflicting states. Use only synthetic example content, conservative non-diagnostic fitness/lifestyle language, native SwiftUI and SF Symbol intent, and system appearance/language. Do not add permissions, data collection, clinical claims, language/appearance selectors, accounts, cloud, billing, notifications, analytics, or new goal behavior.”

No image-generation model was used. `source/render-v0.5.swift` deterministically draws all review PNGs with AppKit and SF Symbols. The source is an archival construction tool only; SwiftUI remains the Production implementation intent.

## Reproduction

From repository root on macOS:

```sh
mkdir -p /private/tmp/ahc-swift-module-cache
CLANG_MODULE_CACHE_PATH=/private/tmp/ahc-swift-module-cache \
SWIFT_MODULE_CACHE_PATH=/private/tmp/ahc-swift-module-cache \
swift docs/design/AHC-7/high-fidelity-v0.5/source/render-v0.5.swift
```

Then regenerate SHA-256 manifests and run the integrity checks documented in `validation-report.md`.

## Review caveat

Raster strings are visual reference copy. Production must use authoritative localization resources and native accessibility semantics. AppKit rendering on another macOS build may rasterize system fonts or SF Symbols differently, so approved binary checksums identify this exact review set.
