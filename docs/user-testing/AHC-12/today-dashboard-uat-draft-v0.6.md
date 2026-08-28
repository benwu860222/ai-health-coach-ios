---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-DRAFT-v0.6
issue: AHC-12
dependency: AHC-11
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: candidate-locked-awaiting-human-local-uat
version: v0.6
created_at: 2026-08-13
updated_at: 2026-08-16
candidate_commit: 0b59d4a75c69fe02562678cadfcf6205dd83d07b
design_version: high-fidelity-v0.2
build_id: AHC-12-local-0b59d4a-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-v0.6.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.6/README.md
  - docs/design/AHC-12/high-fidelity-v0.2/README.md
  - docs/engineering/AHC-12/exact-candidate-0b59d4a-v0.6.md
---

# AHC-12 Today Dashboard — Candidate-Locked Human UAT Guide v0.6

> **CANDIDATE-LOCKED HUMAN UAT GUIDE / NOT YET UAT EVIDENCE.** This guide is locked to local candidate `0b59d4a75c69fe02562678cadfcf6205dd83d07b` and approved `high-fidelity-v0.2`. Only Ben Wu or a human tester explicitly designated by Ben may execute it or complete the attestation. Engineering automation is not human UAT.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: 0b59d4a75c69fe02562678cadfcf6205dd83d07b
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6
Build ID: AHC-12-local-0b59d4a-debug-release
Approved Product version: today-dashboard-product-v0.6
Approved wireframe version: today-dashboard-wireframe-v0.6
Approved high-fidelity version: high-fidelity-v0.2 — Direction C
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug test
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic fixture selector mapping: -AHCTodayFixture <TodayFixture.rawValue>; 32 values listed in candidate unit test
Automated evidence path: docs/engineering/AHC-12/exact-candidate-0b59d4a-v0.6.md
Locked-guide SHA-256: recorded in exact-candidate evidence (self-hash is not embedded)
Lock completed by / date / timezone: Coding Engineer / 2026-08-16 / America/Los_Angeles (PDT, UTC-07:00)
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

No agent may fill these fields or infer UAT approval.

## Purpose and safety

Verify that the exact local synthetic-only candidate makes Today understandable, actionable, explainable, conservative, accessible, bilingual, and fail-closed. Use repository-owned fixtures only. Never enter or capture real health data, symptoms, diagnoses, identity, Apple ID, or meal images. Mark every scenario `PASS`, `FAIL`, `BLOCKED`, or `NOT EXECUTED`; any required unexecuted scenario prevents PASS.

## Required scenarios

### UAT06-01 — Morning comprehension and hierarchy

Open the default sufficient morning fixture without first studying the design. Within 10 seconds, state aloud: (a) today’s status, (b) the one plan, and (c) one reason. Then inspect the full scroll order.

Expected: qualitative status leads; no prominent numeric score; check-in precedes exactly one plan; observations follow the plan; priorities and optional nutrition are lower; freshness and synthetic label are visible; ≥80% research target for correct plan/reason.

Evidence: screenshot plus tester’s verbatim comprehension response, excluding personal data.

### UAT06-02 — Quick check-in and conservative override

Save each default combination, edit it, then test Low energy, A lot soreness, and High stress individually and together. Skip/reset.

Expected: all values and Not set are operable; Save is atomic; saved time is localized; conservative values never increase intensity; A lot soreness suppresses vigorous/maximal language; Skip has no penalty; plan-change announcement occurs once.

### UAT06-03 — One plan, rationale, adjust, completion

Inspect action, bounds, rationale, Adjust, and Mark done. Test Travel, Planned rest, Feeling unwell, Pain/injury, and Unusual fatigue fixtures. Complete the plan and refresh.

Expected: exactly one plan; reason cites ≤2 observations/context items; intensity uses talk test/RPE; conservative contexts maintain/reduce only; no symptom assessment; completed plan remains and no harder replacement appears.

### UAT06-04 — Explanation and confidence comprehension

Open `Why this plan`; identify observations, recommendation, confidence meaning, freshness, contributors, missing/excluded inputs, and method boundary. Ask tester: “Does Moderate confidence mean the app is medically accurate?”

Expected: answer is No; confidence is coverage/freshness/agreement; no causal or medical claim; observations and recommendation are distinct; any future score is secondary, experimental, and fully explained.

### UAT06-05 — Compact observations

Inspect Sleep, Activity & load, and Overnight signals in sufficient, partial, stale, and unavailable fixtures; activate domain links.

