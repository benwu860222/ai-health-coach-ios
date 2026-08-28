# Construction notes — v0.5

Generated 2026-08-24 with a deterministic AppKit review renderer at `source/render-v0.5.swift`. The source composes native-intent geometry and SF Symbols into 430 × 932 pt canvases exported at 2×. It contains no external bitmap assets and no generated imagery.

Build command used:

```sh
CLANG_MODULE_CACHE_PATH=/tmp/ahc-v05-module-cache \
SWIFT_MODULECACHE_PATH=/tmp/ahc-v05-module-cache \
swift docs/design/AHC-12/high-fidelity-v0.5/source/render-v0.5.swift
```

The renderer enumerates the complete standard matrix, explicitly selected AX5 families, and three deterministic contact sheets. Review sheets downscale individual screens only for comparison; individual PNGs remain authoritative visual-review evidence.

Visual QA inspected the primary Light English sheet, Dark Traditional Chinese edge/navigation sheet, AX5 sheet, and full-size representative files for default, below, above, unavailable, Dark zh-Hant, and AX5 reflow. The normal layout keeps plan hierarchy and uses the scroll model for Goals; AX5 uses stacked categories and continuation copy. No overflow or marker/state contradiction was observed after inspection.

Construction is not Production implementation. SwiftUI, semantic colors, Dynamic Type, String Catalogs, accessibility APIs, and runtime localization remain authoritative.
