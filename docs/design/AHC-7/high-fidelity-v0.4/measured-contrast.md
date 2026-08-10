# Planned Contrast v0.4

These are planned semantic token pairs, not measured implementation results. Actual SwiftUI-rendered colors, materials, opacity, gradients, text weights, Increase Contrast, and device appearance **must be measured** before engineering/QA approval.

| Pair | Planned use | Target |
|---|---|---|
| primaryText / background | titles and body | ≥ 4.5:1; ≥ 3:1 large text |
| secondaryText / surface | supporting copy | ≥ 4.5:1 |
| actionBlue / background | links and controls | ≥ 4.5:1 text; ≥ 3:1 UI boundary |
| wellnessTeal / surface | labeled state/accent | ≥ 3:1 non-text; text ≥ 4.5:1 |
| cautionAmber / surface | neutral caution | ≥ 3:1 icon/border; paired with label |
| destructiveRed / surface | remove only | ≥ 4.5:1 text; paired with “Remove” |
| focusRing / adjacent colors | focus/selection | ≥ 3:1 |

Use Accessibility Inspector plus a pixel-based contrast tool against the final rendered build. Materials must be tested over every permitted background. Do not infer ratios from these generated PNGs.
