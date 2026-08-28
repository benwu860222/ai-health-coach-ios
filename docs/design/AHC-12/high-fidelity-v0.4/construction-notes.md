# Construction notes

Deterministic renderer: `source/render-v0.4.swift`. Run from repository root:

```sh
swift -module-cache-path /private/tmp/ahc12-v04-swift-cache docs/design/AHC-12/high-fidelity-v0.4/source/render-v0.4.swift
```

The renderer uses AppKit system typography and SF Symbols to construct 430×932-pt review canvases at 2×. It generates 240 standard, 42 AX5, and three contact-sheet PNGs. All content is synthetic. No competitor asset, generated illustration, clinical imagery, real health data, or personal Goal data is included.

Method: fork v0.3 renderer; preserve tokens/unaffected families; expand to v0.8 states; replace plan/Observation/Goals/Adapt surfaces; then revise both Why states from repeated Included text to checked used-signal rows in response to Ben’s archived feedback. Render; visually inspect Light/en, Dark/zh-Hant, navigation, Goals, edge, and AX5 combinations; repair fit; rerender; validate; hash final bytes. Raster text is never authoritative Production copy.
