# Current Today data inventory and user questions

Inventory basis: approved v0.6/v0.7/v0.8 Product; approved `today-dashboard-wireframe-v0.8`; approved `high-fidelity-v0.4`; exact-candidate evidence for `5749a31`; `AppShellView.swift`, `DomainModels.swift`, and both localization files at the current workspace state. “Visible” includes VoiceOver-spoken content. All health-looking values are deterministic synthetic preview content.

## Root, status, and day state

| Current datum | Concrete values/state | User question answered | Storage/source | Visualization implication |
|---|---|---|---|---|
| Synthetic boundary | Persistent `Synthetic data` banner/preview wording | “Is this real personal data?” | Compile/config boundary | Text + icon only; never encode as a chart series. |
| Daypart | Morning/daytime/evening greeting | “Which part of my day is this view addressing?” | Fixture/local time presentation | Text only; not physiological data. |
| Overall update | `Updated 7:18 AM`; timezone variant shows PDT and EDT | “How current is this dashboard?” | Fixed localized fixture string | Clock + exact localized time; no freshness meter without thresholds. |
| Status kind | Today’s Status, limited-information labels, baseline-building, stale, disagreeing, excluded, offline, updating, unavailable | “Can Today summarize my current information?” | Deterministic fixture | Text/status. A gauge would imply continuous measurement. |
| Status headline | `Keep it steady today`, evening easy, not enough information, signals disagree, etc. | “What is the calm takeaway?” | Deterministic fixture | Headline + icon/shape. Do not chart. |
| Baseline relation | `Around your usual pattern`; limited variants | “How does this compare with my own usual pattern?” | Categorical fixture; no numeric baseline samples | Candidate qualitative marker only if category remains explicit. |
| Data sufficiency | Sufficient/limited or “missing inputs” | “Is there enough information?” | Fixture; `DataSufficiency` has only limited/sufficient | Labeled status, not percentage/ring. |
| Confidence | Moderate or Low; defined as coverage + freshness + agreement | “How much supporting data is present and coherent?” | Fixture; no numeric calibration | Text/status chip. No gauge, probability, error bar, or trend. |
| Status contributors in VoiceOver | Sleep near usual, activity/load usual, overnight mixed | “What supports the summary?” | Fixed accessibility copy | Text summary; detailed use state belongs in Why. |

## Quick check-in

| Datum | Exact domain | User question | Current lifecycle | Suitability |
|---|---|---|---|---|
| Energy | Not set, Low, Okay, High | “How energetic do I feel?” | `@State`; staged then atomically saved; no retained dates/series | Current categorical dots may supplement label. Never line/bar or numeric score. |
| Soreness | Not set, None, Some, A lot | “How sore do I feel?” | Same | Current categorical dots may supplement label; no pain scale or clinical severity. |
| Stress | Not set, Low, Medium, High | “How stressed do I feel?” | Same | Current categorical dots may supplement label; no mental-health inference. |
| Check-in status | Optional/unset; checked in at 7:20 AM; Edit | “Did I save it, and when?” | Session boolean + fixed time copy | Text/check state. |
| Conservative effect | May keep/lower plan; never unlock harder plan | “How can my check-in affect guidance?” | Product rule | Safety copy; never directional animation toward “better.” |

There is no approved daily check-in retention, no timestamp array, and no interval meaning between ordinal labels. A historical check-in chart is therefore unavailable now.

## Today’s One Plan and context

| Datum | Current values | User question | Suitability |
|---|---|---|---|
| Plan type/state | Standard, evening, completed, conservative fallback/override | “Which single plan applies?” | Text/status card. |
| Plan action | Comfortable planned session; rest/gentle mobility; comfortable activity/rest | “What should I do?” | Verb-first text; not a chart. |
| Duration bound | `20–40 min` where available | “How long?” | Text range. A progress arc is invalid because elapsed/completion quantity is not tracked. |
| Intensity | Easy conversational effort/talk test | “How hard?” | Plain relative-effort text; no heart-rate zones or numeric RPE invented. |
| Rationale | Sleep near usual; Some soreness | “Why this plan?” | One-sentence text; no causal arrow. |
| Completion | Done/Undo; completed label | “Did I mark it done?” | Binary check/status; no completion percentage. |
| Context choice | Travel, planned rest, feeling unwell, pain/injury, unusual fatigue, none | “Is there a fixed circumstance the plan should respect?” | Selected row/status; never prevalence, severity, or symptom chart. |
| Conservative effect | Keep/reduce; never increase | “What can adaptation change?” | Text boundary; no before/after magnitude without an approved plan scale. |

## Observation rows

