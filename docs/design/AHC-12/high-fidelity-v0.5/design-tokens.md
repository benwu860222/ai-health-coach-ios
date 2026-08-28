# Design tokens — v0.5

v0.5 retains v0.4 Teal Momentum tokens. The only new semantic layer is `personalBaseline`.

## Core color intent

| Token | Light | Dark | Use |
|---|---:|---:|---|
| background | `#F7FAF8` | `#07161C` | page |
| surface | `#FFFFFF` | `#12252B` | row/card |
| elevated teal | `#EDF8F5` | `#153531` | selected/supportive surface |
| text primary | `#10262F` | `#F5FAF9` | primary copy |
| text secondary | `#52656B` | `#BACACB` | metadata |
| teal action/marker | `#0B786B` | `#45D6C0` | action and selected diamond |
| blue-teal destination | `#22718B` | `#74C3DF` | destination identity |
| border | `#D4E1DE` | `#355058` | geometry |
| caution | `#906000` | `#FFD06A` | stale/mixed/excluded |

Measured references (sRGB intent): primary text/background and primary text/surface exceed 7:1; action white/Light teal exceeds 4.5:1; Dark teal marker/background exceeds 7:1. Secondary/caution combinations are specified to meet 4.5:1 for normal text. Engineering must measure actual resolved semantic colors in both schemes and Increase Contrast before sign-off.

## Personal-baseline semantic tokens

- `baseline.slot.count = 3`, equal geometry and spacing.
- `baseline.marker.shape = diamond`, 11–12 pt visual with selected outline/fill.
- `baseline.selected.surface = elevatedTeal`; selected outline = teal action.
- `baseline.unselected.surface = surface`; outline = border; unselected hollow diamond = tertiary/border.
- `baseline.state.absent`: no marker and no selected slot; neutral/caution reason row replaces the strip.
- `baseline.compact.height = 38 pt`; `baseline.ax.slot.height = 32 pt`, stacked with 6 pt vertical gap.
- No track, tick, number, gradient, interpolation, progress fill, or animated movement token exists.

## Type, spacing, geometry

- SF Pro / SF Pro Rounded intent; 34 pt rounded large title, 18–21 pt card titles, 13 pt primary row labels, 10.5–12 pt metadata at normal size.
- 8 pt spacing grid; 16 pt page margin; 398 pt content width; 16–28 pt corner radii.
- Entire Observation row/card is at least 44 pt and is the sole navigation target. Strip descendants are presentation-only.
- At AX5, labels use native Dynamic Type and slots stack Below → Usual → Above. Never shrink, truncate, scroll horizontally, or overlap.

Colors never carry state alone: label text, diamond/absence, selected container, destination icon/name, and caution icon/wording duplicate meaning.
