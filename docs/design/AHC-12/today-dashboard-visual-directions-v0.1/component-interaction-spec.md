# Components, Interaction, and Motion

## Native component intent

| Review element | SwiftUI intent |
|---|---|
| Five destinations | `TabView` with stable `Tab` items in approved order |
| Root/Why hierarchy | `NavigationStack`, semantic navigation title, scroll content |
| Settings | trailing `ToolbarItem` button using `gearshape` |
| Cards | semantic containers using dynamic background assets/materials |
| Check-in choices | accessible picker/segmented-style buttons that reflow vertically at accessibility sizes |
| Mark done / Adjust | native prominent and bordered buttons; 44 pt minimum |
| Why this plan | native sheet; Done and interactive dismissal return focus to trigger |
| Observation rows | `Button`/`NavigationLink` to existing domain destination where approved |
| Loading/unavailable | `ProgressView` / `ContentUnavailableView` where semantics match |

## Interaction contracts

- Tapping any check-in summary opens one sheet. Save applies all three values atomically; Skip changes nothing; Edit reopens current choices.
- `Adjust` presents only approved fixed contexts. Feeling unwell, pain/injury, or unusual fatigue keeps or lowers intensity and displays bounded safety copy; no symptom free text or triage.
- `Mark done` is reversible within the local day and never creates a harder replacement.
- `Why this plan` returns focus to its trigger after dismissal.
- Tabs retain their path/state. Settings does not mutate tab selection or create a sixth destination.

## Motion

- Direction A: native sheet/tab/button feedback only; content updates use a short system dissolve when useful.
- Direction B: same native behavior plus an optional 180–240 ms opacity/draw reveal for the daypart symbol when the view first appears. It is decorative, never repeats, never bounces, and never signals health quality.
- Reduce Motion: eliminate custom symbol reveal and use immediate state replacement or system crossfade. No parallax, blur animation, scale celebration, confetti, pulsing readiness, or animated numerical health changes.

