# Design tokens — v0.4

The approved Teal Momentum foundation is unchanged; new role colors consume existing semantic tokens.

| Semantic token | Light | Dark | Use |
|---|---:|---:|---|
| background | `#F7FAF8` | `#07161C` | canvas |
| surface | `#FFFFFF` | `#12252B` | neutral rows/Why |
| elevated | `#EDF8F5` | `#153531` | selected/supportive surfaces |
| text.primary | `#10262F` | `#F5FAF9` | authoritative copy |
| text.secondary | `#52656B` | `#BACACB` | value/freshness/category |
| text.tertiary | `#687A7F` | `#9DAEB0` | chevrons/de-emphasis |
| role.primary | `#0B786B` | `#45D6C0` | Done only; filled + checkmark |
| role.adapt | `#22718B` | `#74C3DF` | Adapt plan border/text/icon |
| role.adaptSurface | `#DDEFF4` | `#183F50` | Adapt tint |
| border | `#D4E1DE` | `#355058` | all neutral boundaries |
| caution | `#906000` | `#FFD06A` | caution plus label/symbol |
| danger | `#B7353E` | `#FF7B82` | error/destructive only |

Contrast references retained from v0.3: primary text/background 14.5:1 Light and 17.2:1 Dark; primary text/surface 15.5:1 Light and 13.9:1 Dark; Light primary teal/white 5.3:1; Dark teal/background 10.0:1. Engineering must measure actual SwiftUI compositing and Increased Contrast variants. Color identifies interaction role only, never readiness or health status; icon, label, border/fill shape, and accessibility text duplicate it.

Typography: semantic SF Pro with rounded design for headings/actions. Large Title 34/41 bold; title 21/26; body 17/22; callout 16/21; caption 12/16. No minimumScaleFactor. Measured-fit fallback occurs before truncation.

Geometry: 4-pt grid; 16-pt page inset; 28-pt cards; 14–18-pt control radii. Standard action group: 346 pt usable width, three equal 110×44 pt controls with 8 pt gaps. Fallback: three 346×44 pt controls with 6 pt vertical gaps. Observation/Goal rows are ≥44 pt and full-width. Global blue-green token intent remains app-wide, but v0.4 applies only to Today/AHC-12.

Why used-signal row: `elevated` surface + `role.primary` border + `checkmark.circle.fill`, paired with signal name, value/direction, and freshness. Not-used neutral rows use `surface` + `border` + minus symbol and explicit unavailable/not-set value. Stale/excluded uses `surface` + `caution` border/clock plus stale/excluded text. A checkmark is reserved exclusively for a signal actually used.
