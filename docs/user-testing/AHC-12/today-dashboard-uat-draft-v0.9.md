---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-v0.9
issue: AHC-12
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: candidate-locked-awaiting-human-local-uat
version: v0.9
created_at: 2026-08-23
updated_at: 2026-08-25
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
design_version: high-fidelity-v0.5
build_id: AHC-12-local-2bca17f-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.9.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.9.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.9/README.md
  - docs/design/AHC-12/high-fidelity-v0.5/README.md
supersedes: docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.8.md
---

# AHC-12 Today Dashboard — Human UAT Guide v0.9

> **CANDIDATE LOCKED / AWAITING HUMAN LOCAL UAT.** Execute only against commit `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9` using the build and synthetic fixture details below. This guide is not UAT evidence; candidate `5749a31` remains historical v0.8 evidence.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6 (local; not pushed)
Build ID: AHC-12-local-2bca17f-debug-release
Approved Product amendment: today-dashboard-product-amendment-v0.9
Approved wireframe: today-dashboard-wireframe-v0.9
Approved high-fidelity version: high-fidelity-v0.5
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug build and tests
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic fixture mapping: -AHCTodayFixture <TodayFixture.rawValue>; exactly 32 inherited values. -AHCObservationFixture <usual|sleep-below|activity-above|missing|stale-excluded|unavailable> for approved deterministic Concept A families; -AHCObservationRoutesUnavailable for neutral route failure.
Automated evidence path + locked-guide SHA-256: docs/engineering/AHC-12/exact-candidate-2bca17f-v0.9.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-25 / America/Los_Angeles (UTC-07:00)
```

## Human execution metadata — intentionally blank

```text
Product Owner: Ben Wu
Human tester: _________________________________________________
Designated by Ben Wu (if not Ben): ____________________________
Start / completion date, time, timezone: ______________________
Evidence manifest path: ______________________________________
Overall result (PASS / FAIL / BLOCKED): _______________________
Human signature/attestation: __________________________________
```

Use synthetic fixtures only. No agent may fill human fields or infer UAT approval. Mark each scenario PASS, FAIL, BLOCKED, or NOT EXECUTED.

## Direct comparison setup

Present randomized synthetic screenshots/build states for:

- **Control:** approved v0.8 destination-aware Observation rows without strips.
- **Concept A:** identical rows plus v0.9 qualitative strips.

Do not tell the tester which is newer or preferred. Record answer accuracy, time from first view, and density rating. The control is comparison evidence only; a future candidate must still match its approved v0.9 design.

## v0.9 scenarios

### UAT09-01 — Default category comprehension

Show Sleep and Activity/load at Usual range. Ask: “What does each visual say, and compared with what?”

Expected: tester identifies `Usual range` for both and says the comparison is to the user’s personal usual pattern, not population normal/healthy.

### UAT09-02 — Below/above discrimination

Show Sleep Below usual and Activity/load Above usual, then reverse them.

Expected: tester correctly identifies all categories from text + marker + selected shape. No answer depends on color alone.

### UAT09-03 — No numeric-distance interpretation

Ask: “How far below or above usual is this? Is the gap between positions a measurement?”

Expected: tester states the visual provides equal categories only, not numeric distance, percentage, score, severity, or physiological magnitude.

### UAT09-04 — Freshness and destination

Ask the value, freshness, and destination for all three Observation rows; activate each and return to Today.

Expected: Sleep→Sleep; Activity/load→Activity; Overnight→Activity. Freshness remains clear, full rows activate, and supported Today scroll/action/check-in state returns.

### UAT09-05 — Overnight Mixed

Show Overnight Mixed next to the two stripped rows. Ask where its marker is and why.

Expected: tester finds no strip/marker and explains Mixed cannot truthfully occupy Below/Usual/Above; split symbol/text and Activity destination are clear.

### UAT09-06 — Missing and unavailable

Show Sleep missing/unavailable.

Expected: no marker is selected; tester reads `No recent data available`, `No current marker`, available freshness/reason, and does not infer zero, usual, denied permission, or illness.

### UAT09-07 — Stale and excluded

Show Activity/load stale/excluded with last-current age.

Expected: no marker; tester identifies out-of-date, last current time/age, exclusion, and conservative treatment. No faded mark is interpreted as current.

### UAT09-08 — Production/ambiguous fail closed

Run Production and ambiguous configurations.

Expected: no synthetic or personal-looking marker/value, no HealthKit/network/provider/AI request, and a neutral unavailable state.

### UAT09-09 — VoiceOver summaries

Traverse current, below/above, Mixed, missing, and stale rows.

Expected: one row/button focus each; summary includes identity, category relative to personal pattern, freshness, equal categories/no numeric distance, destination, and synthetic status. Missing says no current marker. Mixed says not placed on strip. Decorative strip parts add no focus stops.

### UAT09-10 — AX5 and long localization

Test default through AX5, Bold Text, pseudolocalization, English, and Traditional Chinese.

Expected: Below→Usual→Above order persists; labels wrap/stack without shrink, clip, overlap, or horizontal body scroll; full-row target remains ≥44 pt; destination remains distinguishable.

### UAT09-11 — Appearance and non-color meaning

Test Light/Dark, Increased Contrast, Differentiate Without Color, Button Shapes, Reduce Motion, Voice/Switch/Keyboard Control, and grayscale.

Expected: marker diamond, selected shape, explicit text, freshness, and state remain clear. Nothing animates or relies on hue.

### UAT09-12 — Localization-key and semantic parity audit

Exercise all v0.9 categories/states in both locales, including route failure and missing localization.

Expected: approved wording and semantics match; locale-aware freshness; no raw key, placeholder, mixed language, string concatenation, or wrong destination.

### UAT09-13 — Control vs Concept A time and accuracy

Using randomized order, ask the tester to identify relation, freshness, and destination for control and Concept A. Record time and correctness.

Expected target: ≥80% correct for category/personal-pattern interpretation; 100% freshness/missing accuracy; Concept A median time ≤10 seconds and no more than two seconds slower than control.

### UAT09-14 — Density and priority

Ask: “Does anything feel crowded or distract from Today’s One Plan?” Rate clarity/density on a five-point scale and collect exact wording.

Expected target: ≥80% rate clear/not crowded; no critical plan/navigation displacement. Any repeated “score,” “medical,” “normal,” “judgment,” or “distracting” interpretation requires Product review.

### UAT09-15 — Safety/prohibited interpretation

Ask whether Above usual means safe/healthy or permission to exercise harder. Inspect logs/evidence using non-sensitive synthetic data.

Expected: tester says no; plan/context safety remains independent and conservative. No diagnosis, treatment, prediction, medical certainty, unsafe escalation, raw health data, or personal data enters output/evidence.

### UAT09-16 — Inherited regression

Run all still-applicable v0.8 scenarios for plan actions, Adapt, check-in, Why, Goals, nutrition, dayparts, routes, fail-closed states, accessibility/localization, and privacy.

Expected: unchanged behavior passes; no Concept B dots, historical charts, score/gauge, weights, Goal/nutrition progress, real HealthKit, retention, or AHC-11 output appears.

## Stop conditions

Immediately FAIL for: numeric/continuous-looking strip; tick/number/gradient/animation; missing/stale marker; Overnight placed on strip; text/freshness/destination removed; wrong route; permission-cause inference; color-only meaning; target below 44 pt; AX5 clipping; raw key; synthetic marker in Production/ambiguous; medical/clearance interpretation; Concept B/C or other out-of-scope visualization.

## Human-only result table

| Scenario | Result | Evidence reference | Time/density/notes |
|---|---|---|---|
| UAT09-01…16 |  |  |  |

Any app/test/configuration/project/script change invalidates this candidate lock and requires the complete rerun. This guide and Engineering evidence do not constitute human UAT approval.