| Datum | Current synthetic state | User question | Current route | Suitability now |
|---|---|---|---|---|
| Sleep direction | `Near usual` | “Was recent sleep near my personal pattern?” | Sleep root | Three-position qualitative baseline marker can supplement text. No duration line exists. |
| Sleep freshness | `7:10 AM`, available synthetic preview | “When was it current?” | — | Exact text + clock. |
| Activity/load direction | `Usual` / around baseline | “Was recent activity/load near my pattern?” | Activity root | Three-position qualitative baseline marker can supplement text. No approved load unit/formula. |
| Activity freshness | `Yesterday` / through yesterday | “What period does this cover?” | — | Text. |
| Overnight relation | `Mixed`; conservative contribution | “Do overnight inputs agree versus baseline?” | Activity root | Text + mixed/split icon only. A single position would erase disagreement. |
| Overnight freshness | `6:55 AM` | “When were signals current?” | — | Text. |
| Availability/route failure | Available, unavailable route, stay on Today | “Can I inspect the destination?” | Alert + unchanged tab | Status/text; no chart placeholder that resembles data. |

The names `Sleep`, `Activity & load`, and `Overnight signals` are composites, not numeric variables. Their current relation/freshness strings do not provide a sample array, units, distribution, threshold, or baseline range.

## Why this plan

| Datum | Current state | User question | Suitability |
|---|---|---|---|
| Confidence band | Moderate or Low | “How complete/current/agreeing are inputs?” | Text/status; no numeric gauge. |
| Confidence definition | Coverage + freshness + agreement; not medical accuracy/certainty | “What does confidence mean?” | Required explanatory text. |
| Sleep use | Near usual; fresh 7:10; used | “Was Sleep used, and what did it say?” | Existing checkmark + text + freshness is appropriate micro-visual. |
| Activity/load use | Around usual/used or unavailable/not used; through yesterday | Same | Checkmark or minus + text. No weight bar. |
| Overnight use | Mixed/used or stale/excluded/not used; 6:55 | Same | Checkmark or caution clock + explicit exclusion. No weight bar. |
| Check-in use | Some soreness; saved 7:20; used | Same | Checkmark + text; subjective context remains distinct. |
| Missing/excluded explanation | Activity unavailable; stale overnight excluded; access cannot be inferred | “What was not used and why?” | Plain text. |
| Observation | Signals close to usual; soreness Some | “What did the inputs show?” | Text, separated from recommendation. |
| Recommendation | Comfortable session | “What followed?” | Text; separation avoids implied causality. |
| Method boundary | Experimental fitness heuristic, not clinically validated, no AHC-11 score | “How formal is this?” | Required text; never visualized as a scientific model diagram. |

Checkmarks encode **membership/use**, not contribution magnitude, positive effect, quality, or causal importance.

## Goals

| Datum | Current Today visibility | User question | Suitability |
|---|---|---|---|
| Goal identity | Localized intent name | “Which Goal is this?” | Individual row. |
| Category | Activity, Nutrition, Sleep + icon | “Which area does it belong to?” | Text/icon. |
| Count | 0, 1–3 visible, `+N more` for overflow | “How many are shown/remaining?” | Count text; no donut. |
| User order | First three preserve order | “Which Goals did I place first?” | List order, not health rank. |
| Destination | Opens Goals/detail where supported | “Where can I manage it?” | Chevron/navigation label. |

The broader `LifestyleGoal` model contains status, tracking mode, optional target, source, `checkInCount`, and resume date. Today v0.8 does not expose these as a progress contract. No denominator, time window, completion definition, or validated relation to recovery exists. They must not be inferred into rings, bars, streaks, or percentages.

## Optional nutrition behavior check-in

| Datum | Current domain | User question | Suitability |
|---|---|---|---|
| Selected behaviors | Regular meal, Produce, Protein source, Hydration; multi-select | “Which optional behaviors did I mark today?” | Checkmarks/rows only. |
| Save/edit state | Collapsed, expanded, saved/edit | “Did I save this session selection?” | Text/status. |
| Skip/not today | No penalty | “Can I opt out?” | Text/action. |
| Boundary | No calories, macros, streak, penalty, or training effect | “What is not inferred?” | Required text. |

There is no quantity, portion, target, history, or approved nutrition quality score. Do not chart a count, completion ring, streak, macro split, or relation to status.

## Limited, missing, stale, and failure data

Current user-visible edge-state data includes: baseline building; missing inputs; last current two days ago; no score shown when contradictory; excluded unusual input/no cause inferred; user low-energy override; cached original update times; updating/prior safe state; generic error with no health detail logged; AI disabled deterministic fallback; kill switch; no recent data/access ambiguity; Production unavailable; timezone preservation; available/recent/unavailable lists.

Each answers one of four questions: “Is data available?”, “How old is it?”, “Was it used?”, and “What safe plan remains?” These require text, icons, explicit gaps, and conservative fallbacks—not interpolated marks, zero values, gray fake history, or charts behind a blur.

## Dormant/non-visible types that must not leak into visualization

- `RecoverySnapshot.score: Int` exists in the core domain model but is not consumed by Today and is blocked by AHC-11. Its presence is not authorization or evidence.
- `RecoverySnapshot.contributorKeys` is a string list, not weights.
- `DailyRecommendation` has localized title/reason/duration/intensity keys, not a numeric training-load series.
- Goal `optionalTarget` and `checkInCount` are not displayed on Today and do not establish current progress semantics.
- Synthetic fixture times and categories are demonstration content, not a dataset from which to derive trends or distributions.
