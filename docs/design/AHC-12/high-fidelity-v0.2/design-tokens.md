# Direction C Design Tokens v0.2

## App-wide foundation / feature boundary

These blue-green tokens are the proposed shared app-brand foundation. Only Today/AHC-12 may adopt them under this package. Other roots remain unchanged until their own approved design/implementation scope.

Reference canvas: 430×932 pt at 2×. Grid 4 pt; root gutter 16 pt; card inset 16–18 pt; section gap 12–20 pt. Cards use 28 pt radii, buttons 15 pt, chips 15 pt, tab material 32 pt. Interactive targets are at least 44×44 pt.

## Semantic colors

| Token | Light | Dark | SwiftUI intent |
|---|---:|---:|---|
| background | `#F7FAF8` | `#07161C` | semantic app background |
| surface | `#FFFFFF` | `#12252B` | grouped/elevated surface |
| elevatedTeal | `#EDF8F5` | `#153531` | emphasized Today content |
| textPrimary | `#10262F` | `#F5FAF9` | `.primary` |
| textSecondary | `#52656B` | `#BACACB` | `.secondary` after verification |
| brandTeal | `#0B786B` | `#45D6C0` | primary interaction / selected state |
| brandBlueGreen | `#22718B` | `#74C3DF` | secondary supportive hierarchy |
| tealSoft | `#D9F0EA` | `#175047` | selected/summary shape |
| blueGreenSoft | `#DDEFF4` | `#183F50` | plan/supportive shape |
| caution | `#906000` | `#FFD06A` | stale/conflict; icon+text required |
| destructive | `#B7353E` | `#FF7B82` | destructive action only |

Measured solid-pair reference contrasts: Light primary/background 14.91:1, secondary/surface 6.12:1, teal/background 5.11:1, blue-green/background 5.26:1, caution/surface 5.44:1. Dark primary/background 17.47:1, secondary/surface 9.36:1, teal/background 10.20:1, blue-green/background 9.31:1, caution/background 12.70:1.

These are token checks, not proof of composited system materials. Engineering must measure the built interface, including Increase Contrast.

## Typography

- System SF Rounded design for expressive root titles, status headlines, plan headlines, and interactive-sheet titles.
- SF Pro default system design for dense body/explanation text and compact metadata.
- Semantic styles only: `.largeTitle.bold`, `.title.bold`, `.title3.semibold`, `.body`, `.subheadline`, `.caption.semibold`, `.footnote`.
- No embedded fonts, fixed text heights, or type-size reduction to fit localization.

## SF Symbols

Use reviewed platform symbols including `sun.max.fill`, `figure.run`, `target`, `fork.knife`, `moon.zzz.fill`, `gearshape`, `waveform.path.ecg`, `figure.walk.motion`, `checkmark.circle.fill`, `gauge.with.dots.needle.50percent`, `arrow.triangle.branch`, `clock.badge.exclamationmark`, `wifi.slash`, `heart.slash`, `lock.shield`, `shield.lefthalf.filled`, `airplane`, `bed.double`, `cross.case`, `wind`, and `globe.americas`. Confirm deployment-target availability; substitution is a user-visible Design deviation.

