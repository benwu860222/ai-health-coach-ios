# Design tokens — v0.3

Direction C is unchanged from approved v0.2 except that revised controls consume the existing semantic tokens.

| Token | Light | Dark | Use |
|---|---:|---:|---|
| background | `#F7FAF8` | `#07161C` | app canvas |
| surface | `#FFFFFF` | `#12252B` | cards, menus, rows |
| elevated | `#EDF8F5` | `#153531` | selected/supportive surfaces |
| text.primary | `#10262F` | `#F5FAF9` | primary copy |
| text.secondary | `#52656B` | `#BACACB` | metadata |
| text.tertiary | `#687A7F` | `#9DAEB0` | secondary controls only |
| brand.teal | `#0B786B` | `#45D6C0` | primary action, selection |
| brand.blueTeal | `#22718B` | `#74C3DF` | supporting symbols/links |
| border | `#D4E1DE` | `#355058` | boundaries |
| caution | `#906000` | `#FFD06A` | caution with text/icon label |
| danger | `#B7353E` | `#FF7B82` | destructive/error only |

Measured sRGB contrast references (rounded): primary text/background 14.5:1 Light and 17.2:1 Dark; primary text/surface 15.5:1 Light and 13.9:1 Dark; teal primary action/white 5.3:1 Light; dark teal accent/background 10.0:1. Secondary and tertiary text are limited to metadata at supported sizes; Engineering must remeasure actual SwiftUI compositing in both appearances. Status never depends on color: label, symbol/checkmark, border, and selection text accompany hue.

Typography: SF Pro system with rounded design for headings/actions; Large Title 34/41 bold, title 21/26 bold, body 17/22, callout 16/21, subheadline 15/20, caption 12/16. Use semantic SwiftUI text styles; AX5 must reflow, never scale screenshots.

Geometry: 4-pt base grid; page inset 16 pt; card radius 28 pt; row radius 18 pt; action radius 15 pt; minimum interactive height 44 pt (58 pt for revised compact menu rows); plan action group width 346 pt, height 44 pt each, 6 pt vertical gap. Primary/secondary plan actions use identical geometry.

Global-token boundary: these blue-green brand tokens define future app-wide intent, but v0.3 applies them only to Today/AHC-12. Other tabs retain their approved designs.

