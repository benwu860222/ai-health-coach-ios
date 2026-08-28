# Chart suitability, prerequisites, and concrete encodings

## Decision legend

- **Chart:** appropriate only when a real multi-sample numeric dataset and interpretable axis exist.
- **Micro-visual:** compact categorical or small-history encoding that supplements complete text.
- **Text/status:** text, icon, shape, row, check state, and timestamp are clearer than a plot.
- **Do not visualize:** a graphic would fabricate precision, magnitude, causality, progress, or medical meaning.

## Exhaustive suitability matrix

| Datum | Disposition now | Concrete encoding now | History/sample/baseline/units/freshness/confidence required | Later eligibility |
|---|---|---|---|---|
| Today status headline | Text/status | Headline + semantic icon/shape | None; keep categorical and baseline-relative | Do not make a recovery gauge even later unless AHC-11 and Product explicitly approve a secondary score. |
| Baseline relation | Micro-visual candidate | Three labeled positions: below usual / usual range / above usual; one distinct marker; `Mixed` uses split/mixed glyph outside the scale | Existing approved categorical relation; exact freshness alongside; no numeric ticks | Numeric dot-and-band only after a defined personal baseline distribution, unit, window, sample threshold, and outlier rule. |
| Data sufficiency | Text/status | `Sufficient`/`Limited` text + icon | Defined categorical rule required; current fixture only | Never convert to “72% data” without a validated calculation. |
| Confidence | Text/status | Labeled Low/Moderate/High chip plus definition | AHC-11 must define coverage/freshness/agreement mapping; current only Low/Moderate fixtures | No speedometer, probability, or uncertainty interval unless calibrated numeric confidence exists. |
| Overall/per-signal freshness | Text/status | Clock + localized time/age; stale icon and `excluded` label | Source timestamp, timezone, expected cadence, stale threshold, refresh state | Timeline only if the user’s task is explicitly data-coverage inspection; not MVP. |
| Energy | Micro-visual candidate | Label + current value + three discrete shaped dots; `Not set` shown separately | No history needed for current snapshot; saved time required | Seven-day **unconnected** categorical dot strip only after explicit retention and ≥2 saved days; missing days blank. |
| Soreness | Micro-visual candidate | Same pattern; value vocabulary None/Some/A lot | Same | Same; never relabel as pain severity. |
| Stress | Micro-visual candidate | Same pattern; Low/Medium/High | Same | Same; never claim mental-health state. |
| Check-in combined | Do not visualize | Keep three variables separate | — | No composite “feeling score” without separately approved model. |
| One plan | Text/status | Verb-first title, bounds, relative effort, rationale | Current plan and freshness/rationale | No chart. A plan is a decision, not a dataset. |
| Duration range | Text/status | `20–40 min` | Unit minutes; source rule | A timer/progress view would require tracked elapsed work and an approved goal, neither present. |
| Relative intensity | Text/status | Conversational effort/talk test | Defined lifestyle copy | No zones, dial, or heart-rate prescription. |
| Completion | Text/status | Done/Undo binary state | Completion event only | No percentage/ring because the plan has no fractional progress. |
| Context | Text/status | Selected fixed choice + conservative-result copy | Choice and apply time if retained | Do not chart symptom/context frequency in MVP. |
| Sleep observation | Micro-visual candidate | Qualitative baseline strip + `Near usual` + time | Current category/freshness sufficient for nonnumeric strip | Seven-day duration line/points after authorized samples: exact hours/minutes, nightly aggregation, source handling, local-day rule, gaps, at least 4 valid nights in displayed 7 days; baseline band remains blocked until AHC-11 approves window/minimum. |
| Activity/load observation | Micro-visual candidate | Qualitative baseline strip + `Usual` + period | Current category/freshness sufficient for nonnumeric strip | Daily bars only after the measure is named (e.g. minutes or a separately validated load), unit/aggregation/source/dedup rules exist, and ≥4 valid daily bins in 7 days. Never chart undefined “load.” |
| Overnight mixed observation | Text/status | Mixed/split symbol + explicit `Mixed` and time | Component agreement state + freshness | Separate HRV-ms and resting-HR-bpm seven-day point/line charts only; ≥5 valid nights in 7 days recommended for a trend preview, gaps otherwise; no dual axis or merged recovery line. Baseline blocked on AHC-11. |
| Why signal use | Micro-visual (current) | Checkmark=used, minus=not used, caution clock=stale/excluded; text/freshness/state required | Deterministic inclusion state and reason | Preserve; never imply weight. |
| Contributor magnitude/weight | Do not visualize | None | AHC-11 inputs, signed weights, interactions, normalization, missing behavior, examples, confidence | Even after AHC-11, prefer ordered explanations; test any bars for causal/importance misreading. |
| Missing/excluded | Text/status | Named input + missing/stale/excluded reason; visible gap | Availability, source timestamp, stale/exclusion rule | In charts, leave gaps and annotate; never plot zero or connect across missing intervals. |
| Observation→recommendation | Text/status | Separate Observation and Recommendation blocks | Human-readable rule/explanation | No Sankey, causal arrows, or “X caused plan” diagram. |
| Goal identity/category | Text/status | Individual rows | Existing values | No chart. |
| Goal progress | Do not visualize | None | Approved goal-specific numerator, denominator, window, source, edit/delete semantics, missing behavior | Only for explicitly measurable goals; qualitative goals remain uncharted. |
| Goal count/overflow | Text/status | `+N more` | Integer count | No donut or capacity meter. |
| Nutrition behaviors | Text/status | Independent checkmarks + optional/no-effect boundary | Current selection | No score, streak, calorie, macro, “4 of 4,” or status relationship. |
| Limited/fail-closed states | Text/status | State label, reason, freshness, safe fallback | Explicit state machine | Never show placeholder marks resembling personal data. |
| Numeric recovery score | Do not visualize | None | Entire AHC-11 contract plus validation and Product approval | If later approved, secondary text with explanation; no prominent ring by default. |

