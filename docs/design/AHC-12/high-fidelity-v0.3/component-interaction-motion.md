# Components, interaction, focus, and motion

## Compact check-in menus

Implement each Energy/Soreness/Stress source row as a native SwiftUI `Menu`-style selection control, 58 pt default height, full-row accessibility hit target. Closed row exposes label, current value, and chevron. Menu contents are fixed and ordered:

- Energy: Not set, Low, Okay, High.
- Soreness: Not set, None, Some, A lot.
- Stress: Not set, Low, Medium, High.

The selected item carries a native checkmark. Opening keeps keyboard/VoiceOver focus anchored to the source row; choosing updates staged local state and returns focus to that row with the new value announced. Dismissal leaves the prior staged value. Save commits all three atomically; Skip or sheet dismissal commits nothing. Missing/malformed optional localization suppresses only that affected menu/action and applies no change. Do not show a key, placeholder, or disabled raw-key row.

## Plan action group

Three vertically stacked, equal-width/equal-height actions: filled `Mark done` / `Undo completion`; bordered `Update today’s context`; bordered `Why this plan`. Preserve order, 44 pt height, 15 pt radius, and 6 pt gap. Completion changes only primary label/state; it does not add celebratory or streak pressure.

## Context sheet

Purpose appears before options. Exactly one fixed option is selected: Travel, Planned rest, Feeling unwell, Pain or injury, Unusual fatigue, or No additional context. No free text/Other. Apply commits; Cancel, swipe dismissal, and background dismissal do not. No additional context explicitly clears saved context. Any effect may maintain or reduce intensity, never increase it. Selection uses border + checkmark + label, not color alone.

## Goals

Use `Your Goals`, `Review Goals`, `Choose a Goal`, `No Goals yet`, and `+N more Goals`; route to the inherited Goals tab. Do not use Priority/Priorities terminology.

## Focus and motion

Logical focus: title → explanatory copy → menu/context rows in visual order → Apply/Save → Cancel/Skip. Menu popover traversal follows option order. After Apply/Save, focus moves to confirmation heading; after Cancel/dismiss, it returns to invoking source. Motion: native 0.2–0.3 s ease for presentation and selection; no bounce/confetti/health-status celebration. Reduce Motion removes transforms and uses opacity/crossfade only. Loading uses native ProgressView unless Reduce Motion, where a static updating label remains.

