# Construction Notes and Prompt Archive

## Inputs

- Approved Product: `docs/product/AHC-12/today-dashboard-product-v0.6.md`
- Acceptance criteria and decisions: `docs/product/AHC-12/`
- Approved low-fidelity source: `docs/design/AHC-12/today-dashboard-wireframe-v0.6/`
- AHC-7 current visual baseline: `docs/design/AHC-7/high-fidelity-v0.5/`
- Current source feasibility: `AIHealthCoach/Features/AppShellView.swift`, domain models, synthetic fixtures, and localization structure
- Safety/privacy: `docs/HEALTH_SAFETY_PRIVACY.md`
- Dated research: `research/`

## Construction brief

“Using the complete approved AHC-12 Today wireframe v0.6, render two comparable native-iOS visual directions while holding IA, copy meaning, navigation, safety behavior, and conservative states constant. A is concise/professional and continuous with AHC-7. B is warmer and livelier through color, rounded geometry, supported SF typography/Symbols, and gentle nonessential motion intent. Do not use competitor assets, clinical styling, opaque score dominance, gamification, shame, streak pressure, or confetti. Keep confidence, freshness, contributors, missing data, and the observation/recommendation boundary explicit. Include all eight approved frames in Light English and representative Dark English, Light Traditional Chinese, Dark Traditional Chinese, and AX5 examples for each.”

No image-generation model and no external raster asset were used. `source/render-directions-v0.1.swift` draws review PNGs deterministically with AppKit and SF Symbols. Production intent remains native SwiftUI.

## Reproduction

```sh
mkdir -p /private/tmp/ahc12-swift-module-cache
CLANG_MODULE_CACHE_PATH=/private/tmp/ahc12-swift-module-cache \
SWIFT_MODULE_CACHE_PATH=/private/tmp/ahc12-swift-module-cache \
swift docs/design/AHC-12/today-dashboard-visual-directions-v0.1/source/render-directions-v0.1.swift
```

Then regenerate checksum manifests from the package directory. Exact raster output can vary with macOS system font/SF Symbol rasterization; checksums name this review build.