## Encoding contracts for viable candidates

### A. Qualitative baseline strip — exploratory MVP candidate

Purpose: answer “Where is this signal relative to my usual pattern?” without pretending to know distance.

- Three equally categorical anchors, not a numeric axis: `Below usual`, `Usual range`, `Above usual`.
- A single current marker uses position + shape + explicit text. The usual range may use a bounded neutral capsule; do not add ticks, numbers, gradients, or animated travel.
- `Mixed` cannot occupy one anchor. Use a distinct branch/split symbol with the word `Mixed` and explain in Why.
- Missing/stale/excluded shows no marker. Replace the plot area with the explicit state and freshness/reason.
- VoiceOver summary example: “Sleep, near your usual range, fresh at 7:10 AM. Synthetic preview.” The micro-visual itself is redundant.
- Do not visually compare different variables on one axis: their categories have different underlying meanings.

### B. Current categorical check-in dots — exploratory MVP candidate

Purpose: answer “What did I report?” without treating ordinal responses as precise quantities.

- One row per variable with three separate shapes. Selected state uses fill + shape emphasis + value label; unselected states remain visible but subdued.
- `Not set` is text/empty state before the scale, not a fourth position or zero.
- No connected line, percentage, average, combined color, green/red moral signal, or animated “improvement.”
- Always show saved time and editability. A change may reduce/keep the plan only.

### C. Seven-day numeric sparkline — later only

Purpose: answer “How has this one measured quantity varied recently?”

- Line plus point marks for discrete nightly values; bars for daily cumulative measures. Apple notes lines communicate change over time while bars suit cumulative daily totals ([Apple HIG: Charts](https://developer.apple.com/design/human-interface-guidelines/charts)).
- Title names the measure and period; subtitle states the plain-language takeaway. Show unit, source coverage, last update, and exact selected values.
- Do not smooth the line. Do not connect across missing days. Retain real local dates and DST/timezone behavior.
- A compact chart may summarize to one VoiceOver element only if it opens a detail view; otherwise provide navigable marks, an `AXChartDescriptor`, and Audio Graph support. Critical takeaway stays outside interaction.
- Use adaptive color plus point shape/line style; support Dark Mode, Increase Contrast, Differentiate Without Color, AX5, VoiceOver, Voice Control, Switch Control, Full Keyboard Access, Reduce Motion, and RTL-safe layout.
- Sample thresholds in this review are display-quality proposals, not health-validity thresholds: ≥4/7 valid daily values for Sleep/activity preview and ≥5/7 valid nights for noisier overnight previews. AHC-11/clinical-method review must approve any baseline/trend inference.

## What can truthfully show now versus later

| Now: synthetic/AHC-11-blocked | Later: only after separate approval |
|---|---|
| Existing categorical relation, value label, freshness, availability, used/not-used state, fixed manual choices, Goal identity/category, nutrition selections, deterministic edge states. | Real per-sample/per-day values, source-aware aggregation, retained history, validated personal baseline, statistical range, numeric confidence, contribution magnitude, measurable Goal progress. |
| Qualitative baseline strip for already-declared Sleep/Activity categories; categorical check-in dots; Why checkmarks. | Sleep duration sparkline; separately charted HRV/RHR; named Activity measure; baseline band; interactive detailed charts. |
| Explicit gaps/fail-closed state; no pseudo-history. | HealthKit `HKStatisticsCollectionQuery` can partition quantity samples into intervals and compute the appropriate sum/average/min/max, but Product must define the correct statistic for each type ([Apple HealthKit](https://developer.apple.com/documentation/healthkit/executing-statistics-collection-queries)). |

## Explicitly rejected charts

1. **Recovery ring, score dial, radial gauge, battery, or traffic-light meter:** no AHC-11 algorithm; prominent precision and permission-to-exercise risk.
2. **Contributor bars/pie/donut/stack:** current checkmarks mean used, not weight; bars imply magnitude and often causality.
3. **Combined Sleep + activity + HRV + RHR dual-axis line:** incomparable units and easy spurious correlation/causal reading.
4. **Single Overnight “recovery” sparkline:** the current state is mixed; aggregation formula is absent.
5. **Historical Energy/Soreness/Stress line:** no retention and ordinal responses are not interval measurements.
6. **Plan progress ring:** no fractional tracking; only Done/Undo.
7. **Goal progress bars/rings/streaks:** no approved Today progress denominator and many goals are qualitative.
8. **Nutrition score, macro pie, behavior completion ring, or streak calendar:** outside approved behavior-only/no-penalty scope.
9. **Confidence gauge or percentage:** confidence is an uncalibrated categorical description of coverage/freshness/agreement.
10. **Freshness progress bar:** no universal “full to empty” decay function; exact timestamp/age is clearer.
11. **Calendar heatmap:** insufficient history, high density, anxiety/streak pressure, and missing-as-zero risk.
12. **Smoothed trend line/interpolated gaps:** invents values and conceals missing/stale intervals.
