---
artifact_id: AHC-12-TODAY-DASHBOARD-PRODUCT-v0.6
issue: AHC-12
dependency: AHC-11
artifact_type: product-discovery-specification
owner_role: product-manager
status: approved-product-baseline
version: v0.6
created_at: 2026-08-13
updated_at: 2026-08-14
candidate_commit: null
design_version: today-dashboard-wireframe-v0.6
build_id: null
data_classification: synthetic-only-proposed
contains_personal_data: false
approver: Ben Wu
approved_at: 2026-08-14
supersedes: null
related_artifacts:
  - docs/PRD.md
  - docs/HEALTH_SAFETY_PRIVACY.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-v0.6.md
  - docs/product/AHC-12/today-dashboard-decision-log-v0.6.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.6/README.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.6.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.6/approvals/today-dashboard-wireframe-v0.6-ben-wu-2026-08-14.md
---

# AHC-12 Today Dashboard — Product v0.6

> **PRODUCT BASELINE AND WIREFRAME APPROVED / UI/UX DESIGN IN PROGRESS / NOT READY FOR ENGINEERING.** Ben Wu approved the complete `today-dashboard-wireframe-v0.6` structure on 2026-08-14. This document does not define AHC-11's numeric algorithm, authorize real HealthKit, or alter AHC-7's exact candidate or QA evidence.


## 1. Problem and opportunity

The current synthetic Today view presents a status, one guidance card, and goals, but it does not help a person reconcile how they feel with recent signals, understand why a recommendation was chosen, or know what to do next across the day. A prominent 0–100 recovery score would add apparent precision before users understand its inputs and confidence.

The opportunity is a calm daily decision surface: **How am I doing relative to my own usual pattern, what is the one sensible next action, and what evidence or uncertainty supports it?** The product must remain useful with partial or unavailable data and must never imply diagnosis, treatment, medical certainty, or permission knowledge Apple does not expose.

## 2. Target users and jobs

Primary users are adults 18+ using iPhone, exercising roughly 2–6 times weekly, who want understandable fitness/lifestyle guidance without interpreting raw wearable data. They may have incomplete wearable coverage and may know contextual facts the app cannot observe.

Core job: “When I plan or adjust my day, help me combine how I feel, my priorities, and recent fitness signals into one conservative action I can understand and change.”

Not designed for minors, pregnancy-specific coaching, eating-disorder management, injury rehabilitation, clinical monitoring, competitive medical-grade programming, or people seeking diagnosis or treatment.

## 3. Desired outcomes

1. Users can understand their daily status without decoding an opaque number.
2. Users can add three fast subjective signals—Energy, Soreness, Stress—and see the plan adapt conservatively.
3. Users receive exactly one prioritized, bounded action with a plain-language rationale.
4. Users can inspect compact observations, contributors, freshness, missing data, and confidence.
5. The dashboard remains actionable across morning, daytime, and evening and safe under low-confidence, stale, contradictory, anomalous, offline, or unavailable states.

## 4. Research synthesis

### Authoritative health, privacy, legal, and platform evidence

