# Direction Tokens and Rationale

Reference canvas is 430×932 pt rendered at 2×. Production uses semantic SwiftUI APIs, safe areas, and system materials rather than fixed values.

## Shared foundation

- Grid: 4 pt; root gutter 16 pt; content inset 16–18 pt; section gap 12–20 pt.
- Minimum interactive target: 44×44 pt; 8 pt minimum adjacent-control separation.
- Typography: semantic Dynamic Type styles; no embedded fonts; no fixed-height text.
- Tab/toolbar/sheet: native `TabView`, `NavigationStack`, `ToolbarItem`, `.sheet`, system materials.
- Status: localized label + SF Symbol + shape; hue is supplemental.

## Direction A — Quiet Precision

- Typeface: SF Pro default design; `.largeTitle.bold`, `.title.bold`, `.title3.semibold`, `.body`, `.subheadline`, `.caption.semibold`, `.footnote`.
- Card radius 20 pt; buttons 14–15 pt; navigation material 27 pt.
- Light: background `#F6F7F3`, surface `#FFFFFF`, primary `#10232C`, secondary `#526269`, teal `#087B6C`, soft teal `#D8EEE8`, blue secondary accent `#245C75`, caution `#95610A`.
- Dark: background `#08141A`, surface `#142128`, primary `#F4F8F7`, secondary `#BBC8C9`, teal `#43D4BE`, soft teal `#164840`, blue accent `#72BCE0`, caution `#F5C15B`.
- Rationale: continuity with approved AHC-7 v0.5, high information density, calm clinical-distance without clinical styling.

Reference solid-pair contrasts: Light primary/background 15.03:1; secondary/surface 6.34:1; accent/background 4.81:1. Dark primary/background 17.43:1; secondary/surface 9.56:1; accent/background 10.13:1.

## Direction B — Warm Momentum

- Typeface: SF Pro for body; system `.rounded` design for prominent headings/labels only. Traditional Chinese falls back to the system language-appropriate glyph design.
- Card radius 28 pt; buttons 16 pt; navigation material 32 pt.
- Light: background `#FFF9F3`, surface `#FFFFFF`, primary `#2A2633`, secondary `#625B6B`, coral `#B8435B`, plum `#6252A3`, soft coral `#FFE0D2`, soft plum `#E9E1FF`, caution `#8C6200`.
- Dark: background `#17131D`, surface `#241E2A`, primary `#FFF8F4`, secondary `#D2C6CF`, coral `#FF8799`, plum `#B7A5FF`, soft coral `#57303B`, soft plum `#393052`, caution `#FFD276`.
- Rationale: a more welcoming, expressive daily ritual while retaining a sober evidence hierarchy. Coral marks primary interaction; plum marks secondary supportive structure. Neither means health quality.

Reference solid-pair contrasts: Light primary/background 14.12:1; secondary/surface 6.51:1; accent/background 5.03:1. Dark primary/background 17.42:1; secondary/surface 9.83:1; accent/background 8.00:1.

These calculations are reference-token checks, not proof of final composited system-material contrast. Engineering must verify the built UI in all appearance and contrast modes.

## Reviewed SF Symbols

`sun.max.fill`, `figure.run`, `target`, `fork.knife`, `moon.zzz.fill`, `gearshape`, `waveform.path.ecg`, `figure.walk`, `figure.walk.motion`, `checkmark.circle.fill`, `gauge.with.dots.needle.50percent`, `arrow.triangle.branch`, `heart.slash`, `shield.lefthalf.filled`, `bolt.fill`, `wind`, `arrow.down.heart`, `bed.double.fill`.

Confirm availability against the deployment target. A user-visible substitution requires Design review.

