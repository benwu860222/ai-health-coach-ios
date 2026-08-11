# Design Tokens and Native Component Intent v0.5

## Foundation

- Canvas reference: 430×932 pt, rendered at 2× (860×1864 px).
- Layout grid: 4 pt; root gutter 16 pt; card inset 16–18 pt; section spacing 12–20 pt.
- Minimum interactive target: 44×44 pt; minimum adjacent-control separation: 8 pt.
- Corner radii: card 22 pt; primary button 15 pt; compact chip 15 pt; floating tab material 28 pt.
- Production safe areas come from SwiftUI, never fixed raster coordinates.

## Semantic color intent

| Token | Light reference | Dark reference | SwiftUI intent |
|---|---:|---:|---|
| `background` | `#F6F6F1` | `#09131A` | semantic app background |
| `surface` | `#FFFFFF` | `#131A20` | system material/grouped surface |
| `elevated` | `#FFFFFF` | `#1C242B` | elevated content surface |
| `textPrimary` | `#0E1C26` | `#F7F7F7` | `.primary` |
| `textSecondary` | `#4A595F` | `#B8B8B8` | `.secondary` after rendered verification |
| `wellnessAccent` | `#047868` | `#38D1B8` | app tint / positive-neutral emphasis |
| `accentSoft` | `#D1EFE8` | `#154A45` | selected shape / calm summary |
| `caution` | `#A66605` | `#FFBF47` | stale/conflicting review; icon + text required |
| `destructive` | `#C41F24` | `#FF5C57` | local deletion only |

Reference solid-pair contrast calculations: Light primary/background 15.97:1; Light secondary/surface 7.28:1; Light accent/background 4.98:1; Dark primary/background 17.51:1; Dark secondary/surface 8.85:1; Dark accent/background 9.81:1. These are design-token checks, not proof of final material-backed rendered contrast; Engineering must measure the built UI with Increase Contrast and every allowed background.

## Typography

Use San Francisco through semantic SwiftUI styles, never embedded font files:

- root title: `.largeTitle.bold()`
- summary title: `.title.bold()`
- card heading: `.title3.weight(.semibold)`
- body: `.body`
- supporting: `.subheadline`
- chips/section labels: `.caption.weight(.semibold)`
- disclaimer: `.footnote`

No fixed text height. Use multiline labels, vertical growth, and `ViewThatFits`/adaptive stacks where needed. At accessibility sizes, metric grids and row trailing content stack vertically.

## Component mapping

| Review component | SwiftUI implementation intent |
|---|---|
| five-destination bar | `TabView` with five `Tab` items in manifest order |
| selected destination | system selected tab state; filled SF Symbol where supplied by platform |
| root header | `NavigationStack` + large navigation title |
| Settings control | trailing `ToolbarItem`, `Button`, `Image(systemName: "gearshape")` |
| Settings presentation | `.sheet(item:)` or equivalent native sheet with explicit Done button |
| Settings rows | `List`, `Section`, `Label`, `NavigationLink`, destructive `Button` |
| summary/goal cards | semantic SwiftUI containers; no text baked into images |
| status chip | `Label` with icon + localized text |
| unavailable-state action | native bordered/prominent `Button` as consequence requires |

## SF Symbols

- Today `sun.max`/`sun.max.fill`
- Activity `figure.run`
- Goals `target`
- Nutrition `fork.knife`
- Sleep `moon.zzz`/`moon.zzz.fill`
- Settings `gearshape`
- state/safety: `checkmark.shield`, `heart.slash`, `wifi.slash`, `clock.badge.exclamationmark`, `arrow.triangle.branch`, `lock.shield`

Confirm symbol availability against the deployment target. If unavailable, choose the closest reviewed SF Symbol with the same meaning; a custom glyph is a user-visible deviation requiring Design review.
