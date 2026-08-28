# Construction Notes v0.2

## Authoritative inputs

- Ben selection: `../today-dashboard-visual-directions-v0.1/approvals/direction-c-teal-momentum-ben-wu-2026-08-16.md`
- Approved wireframe v0.6 and Product/AC/decision/UAT artifacts
- Direction research/shared constraints in `../today-dashboard-visual-directions-v0.1/`
- `docs/HEALTH_SAFETY_PRIVACY.md`
- AHC-7 v0.5 design system and current SwiftUI source for feasibility

## Construction brief

Expand Direction C across every approved Today screen/state while retaining Direction B’s soft rounded character and Direction A’s blue-green family. Keep IA, copy meaning, confidence/freshness/contributors, non-diagnostic safety, conservative fallbacks, five-tab shell, Settings, and locale/accessibility parity. Apply proposed app-wide brand tokens only to Today. Use no competitor/custom/generated raster asset.

`source/render-v0.2.swift` deterministically draws review references using AppKit system fonts and SF Symbols. Production remains native SwiftUI. No image-generation model was used.

## Reproduction

```sh
mkdir -p /private/tmp/ahc12-v02-swift-cache
CLANG_MODULE_CACHE_PATH=/private/tmp/ahc12-v02-swift-cache \
SWIFT_MODULE_CACHE_PATH=/private/tmp/ahc12-v02-swift-cache \
swift docs/design/AHC-12/high-fidelity-v0.2/source/render-v0.2.swift
```

System font/SF Symbol rasterization can vary by macOS release; checksums identify this exact review build.

