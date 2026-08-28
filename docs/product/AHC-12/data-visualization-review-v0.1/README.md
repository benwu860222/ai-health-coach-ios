---
artifact_id: AHC-12-TODAY-DATA-VISUALIZATION-REVIEW-v0.1
issue: AHC-12
dependency: AHC-11
artifact_type: exploratory-product-review
owner_role: product-manager
status: analysis-complete-no-delivery-gate-change
version: v0.1
created_at: 2026-08-21
updated_at: 2026-08-21
candidate_commit: 5749a311d907ebfb2b58de2c5cf0124142152983
design_version: high-fidelity-v0.4
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.8.md
  - docs/design/AHC-12/high-fidelity-v0.4/README.md
  - docs/engineering/AHC-12/exact-candidate-5749a31-v0.8.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.8.md
---

# AHC-12 Today data-visualization review v0.1

> **EXPLORATORY ANALYSIS ONLY.** This review changes no approved Product, wireframe, visual design, implementation, test, candidate, UAT evidence, gate, or delivery state. Exact local candidate `5749a311d907ebfb2b58de2c5cf0124142152983` remains intact and awaiting Ben Wu’s manual UAT. No visualization in this review is approved for Design or Engineering.

## Bottom line

Today should not add a conventional chart in the current synthetic-only MVP. The current model exposes mostly one-day categorical states, fixed fixture timestamps, and ephemeral manual selections—not a time series or validated numeric measure. Apple’s chart guidance says a chart should help someone analyze a dataset and that a list or table is preferable when the task is simply to provide data; it also requires a plain-language takeaway and full nonvisual access ([Apple HIG: Charting data](https://developer.apple.com/design/human-interface-guidelines/charting-data), [Apple HIG: Charts](https://developer.apple.com/design/human-interface-guidelines/charts)).

The truthful near-term opportunity is **small, redundant micro-visuals around data that already has categorical meaning**, always paired with its existing text:

1. A three-position qualitative baseline marker for Sleep and Activity/load (`below usual / usual range / above usual`) only when the displayed category already exists; never synthesize numeric distance.
2. Three compact categorical dot groups for a saved Energy/Soreness/Stress check-in, each retaining its value label and timestamp; dots are discrete choices, not a continuous gauge.
3. Preserve Why’s checked/neutral/caution signal-use rows as status encodings; do not convert them to contribution bars or weights.
4. Preserve freshness, confidence, plan, Goals, and nutrition as text/status structures.

After separately approved real HealthKit access, retention, and AHC-11 methodology, the first genuine charts worth testing are a seven-day Sleep-duration sparkline and separate seven-day HRV and resting-heart-rate sparklines. Activity/load requires its own approved measure and aggregation contract before charting. Missing samples must remain gaps; baseline bands require an approved baseline window and sufficiency rule.

## Recommendation for Designer

| Priority | Datum and user question | Suggested encoding | Delivery boundary |
|---|---|---|---|
| P0 | Daily status: “What should I take away today?” | Headline + labeled confidence/freshness status; **no gauge, ring, or score chart**. | Preserve current v0.4. |
| P1 exploratory | Sleep and Activity/load: “Where is today versus my usual pattern?” | Compact three-position qualitative baseline strip with one shaped marker; explicit category and freshness text remain primary. | Synthetic prototype only; Product/Design approval required before use. Overnight `Mixed` stays textual. |
| P1 exploratory | Saved check-in: “What did I report?” | Per-variable labeled categorical dots (three discrete positions) plus saved time; `Not set` is an empty state, not zero. | Current session only; no historical line. |
| P0 | Why: “Which inputs were used?” | Existing checkmark/minus/clock + text/shape state. | Preserve; no magnitude implied. |
| P0 | Plan: “What should I do?” | Text, bounded duration, relative effort, rationale, completion state. | Do not chart. |
| P0 | Goals and nutrition: “What did I choose?” | Individual rows/checkmarks and truthful empty states. | Do not add progress/streak charts. |
| Later | Sleep history: “How has duration varied recently?” | Seven-day line + point marks, gaps for missing, exact duration units, freshness and a text takeaway; optional baseline band only after approved baseline method. | Requires authorized HealthKit, on-device history, source/aggregation rules, and sufficient samples. |
| Later | Overnight history: “How have signals varied?” | Separate HRV-ms and resting-heart-rate-bpm seven-day charts; never dual-axis or merged “recovery” line. | Requires authorized types, validated nightly aggregation, AHC-11 baseline/missing rules. |
| Blocked | Recovery/contribution: “How recovered am I and why?” | None until AHC-11 defines inputs, weights, missing behavior, confidence, and deterministic examples. | AHC-11 is Backlog; no numeric score/weight chart. |

## Why this boundary is necessary

- The implemented Today view does not consume `RecoverySnapshot.score`; the visible method explicitly says no AHC-11 numeric score is calculated.
- Energy, Soreness, Stress, context, completion, and nutrition are SwiftUI session state. There is no approved retained daily series.
- Sleep/Activity/Overnight values and times are localized deterministic strings, not sampled numeric arrays.
- Goal names/categories exist; Today exposes no approved progress denominator. `checkInCount`, status, and optional target in the broader model are not a Today progress contract.
- HealthKit history can be absent because data does not exist, access is unavailable/denied, or access is time-limited; the UI must not claim the cause ([Apple: Authorizing access to health data](https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data), [Apple: Protecting user privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy)).
- Patient-facing visualization evidence favors explanatory context and personalized reference information, but does not justify invented thresholds. A systematic review found contextual information and personalized reference ranges can improve objective comprehension; the Fitbit sleep visualization study likewise emphasizes making sleep data understandable and actionable rather than merely decorative ([patient-facing visualization review](https://pmc.ncbi.nlm.nih.gov/articles/PMC6785326/), [Fitbit sleep visualization study](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797273/)).

## Package map

- `current-data-inventory.md` — exhaustive implemented Today datum inventory and user questions.
- `chart-suitability-matrix.md` — chart/text disposition, concrete encodings, prerequisites, sample/history rules, and rejected charts.
- `risks-uat-open-decisions.md` — false-precision, causal, anxiety, accessibility, stale/missing risks; success measures; UAT questions; Ben decisions.
- `source-register.md` — authoritative and primary-research URLs with 2026-08-21 access date and review implications.

## Scope and authority

This analysis authorizes no UI render, wireframe, design revision, Swift Charts work, HealthKit request, history retention, analytics, or implementation. Any adopted visible change starts a new Product amendment and invalidates downstream visual approval for the affected surface. Product does not approve its own direction.
