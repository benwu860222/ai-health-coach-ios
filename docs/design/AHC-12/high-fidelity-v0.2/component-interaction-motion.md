# Component, Interaction, and Motion Specification

## Native mapping

- `TabView` preserves Today / Activity / Goals / Nutrition / Sleep; Settings remains a trailing `ToolbarItem`.
- `NavigationStack` + `ScrollView`/native lists provide adaptive root and sheet layouts.
- Native prominent/bordered/plain `Button` styles implement Mark done, Undo, Adjust, Save, Skip, Done, and access review.
- `Why this plan`, Quick check-in, Context adjustment, Access review, and Nutrition check-in use native sheets with explicit dismissal controls and focus return.
- `ContentUnavailableView`/`ProgressView` may implement appropriate unavailable/loading semantics while preserving last safe content.

## State behavior

- Quick check-in Save is atomic; Skip changes nothing; Edit restores current selection. Low energy, high stress, or a lot of soreness can only maintain/lower intensity.
- Adjust presents only approved fixed contexts. No symptom free text or triage.
- Feeling unwell/pain/injury/unusual fatigue suppress escalation for the local day and shows bounded stop/reduce/professional-help copy.
- Mark done is reversible locally; completion never creates a harder replacement.
- Offline retains explicitly cached content and original freshness. Loading retains the last safe view. Error/AI disabled/kill switch shows deterministic general guidance without invented causes.
- Access review is optional and never claims a read permission was denied.
- Nutrition is behavior-only, optional, editable, and has no score/training/streak/penalty effect.
- DST/time-zone change preserves one local daily record and makes original/current zones explicit.

## Motion

Use native tab/sheet/button feedback. A daypart SF Symbol may use one decorative 180–240 ms opacity/draw reveal on first appearance; it never repeats or represents health quality. Reduce Motion removes it and uses immediate replacement/system dissolve. No bounce, parallax, confetti, score celebration, pulsing readiness, blur animation, or animated health number.

