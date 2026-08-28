# Construction notes

The deterministic AppKit review renderer is `source/render-v0.3.swift`. Run from repository root:

```sh
swift -module-cache-path /private/tmp/ahc12-v03-swift-cache docs/design/AHC-12/high-fidelity-v0.3/source/render-v0.3.swift
```

It draws native-system typography and SF Symbols into 430×932-pt canvases at 2×. It generates all mode/locale/state directories and three contact sheets. No competitor assets, generated imagery, clinical imagery, or personal health data are present. Values are synthetic and explicitly labeled in root references.

Revision method: fork approved v0.2 renderer, preserve palette and unaffected family layouts, replace only v0.7 surfaces, expand state enum, render deterministic batches, inspect representative Light/Dark/en/zh-Hant/edge/AX5 sheets, repair overflow, rerender, then hash final bytes. PNG text demonstrates composition only; String Catalog copy is authoritative in Production.

