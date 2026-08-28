# Concept comparison

| View | Glance comprehension | Data truthfulness | Density | Accessibility | Prerequisites | Main risk |
|---|---|---|---|---|---|---|
| No-chart control | Clear identity/value/destination; slower relative-position scan | Highest | Lowest | Already strong | None | Misses visual “relative to usual” cue |
| A — three-position baseline strip | Strong for categorical personal-baseline position | Strong if text remains primary and distance is never inferred | Moderate | Simple summary; three anchors reflow at AX5 | Existing category + freshness | Users may read position as numeric distance or population norm |
| B — discrete check-in dots | Quick current-choice recognition | Strong for current saved ordinal state | Moderate/high | Each row has full text summary | Saved values/time; no history needed | Looks interactive; duplicates label; moral/continuous reading |
| A+B | Most visual information | Individually truthful | Highest | Longer traversal and viewport | A and B prerequisites | Crowding; distracts from the plan |
| C — seven-day Sleep | Strong historical question | Not currently supportable | Moderate | Needs AXChartDescriptor/Audio Graph/detail access | HealthKit purpose/read, retained numeric history, aggregation/source/local-day rules, ≥4/7 values; AHC-11 for baseline band | False authority if mistaken for current data |

## Encoding boundaries

- A: three equally categorical positions—Below, Usual, Above—with one shape marker and explicit value/freshness. No ticks, gradients, animation, or numeric distance. Missing/stale removes the marker. Overnight Mixed remains a text/split-symbol card.
- B: three separate dots per variable with fill/ring/label selection. Not set is a separate empty state, never a fourth dot or zero. No line, history, average, or combined score.
- C: one measure/unit only, point-marked unsmoothed line, missing samples as gaps. No baseline band until method approval; no combined HRV/RHR or dual axis.

## Assumptions and open Ben decisions

Assumptions: current categories and timestamps are synthetic deterministic strings; check-in is session state; no approved history or numeric baseline exists; Overnight Mixed cannot truthfully occupy one axis position.

Decisions:

1. Does A improve comprehension enough to justify a Product amendment and new wireframe?
2. Is recalling saved check-in values a real Today task, or should B remain inside Quick check-in?
3. If a later history discovery begins, is the first question Sleep duration, a named Activity measure, HRV, or resting heart rate?
4. Should Overnight eventually split into HRV and RHR objects? Until Product decides, it remains Mixed text.

