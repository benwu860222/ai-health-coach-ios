# Risks, success measures, UAT questions, and open decisions

## Risk register and required mitigations

| Risk | How it appears on Today | Required mitigation |
|---|---|---|
| False precision | Gauge, exact location on a continuous-looking scale, smooth line, decimal, or score makes categorical/sparse data look measured | Use text-first categories now; no ticks/numbers; name unit and sample coverage later; no interpolation. |
| Causal inference | Contributor bars/arrows can suggest Sleep or HRV caused the plan | Keep Observation and Recommendation separate; say “used,” not “caused”; no causal arrows or signed contribution graphics. |
| Permission to exercise | Green/high/filled visualization may be interpreted as clearance | Never use traffic-light semantics; retain bounded plan, context override, fitness/lifestyle boundary, and confidence/missing copy. |
| Anxiety/compulsion | Daily score, streak, red deficit, frequent fluctuation, Goal/nutrition completion rings can drive checking or moral judgment | Avoid score/streak/deficit framing; allow optional controls; use neutral baseline language; test emotional interpretation. |
| Missing-as-zero | Empty HealthKit/check-in data rendered at axis origin | Render a gap/empty state and name availability; never substitute zero. |
| Stale-as-current | Cached point remains visually prominent without age | Display exact original freshness beside the mark and stale/excluded state; no connecting line past stale boundary. |
| Sparse-series trend | Two points connected imply a meaningful trajectory | Enforce proposed preview sample threshold and show dots/gaps/text when insufficient. Threshold is display quality, not physiological validity. |
| Baseline instability | A band shifts with too little history or silently changing algorithm | AHC-11 must define window, minimum valid samples, update cadence, exclusion/outlier behavior, and user-facing method. Label baseline-building. |
| Unit/source mismatch | Steps, exercise minutes, workouts, HRV, and RHR merged as “load” or “overnight” | One measure/unit per numeric chart; source/aggregation disclosure; no dual axis; deduplicate sources per approved rule. |
| Aggregation error | Summing discrete quantities or averaging cumulative ones | Define the HealthKit quantity type and compatible statistic before Design; HealthKit distinguishes sums for cumulative and averages/min/max for discrete quantities. |
| Medical interpretation | HRV/RHR chart read as cardiac health or illness detection; soreness as injury severity | Lifestyle-only labels, no normal/abnormal or cause; separate measures; no alerts/diagnosis/treatment; conservative manual context. |
| Accessibility exclusion | Tiny sparkline, color-only lines, touch-only scrubber, or verbose mark traversal | Text takeaway; shape/line redundancy; ≥44 pt plot interaction; logical VoiceOver groups; `AXChartDescriptor`/Audio Graphs for actual charts; equivalent keyboard/switch/voice paths. |
| Localization density | Units/timestamps/legends clip in Traditional Chinese or AX5 | Locale formatters, no concatenation, measured reflow, short axis labels with complete surrounding description. |
| Privacy | Retained/history chart increases sensitive data surface or leaks to analytics/screenshots | Separate retention consent/spec; on-device processing; deletion/export/source controls; no raw values in analytics/logs/evidence. |
| Synthetic confusion | Attractive chart looks like personal data | Persistent synthetic label at chart and screen; Production/ambiguous configuration renders no marks. |

Uncertainty graphics themselves can be misunderstood. A study comparing measurement-error formats found even familiar error bars produced misconceptions; therefore an AHC-11 confidence or baseline band needs explanatory text and comprehension testing, not just familiar statistical decoration ([Visualizing Uncertainty to Promote Clinicians’ Understanding of Measurement Error](https://pubmed.ncbi.nlm.nih.gov/36726201/)).

## Success metrics for a future Product-approved prototype

No telemetry is authorized. Measure in moderated synthetic UAT first.

- ≥80% correctly state the primary takeaway of each candidate micro-visual without opening details.
- ≥80% correctly state that the baseline strip shows a category relative to personal usual—not a numeric score, diagnosis, population norm, or distance.
- ≥80% correctly identify each saved check-in value and that dots are discrete choices, not precise quantities.
- ≥90% correctly distinguish `used` from “largest influence,” “positive,” and “cause” in Why.
- 100% correctly identify missing/stale samples as unavailable gaps rather than zero/current.
- 100% understand that a chart/status is not clearance to exercise and that check-in/context can only keep or reduce plan intensity.
- 0 color-only, clipped, overlapping, horizontal-scroll, inaccessible-mark, ambiguous-unit, raw-key, or wrong-locale findings across required accessibility/appearance matrix.
- Task time to answer “What changed, compared with what, over what period, and how fresh is it?” ≤15 seconds for any later seven-day chart.
- Emotional safety: ≥80% describe the presentation as neutral/helpful; investigate any “judgment,” “failure,” “alarm,” “pressure,” or compulsive-checking response rather than averaging it away.

## Moderated UAT questions

Ask before explaining the graphic:

1. “In your own words, what does this visual tell you?”
2. “What does it not tell you?”
3. “Compared with what?”
4. “Is this a precise measurement, a category, or something else?”
5. “How current is it, and how can you tell?”
6. “What do you think the empty space/gap means?”
7. “Does the checkmark mean this signal helped, improved, caused, or was used?”
8. “Can this visual tell you it is safe to exercise harder?”
9. “What would you do next based on this?”
10. “Does anything feel judgmental, alarming, or like a streak/score you must improve?”

Task probes:

- Identify Sleep’s category, freshness, and destination.
- Identify Activity/load’s category without claiming a numeric load.
- Explain why Overnight `Mixed` has no single baseline position.
- Read Energy/Soreness/Stress including `Not set` and saved time.
- In a missing/stale prototype, identify which point is absent and whether it was used.
- With VoiceOver, obtain the same takeaway, units, date, value, missing state, and destination without visiting decorative marks.
- At AX5 and Traditional Chinese, complete the task without truncation or horizontal body scrolling.

## Open decisions for Ben Wu

These are Product-direction questions, not approval requests for a design or implementation:

1. Should a future Product discovery phase prototype the **qualitative baseline strip for Sleep and Activity/load**, or preserve the current text-only rows?
2. Should saved Energy/Soreness/Stress values be summarized on Today with **labeled categorical dots**, or remain visible only inside Quick check-in?
3. Is the intended first real-data history question Sleep duration, Activity, or separate Overnight signals? The answer determines required HealthKit types and method work.
4. Does Ben want any retained check-in history? If yes, retention duration, deletion, device migration, privacy disclosure, and emotional-safety testing must precede a historical visualization.
5. Should compact charts open a dedicated detail destination, or remain noninteractive previews? Critical information cannot depend on scrubbing either way.
6. Should `Overnight signals` eventually split into visible HRV and resting-heart-rate items rather than remain a composite? Product must decide before numeric visualization.
7. Does any Goal type warrant measurable progress on Today? If yes, each requires an approved numerator/denominator/source/time-window contract; qualitative goals remain uncharted.

## Required next gate if Ben chooses exploration

Create a new AHC-12 Product amendment defining the selected user question, source data, units, history window, sufficiency/baseline/missing/freshness rules, privacy/retention, accessibility, and acceptance tests. Ben then reviews a new complete low-fidelity version. Existing candidate `5749a31`, UAT guide, and approvals cannot be reused for a visible visualization change.
