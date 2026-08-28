# Component, interaction, focus, and motion specification

## Plan action group

At standard content sizes, render exactly three equal-width controls in one horizontal row and VoiceOver order: `Done` / `Adapt plan` / `Why` and `完成` / `調整計畫` / `原因`. Each target is ≥44×44 pt. Done is teal filled with `checkmark.circle.fill`; Adapt is blue-teal tinted/bordered with adaptation arrows; Why is neutral/bordered with `info.circle`. Completed uses neutral/bordered `Undo` / `復原` and return-arrow icon, preserving order and geometry.

Use measured fitting, not device or locale assumptions. If any label/icon/padding combination cannot fit at its intrinsic size, at Accessibility Dynamic Type, with Bold Text, or under insufficient width, switch the whole group to a three-row full-width vertical layout. Never shrink, clip, wrap one button independently, horizontally scroll, or reorder. Visible Why has accessibility label “Why this plan.”

## Adapt destination

Launcher: `Adapt plan` / `調整計畫`. Destination title: `Adapt today’s plan` / `調整今日計畫`. Purpose precedes exactly six inherited fixed choices and states one choice may keep/reduce, never increase, intensity. Apply commits; Cancel/dismiss discards; No additional context clears; repeated Apply is idempotent. No Other/free text/symptom details/diagnosis.

## Observation rows

Each full row is a button containing observation icon/identity, baseline-relative value plus freshness, matching destination tab icon/name, and trailing chevron. Exact routes: Sleep→Sleep root; Activity & load→Activity root; Overnight signals→Activity root. The whole row activates. Selecting Today returns coherently and preserves supported in-session action/check-in/scroll state. Repeated taps are idempotent. Unavailable destination remains on Today with localized neutral failure copy.

## Goal rows

Each Goal is an independent full-row button with its supported identity, category icon/name, chevron, and “opens Goals” accessibility context. Preserve user order. 0: No Goals yet + Choose a Goal. 1/2/3: that exact number of rows. >3: first three plus separate `+N more Goals` row to Goals root. Stable detail may open; unsupported or stale identity opens Goals root without substitution. Never fabricate progress, rings, streaks, completion, pace, rank, or priority.

## Why used-signal rows

Render each signal as its own rounded row with signal name, concise direction/value, and concrete freshness. Signals actually used receive the supportive teal surface/border and `checkmark.circle.fill`. Do not display repeated `Included` text. Missing, unavailable, not-set, stale, or excluded signals never receive a checkmark: neutral non-used rows use a minus-circle; stale/excluded uses a caution clock and explicit stale/excluded value. Checkmark, surface, border, value, and accessible state are redundant semantics; no method, confidence, or use decision changes.

## Focus and motion

Focus order follows visual order. Destination dismissal returns focus to the invoking action/row; tab return restores supported Today focus/scroll. Route failure focuses the neutral message then the source row. Use native sheet/tab transitions, 0.2–0.3 s restrained ease. Reduce Motion removes transforms and uses opacity/crossfade; no bounce, confetti, streak pressure, or status celebration.
