# Data, implementation, and source boundary

Current support verified from repository models/UI:

- Sleep/Activity/Overnight expose categorical localized detail and freshness, not numeric arrays.
- Energy, Soreness, Stress are optional ordinal session selections with fixed vocabularies.
- No approved retained check-in series, numeric Activity/load measure, numeric Today recovery output, Goal progress denominator, or chart dataset exists.

Concept A could be constructed from the already-declared category plus freshness, but still requires a Product amendment defining category mapping, missing/stale behavior, copy, and UAT. Concept B requires an explicit Product decision to expose saved check-in summary on Today. Concept C additionally requires approved HealthKit purpose/read authorization, minimized on-device retention, source-aware nightly aggregation/deduplication, local-day/DST behavior, missing rules, units, minimum samples, and AHC-11 methodology before any baseline band.

Source citations are not duplicated here. Authoritative Apple, HealthKit, accessibility, and research citations with access dates are archived in `docs/product/AHC-12/data-visualization-review-v0.1/source-register.md`; this concept package adopts that register.

Explicit exclusions: recovery ring/gauge; contribution/weight bars; combined Overnight or dual-axis charts; Goal/nutrition progress or streaks; confidence/freshness gauges; interpolated gaps; medical/diagnostic framing.