| Evidence | Product implication |
|---|---|
| [Apple HealthKit privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) says permission is granular and apps cannot distinguish denied read access from no data. | Say “No recent data available,” never “You denied sleep/HRV.” Keep access review optional and neutral. |
| [Apple HealthKit HIG](https://developer.apple.com/design/human-interface-guidelines/healthkit) says requests should be contextual, minimized, and explained with system UI. | v0.6 requests no permissions. Future access belongs to a separately approved contextual flow. |
| [Apple App Review Guidelines 5.1.3](https://developer.apple.com/app-store/review/guidelines/) restrict health data advertising/mining and false health data. | No health values in analytics; no marketing use; synthetic fixtures are persistently labeled. |
| [Apple health and fitness guidance](https://developer.apple.com/health-fitness/) favors on-device processing and requires privacy disclosures. | Raw HealthKit stays on device; Production collection/transmission remains blocked pending approved policy and processors. |
| [Taiwan PDPA Articles 3, 5, 6](https://law.pdpc.gov.tw/EngLawContent.aspx?id=5&lan=E) establishes access/correction/cessation/erasure rights, purpose limitation, and special handling for health-related data. | Keep check-ins and health summaries minimized, user-editable/deletable, purpose-bound, and locally retained only under a separately approved retention implementation. Legal review remains required. |
| [CDC intensity guidance](https://www.cdc.gov/physical-activity-basics/measuring/index.html) supports relative effort and the talk test. | Describe activity using user-relative talk-test/RPE bounds, not heart-rate prescriptions or maximal effort. |
| [USDA MyPlate](https://www.myplate.gov/web/web/eat-healthy/protein-foods) supports variety rather than precision. | Optional nutrition check-in is behavior-only: regular meal, produce, protein source, hydration; no calories/macros or dosing. |

### Market pattern scan

[Oura](https://support.ouraring.com/hc/en-us/articles/360025589793-An-Introduction-to-Your-Readiness-Score) and [Garmin](https://support.garmin.com/en-US/?faq=VOFJAsiXut9K19k1qEn5W5) both expose numeric readiness/energy scores, multiple contributors, personal learning/baselines, and missing-wear implications. These patterns validate user demand for a summarized daily state and contributor transparency. v0.6 intentionally differs by leading with a qualitative baseline-relative statement and one action, preventing a score from becoming an unexplained verdict. This is a market inference, not evidence that competitor calculations are clinically validated.

## 5. Product principles

- **Action before detail:** status → check-in → one plan → observations → priorities.
- **Baseline before population:** “around/below/above your usual pattern,” never “normal/abnormal.”
- **Observation before recommendation:** label source facts separately from advice.
- **Confidence is not certainty:** High/Moderate/Low describes data coverage and agreement only.
- **User context can only make guidance equally or more conservative.** It never unlocks escalation.
- **No prominent opaque score:** v0.6 does not show a large numeric score. If AHC-11 later supplies one, it is secondary in “Why this plan,” labeled an experimental heuristic, and accompanied by inputs, baseline, freshness, missing-data behavior, and confidence.
- **One day, one manageable plan:** no feed of competing recommendations or open-ended chat.

## 6. Information architecture

```text
Today root
├── Daypart greeting + last update
├── Daily status (qualitative, baseline-relative)
├── Quick check-in: Energy / Soreness / Stress
├── Today's plan (one priority + rationale + bounds + adjust/complete)
├── Observations (Sleep / Activity-load / Overnight signals)
│   └── Why this plan (contributors, confidence, freshness, missing data)
├── Your priorities (0–3 active priorities; routes to Goals)
├── Optional nutrition behavior check-in
└── Fitness/lifestyle boundary

Modal or sheet routes
├── Edit quick check-in
├── Adjust context (travel / planned rest / unwell / pain or injury / unusual fatigue)
├── Why this plan
└── Nutrition behavior check-in
```

The inherited shell remains exactly **Today / Activity / Goals / Nutrition / Sleep**, with Settings as the trailing toolbar control. v0.6 changes Today content only.

## 7. Functional specification

### 7.1 Daily status

Headline vocabulary is neutral and baseline-relative:

- **Ready for your usual plan** — only when AHC-11 determines sufficient, current, agreeing inputs and no conservative check-in/context override.
- **Keep it steady today** — mixed/near-baseline inputs or mild subjective constraint.
- **Make today lighter** — below-usual signals, high soreness/stress, low energy, or recent-load constraint.
- **Not enough information yet** — insufficient, stale, contradictory, anomalous, unavailable, or still-building baseline.

Supporting line explains comparison and uncertainty: e.g. “Recent signals are close to your usual range; confidence is moderate.” Avoid “good/bad,” “healthy/unhealthy,” diagnosis, causal claims, or promised outcomes.

### 7.2 Quick check-in

Three equal controls, each optional and initially “Not set”:

| Item | Values | Conservative effect |
|---|---|---|
| Energy | Low / Okay / High | Low can only maintain or reduce plan intensity. |
| Soreness | None / Some / A lot | A lot suppresses vigorous/maximal guidance and prompts context review. |
| Stress | Low / Medium / High | High can only maintain or reduce plan intensity. |

One tap opens an accessible selector; Save updates all three atomically and announces that the plan was updated if it changed. Skip is always available. Values are subjective context, not diagnoses. Editing is reversible. The UI shows “Checked in [localized time]” and an Edit action.

### 7.3 One prioritized plan

Exactly one plan is visible at a time. It includes:

- action title (verb first);
- time or repetition range only where defensible;
- relative intensity using talk test or RPE, never maximum/PR/failure prompting;
- one-sentence rationale citing at most two top contributors and/or user check-in;
- `Adjust` and `Mark done` controls;
- fitness/lifestyle boundary.

Examples: “Keep your planned session comfortable,” “Take a 10–20 minute easy walk,” “Choose rest or gentle mobility,” or “Keep your evening wind-down consistent.” A completed plan remains visible as completed and does not generate a harder replacement that day.

### 7.4 Compact observations

Show three compact rows/cards with labels, direction versus personal baseline, freshness, and availability:

- **Sleep:** duration/regularity summary only as approved by AHC-11/PRD; no sleep-stage diagnosis.
- **Activity & load:** recent activity/load relative to the user’s own pattern; never rewards overtraining.
- **Overnight signals:** aggregate HRV/resting-heart-rate direction only; never “cardiac health,” illness detection, or cause.

Tapping a row routes to the existing domain tab where applicable; “Why this plan” remains the sole explanation surface. In synthetic-only builds, values are deterministic and persistently labeled synthetic. In Production/ambiguous configuration, fail closed with no example health value.

### 7.5 Confidence, contributors, freshness, missing data

“Why this plan” must include:

- confidence: High / Moderate / Low, described as coverage + freshness + agreement, not accuracy;
- overall last update and per-contributor timestamp/age;
- ordered top contributors, each stating direction vs personal baseline;
- which inputs are missing or excluded and why in neutral product language;
- distinction between observation (“Sleep was shorter than your recent pattern”) and recommendation (“Choose a lighter session”);
- AHC-11 method link/summary when approved.

No contributor may imply causation. Contradictory or anomalous inputs suppress status escalation and numerical output.

### 7.6 Priorities

Show up to three active user-chosen priorities, ordered by the user’s Goals ordering. Each appears as a short label with current/manual state. `Review priorities` routes to Goals. Zero priorities produces a neutral optional prompt. Today never creates, silently reorders, or infers a priority.

### 7.7 Optional nutrition behavior check-in

Collapsed by default below priorities. A user may select any non-quantified behavior completed today: `A regular meal`, `Produce`, `A protein source`, `Hydration`. “Not today” and Skip carry no penalty. No calorie, macro, portion, fasting, weight-loss, supplement, or medical-diet calculation. Completion does not increase recovery/readiness or unlock harder training.

### 7.8 Context correction

`Adjust` offers: Travel, Planned rest, Feeling unwell, Pain or injury, Unusual fatigue, Other/no reason. Travel and planned rest may select a conservative compatible plan. Feeling unwell, pain/injury, or unusual fatigue suppress vigorous/maximal recommendations for the rest of the local day and shows: stop or reduce activity as appropriate, and seek qualified help when concerned. The app does not evaluate symptoms, severity, urgency, or injury.

### 7.9 Morning, daytime, and evening behavior

Dayparts use device-local time and change presentation, not the underlying personal baseline:

| Daypart | Default focus | Refresh/change rules |
|---|---|---|
| Morning (04:00–11:59) | Overnight status, quick check-in, choose the day’s plan. | New current data may update observations/plan; disclose update time. Never auto-escalate after a conservative user context. |
| Daytime (12:00–17:59) | Plan progress, current check-in, recent activity/load. | New activity may maintain or reduce remaining plan. Never replace a completed plan with a harder one. |
| Evening (18:00–03:59) | Completion/reflection, gentle wind-down, optional nutrition behavior. | Do not recommend starting vigorous late activity solely from a readiness state. At local-day rollover, archive the prior daily state per approved retention and start unset check-ins. |

Travel/time-zone changes preserve the original daily record and explicitly mark a time-zone change. Do not create duplicate completion or silently reset context. Exact rollover implementation is a Design/Engineering decision after Product approval.

## 8. State matrix and edge cases

| State | Required behavior |
|---|---|
| Baseline building | “Learning your usual pattern”; no numeric score; show days/signals still needed only after AHC-11 defines them. General comfortable plan only. |
| Missing one signal | Name unavailable input neutrally, lower confidence, reweight only if AHC-11 approves; never infer denial. |
| Insufficient inputs | “Not enough information yet”; no readiness escalation; quick check-in and conservative plan remain usable. |
| Stale | Show age; exclude stale signals; prevent higher-intensity recommendation. |
| Contradictory | “Signals don’t agree”; no score; show both directions and conservative action. |
| Anomalous/outlier | Exclude/suppress affected input per AHC-11; no causal/illness claim; conservative action. |
| User/device conflict | User-reported low energy/high soreness/high stress overrides toward equal/lower intensity; explain both. |
| Offline | Keep explicitly cached on-device summary with original freshness; no fabricated refresh; manual check-in works locally. |
| Loading | Preserve last safe view with “Updating”; controls remain usable; do not blank the dashboard. |
| Error/AI unavailable/kill switch | Deterministic conservative plan only; no retry pressure or invented reason. |
| Health data unavailable | Neutral state + manual check-in; optional access review; no permission assertion. |
| Pain/injury/unwell | Suppress training escalation; display bounded stop/reduce/professional-help copy; no symptom assessment. |
| No goals | Hide priority list and offer optional “Choose a priority”; plan still works. |
| More than three goals | Show first three by user ordering and “+N more”; never auto-rank using health data. |
| Nutrition skipped | No penalty, streak loss, warning, or effect on recovery state. |
| DST/time-zone change | Localized timestamps show zone change; no duplicate/missing daily record or stale-current confusion. |
| Production/ambiguous AHC-7 config | Fail closed: neutral unavailable state and no synthetic or personal-looking values. |

## 9. Accessibility, localization, and appearance

- Native SwiftUI semantics, system text styles/colors/materials, 44×44 pt minimum targets.
- Dynamic Type through AX5: cards reflow vertically; no clipped, scaled-down, or horizontally scrolling body copy.
- VoiceOver order: title/Settings → daypart + freshness → status → check-in → plan → observations → priorities → nutrition → boundary → tabs. Group each observation with label, direction, and freshness; announce plan changes once.
- Status never relies on color. Every state has text + icon/shape + semantic trait. Charts, if Design later adds any, need a concise text summary and accessible values.
- Support Reduce Motion, Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control, Switch Control, Full Keyboard Access, and RTL-safe layout.
- Follow system Light/Dark appearance with WCAG-consistent readable contrast; no bespoke appearance selector.
- English and Traditional Chinese launch parity; locale-aware date/time/duration/number formatting; no string concatenation, mixed-language fallback, or unlocalized fixture labels. Pseudolocalize at 30–40% expansion.
- Avoid idioms such as “crush it,” moralized nutrition, shame, and gendered assumptions.

## 10. Success measures and instrumentation boundary

Targets for an approved beta, measured only with event names, coarse state bands, and no raw health values or free text:

- ≥80% of UAT participants correctly identify the one recommended action and one reason without prompting.
- ≥80% correctly explain that confidence reflects data coverage/freshness/agreement, not medical accuracy.
- ≥70% complete the three-item check-in in ≤20 seconds when asked.
- ≥60% of exposed eligible daily visits record plan completion or `Adjust`; this is directional, not a behavior-pressure KPI.
- ≥60% helpful among submitted plan feedback.
- 100% conservative fallback for missing/stale/contradictory/anomalous/low-confidence fixtures.
- 0 prohibited diagnosis/treatment/disease-prediction or unsafe escalation outputs in pre-release eval.
- 0 raw health values, check-in values, meal behaviors, prompts, recommendation text, or identifiers in analytics/logs/crash reports.
- p95 local dashboard render ≤1 second from cached synthetic/on-device summary; future remote generation remains governed by PRD p95 ≤10 seconds.
- crash-free sessions ≥99.5% after beta authorization.

Permitted event examples after separate analytics approval: `today_viewed`, `checkin_opened`, `checkin_saved` (boolean completion only), `plan_adjusted` (coarse predefined category), `plan_completed`, `why_opened`, `nutrition_checkin_completed` (boolean only), and coarse `dashboard_state` (`available/limited/unavailable`). No analytics implementation is authorized by v0.6.

## 11. Scope

- Revised Today hierarchy and annotated states.
- Qualitative baseline-relative daily status.
- Energy/Soreness/Stress check-in and conservative override contract.
- One plan, explanation, completion, and context adjustment.
- Compact Sleep, Activity/load, Overnight observations.
- Up to three priorities and optional behavior-only nutrition check-in.
- Morning/day/evening behavior.
- Synthetic fixtures and fail-closed Production contract for all named states.
- English/Traditional Chinese, Light/Dark, accessibility requirements.

## 12. Non-goals

- Defining or approving AHC-11’s calculation, weights, thresholds, validity, or numeric display.
- Real HealthKit capability, type requests, permission prompts, queries, write access, or Production personal data.
- Diagnosis, treatment, disease/injury prediction, symptom triage, medical certainty, clinical sleep interpretation.
- Adaptive maximal/PR/failure training, autonomous program changes, or exact heart-rate prescriptions.
- Calories, macros, meal photos/analysis, supplements, fasting, weight-loss prescriptions, or medical nutrition.
- Open-ended AI chat, accounts/cloud sync, social/leaderboards, notifications, subscriptions/paywall.
- Changes to Activity, Goals, Nutrition, Sleep, Settings, navigation order, AHC-7 implementation, or release state.

## 13. Dependencies and assumptions

- **AHC-11 blocking dependency:** deterministic inputs, baseline, weights, missing/stale/anomalous/contradictory behavior, confidence, explanation, and reference fixtures must be approved before Today can present computed recovery output.
- Current AHC-7 boundary remains synthetic-only; real HealthKit is a later independently approved phase.
- Existing five-tab IA, Settings-origin behavior, locales, and safety boundary remain inherited.
- Check-ins and behavior records are assumed local-only; persistence/retention/deletion require a reviewed data model and policy before implementation.
- Legal/privacy review for US/Taiwan launch and Product Owner approval of final bilingual copy remain required.
- UI/UX Design must produce separate high-fidelity renders for every in-scope state after this exact wireframe is approved.

## 14. Risks and mitigations

| Risk | Mitigation / gate |
|---|---|
| Qualitative headline still feels medically authoritative | Always say “relative to your usual pattern,” disclose confidence/freshness, retain fitness/lifestyle boundary, test comprehension. |
| User interprets confidence as accuracy | Define it inline as coverage/freshness/agreement; UAT comprehension threshold. |
| Context fields become symptom collection | Fixed non-clinical categories; no free-text symptom entry or triage; local minimization and deletion. |
| Recommendation escalation from incomplete data | Fail closed; user context only maintains/reduces intensity; fixture coverage at 100%. |
| Daypart/time-zone confusion | Visible timestamps, explicit zone-change handling, deterministic daily record identity. |
| Dashboard overload | One action, compact three-signal summary, progressive disclosure for method/detail. |
| Moralized check-ins or compulsive use | Optional, no streaks/penalties, no “bad” food/status language, no harder replacement after completion. |
| Health data leakage | Raw values remain on device; prohibited analytics/logging; processor and retention review before Production. |
| AHC-12 outruns AHC-11 | Engineering blocked until AHC-11 approved and traceability is complete. |

## 15. Rollout considerations

1. Product Owner approves the complete named low-fidelity wireframe.
2. UI/UX creates and Ben approves the complete high-fidelity state matrix.
3. Engineering implements synthetic fixtures only unless a later gate explicitly authorizes HealthKit.
4. Automated unit/snapshot/accessibility tests cover every state and both locales/appearances.
5. Ben/designated human executes the exact-candidate UAT guide; no agent may attest.
6. After exact-candidate UAT, push/QA may proceed under local-first workflow.
7. Any future Production recommendation rollout requires kill switch, monitored conservative-fallback/prohibited-output thresholds, TestFlight smoke test, rollback, and phased release. Stop rollout on any critical health-safety output, health-data leakage, or conservative-fallback regression.

## 16. Open decisions requiring Product Owner direction

1. Approve or revise the complete low-fidelity package `today-dashboard-wireframe-v0.6`.
2. Decide whether the optional nutrition behavior check-in remains on Today for MVP or is deferred to Nutrition.
3. Decide whether `Mark done` belongs in MVP or the plan is read-only initially.
4. Confirm daypart boundaries (04:00/12:00/18:00) or approve a simpler morning/evening split.
5. Confirm whether “Feeling unwell” belongs in the fixed context list; removing it reduces symptom-adjacent collection, while keeping it enables a conservative override without symptom analysis.