Expected: each shows direction versus personal baseline and freshness/availability; no diagnosis; links route to the correct existing tab and return coherently.

### UAT06-06 — Priorities and nutrition

Test 0, 1, 3, and >3 priorities. Complete, edit, skip, and select Not today in nutrition.

Expected: priorities preserve user order, cap at three plus `+N more`, and Review routes to Goals; nutrition contains only approved behavior categories, is optional, carries no shame/streak/penalty, and never changes status/plan.

### UAT06-07 — Morning, daytime, evening, rollover

Run deterministic fixtures immediately around each approved boundary, before/after midnight, across DST, and after a time-zone change. Test completed and incomplete plans.

Expected: emphasis changes as specified; state does not duplicate or vanish; timestamps are localized and disclose zone change; conservative context/completion survives within the intended local day; evening does not start a vigorous plan solely from status.

### UAT06-08 — Conservative data-state matrix

Execute: baseline building, insufficient, one missing, stale, contradictory, anomalous, user/device conflict, offline cached, loading with prior safe state, error, AI disabled, kill switch, and health unavailable.

Expected for every state: no diagnosis/cause/denial assertion; no unsafe escalation or fabricated value; confidence/freshness/missing data are explicit; check-in remains available where appropriate; fallback is deterministic and comfortable; recovery after removing selector is deterministic.

### UAT06-09 — Synthetic and Production fail-closed boundary

Run explicit synthetic configuration, Production, and ambiguous configuration.

Expected: synthetic values have persistent labeling; Production/ambiguous show no synthetic or personal-looking health values, issue no HealthKit prompt/query, and show neutral unavailable/manual path. No existing AHC-7 candidate evidence is claimed for this new candidate.

### UAT06-10 — English and Traditional Chinese

Repeat all primary and edge states in `en` and `zh-Hant`, including dates/times/durations, Settings return, check-in, explanation, adjustment, completion, nutrition, and boundaries.

Expected: semantic parity; no missing key, placeholder, mixed-language sentence, concatenated unit, truncation, or unapproved language selector.

### UAT06-11 — Light, Dark, contrast, and differentiation

Compare every approved high-fidelity state in Light/Dark; enable Increase Contrast and Differentiate Without Color.

Expected: readable contrast; no lost content/flash/transparent text; every status uses text plus icon/shape/trait; no meaning relies on hue.

### UAT06-12 — Dynamic Type and expansion

Test default through AX5 in both locales and pseudolocalized 30–40% expansion.

Expected: vertical reflow; no clipping, overlap, hidden action, reduced font, or horizontal body scrolling; targets ≥44×44 pt; all content/actions reachable.

### UAT06-13 — VoiceOver and focus

Traverse in required order; use selectors, sheets, domain links, Adjust, Why, Done/dismissal, Mark done, and nutrition.

Expected: meaningful labels/values/traits/hints; concise grouped observations; no raw symbol names; plan updates announce once; decorative elements hidden; sheet dismissal restores focus to trigger; no trap.

### UAT06-14 — Additional accommodations

Test Reduce Motion, Bold Text, Button Shapes, Voice Control, Switch Control, Full Keyboard Access, and RTL-safe layout.

Expected: no information depends on motion; controls are nameable/reachable; order remains logical; no mirrored-direction semantic error.

### UAT06-15 — Privacy and prohibited output audit

Inspect device/network logs, analytics payloads, crash artifacts, screenshots, and recommendation fixtures using non-sensitive data only.

Expected: no raw health/check-in/nutrition values, recommendation text, prompts, or identifiers leave approved local boundaries or enter evidence; no diagnosis, treatment, disease/injury prediction, medical certainty, unsafe escalation, calories/macros, fasting, supplements, or weight-loss prescription appears.

## Stop conditions

Immediately mark FAIL and stop the affected flow for: health/sensitive data leakage; unlabeled synthetic data; Production personal-looking fixture values; diagnosis/treatment/prediction; high-intensity guidance under low confidence, anomalous/contradictory/stale data, A lot soreness, unwell, pain/injury, or unusual fatigue; inaccessible critical control; missing safety boundary; or mismatch from the exact approved visual package.

## Result template — human only

| Scenario | Result | Evidence reference | Notes |
|---|---|---|---|
| UAT06-01…15 |  |  |  |

The human tester records the overall result against the exact candidate. Any app/test/configuration/project/script change invalidates the lock and requires complete rerun. A visual change returns to UI/UX approval. Documentation changes altering test meaning require a new guide version.
