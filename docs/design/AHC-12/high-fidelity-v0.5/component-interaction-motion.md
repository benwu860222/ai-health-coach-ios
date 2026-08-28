# Components, interaction, focus, and motion — v0.5

## `PersonalBaselineObservationRow`

An existing destination-aware Observation button now contains:

1. source icon and source name;
2. explicit current category or conservative state;
3. freshness text;
4. destination tab name, chevron, and full-row 44 pt minimum tap target;
5. presentation-only three-category strip for supported current categories.

The equal anchors are `Below usual / Usual range / Above usual` and `低於平常 / 平常範圍 / 高於平常`. The current category uses a diamond plus selected outline/fill and explicit label. Position communicates category only—not distance, magnitude, probability, trend, score, or contribution.

The strip has no gesture, focus, hover, menu, adjustable action, accessibility child, or deep link. One row activation opens the existing Sleep or Activity tab root. Returning to Today preserves supported in-session plan action, check-in, and scroll state. Failed routing leaves Today unchanged and announces the failure.

## State model

- current/default: one selected categorical slot and explicit freshness;
- below/above: same equal geometry, marker moves categorically without animation;
- Overnight Mixed: split-circle symbol + `Mixed/不一致` + freshness; never mapped to one scale;
- missing: no marker, no selection; `Missing` plus no-current-freshness reason;
- stale/excluded: no marker; caution icon, `Stale · excluded`, last-current freshness;
- unavailable: no marker; `Unavailable · reason unknown`; never infers permission denial;
- Increase Contrast: stronger outer and selected outlines plus unchanged text/shape;
- Differentiate Without Color: identical diamond, outline, label, and selected shape semantics without reliance on hue;
- fail-closed/ambiguous: no personal-looking strip values.

## Density and reflow

At normal sizes the Today viewport keeps plan status, check-in summary, symmetric plan actions, two 112 pt baseline Observation cards, and a 54 pt Overnight row. Goals continue below in the existing scroll and retain separate destination screens/states. At AX5, the three anchors stack in reading order; the Today viewport exposes the first Observation and a clear scroll continuation, while dedicated AX references cover both supported rows and conservative variants.

## Motion

No marker travel or strip animation. Content/state changes use the inherited native opacity/content transition only where it does not imply measured movement. Reduce Motion disables nonessential transitions; navigation uses system behavior. No confetti, streak pressure, status celebration, haptics tied to health category, or gamified reward.

## Native implementation intent

Use SwiftUI `Button` for the full row, semantic colors, `Label`, `Image(systemName:)`, and layout containers that reflow using measured available width. Render the strip within the button label and combine its accessibility into the parent. Do not create three nested buttons.
