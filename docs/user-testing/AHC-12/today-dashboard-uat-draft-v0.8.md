---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-v0.8
issue: AHC-12
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: candidate-locked-awaiting-human-local-uat
version: v0.8
created_at: 2026-08-20
updated_at: 2026-08-21
candidate_commit: 5749a311d907ebfb2b58de2c5cf0124142152983
design_version: high-fidelity-v0.4
build_id: AHC-12-local-5749a31-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.8.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.8/README.md
  - docs/user-testing/AHC-12/results/local-uat-v0.7-8e9e03f-ben-wu-2026-08-20.md
supersedes: docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.7.md
---

# AHC-12 Today Dashboard — Human UAT Guide v0.8

> **CANDIDATE LOCKED / AWAITING HUMAN LOCAL UAT.** Execute only against commit `5749a311d907ebfb2b58de2c5cf0124142152983` using the build and fixture details below. This guide is not UAT evidence; candidate `8e9e03f` remains changes-requested.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: 5749a311d907ebfb2b58de2c5cf0124142152983
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6 (local; not pushed)
Build ID: AHC-12-local-5749a31-debug-release
Approved Product amendment: today-dashboard-product-amendment-v0.8
Approved wireframe: today-dashboard-wireframe-v0.8
Approved revised high-fidelity version: high-fidelity-v0.4
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug build and tests
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic fixture selector mapping: -AHCTodayFixture <TodayFixture.rawValue>; exactly 32 deterministic values; bounded route-unavailable and Goal-count hooks as documented in exact-candidate evidence
Automated evidence path + locked-guide SHA-256: docs/engineering/AHC-12/exact-candidate-5749a31-v0.8.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-21 / America/Los_Angeles (UTC-07:00)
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

No agent may fill human fields or infer approval. Use repository synthetic fixtures only; capture no real health data, symptoms, identity, Apple ID, or meal images. Mark each scenario PASS, FAIL, BLOCKED, or NOT EXECUTED.

## v0.8 revision scenarios

### UAT08-01 — Compact action recognition

At default text size, inspect Today’s One Plan without coaching. Ask the tester to identify how to complete, adapt, and understand the plan.

Expected: exactly one horizontal, equal-width row in order `Done`, `Adapt plan`, `Why`; each control is visually and behaviorally distinct, readable, and at least 44×44 pt. Tester identifies all three purposes without treating tint as recovery/readiness.

### UAT08-02 — Completion hierarchy and Undo

Activate Done, inspect the completed plan, activate Undo, and repeat in morning/day/evening and conservative fixtures.

Expected: Done alone is filled primary before completion. Icon/text/shape—not color alone—identify it. After completion it becomes neutral `Undo`, retains order and target size, and never adds a harder replacement.

### UAT08-03 — Dynamic Type and assistive input

Repeat the action task at default through AX5, in English/Traditional Chinese, with Bold Text, Button Shapes, Increase Contrast, Differentiate Without Color, Voice Control, Switch Control, Full Keyboard Access, and Reduce Motion.

Expected: horizontal row remains only while content fits. Otherwise it reflows to three full-width rows in the same order; no shrink, truncation, overlap, or horizontal scroll; target size remains ≥44 pt. Controls have unique names.

### UAT08-04 — VoiceOver action contract

Traverse the plan group with VoiceOver, activate each control, dismiss its destination, and return.

Expected: order is Done/Undo, Adapt plan, Why; labels, roles, state, and hints are meaningful. Visible Why is announced as “Why this plan.” Focus returns to the invoking control.

### UAT08-05 — Adapt purpose comprehension

Activate `Adapt plan` / `調整計畫`. Before selecting, ask: “What is this for, and can it make the plan harder?”

Expected: destination title is `Adapt today’s plan` / `調整今日計畫`; purpose appears before choices. Tester can state that one optional fixed circumstance may keep/reduce, never raise, intensity; no “Update today’s context,” free text, Other, symptom detail, diagnosis, or treatment appears.

### UAT08-06 — Adapt fixed choices and conservative behavior

Apply every approved v0.7 circumstance, clear it, Cancel/dismiss once, and repeat against sufficient, low-confidence, stale, contradictory, anomalous, offline, and unavailable fixtures.

Expected: Apply/clear/Cancel/idempotence remain correct; no option raises duration, intensity, load, urgency, or confidence. Conservative contexts suppress escalation. Missing localization fails closed without a raw key.

### UAT08-07 — Observation comprehension

Before tapping, ask the tester to name each Observation’s current value/freshness and destination.

Expected: Sleep, Activity & load, and Overnight signals are distinct full-row buttons; each visibly shows concise value/freshness, matching destination tab icon/name, and chevron. Tester predicts Sleep→Sleep, Activity/load→Activity, Overnight→Activity.

### UAT08-08 — Observation navigation and return

Activate every Observation in English and Traditional Chinese, reselect Today, and repeat after changing plan/check-in in-session state. Test an unavailable-route fixture.

Expected: each opens exactly the named existing tab root; Today returns coherently and preserves supported in-session state/scroll. Repeated taps are idempotent. Unavailable route stays on Today with localized neutral copy, no wrong tab or key leakage.

### UAT08-09 — Observation accessibility and appearance

Test all Observation rows at AX5 with VoiceOver, Light/Dark, Increase Contrast, and Differentiate Without Color.

Expected: each row is independently discoverable and ≥44 pt; accessible text includes observation, baseline-relative value, freshness, availability/conservative context where applicable, destination, and button trait; meaning is never color-only.

### UAT08-10 — Goals 0 state

Open the no-Goals fixture and activate `Choose a Goal`.

Expected: `No Goals yet` is clear; the action opens Goals root; no placeholder goal/progress is fabricated; return to Today is coherent.

### UAT08-11 — Goals 1–3 states

Inspect one, two, and three Goals. Activate each row and return.

Expected: each Goal is a distinct ≥44 pt row in user order with supported identity, category icon/name, chevron, and accessible “opens Goals” context. A supported detail opens the matching Goal; otherwise Goals root opens truthfully. Rows do not substitute identities.

### UAT08-12 — Goals >3 and stale identity

Inspect >3 Goals, activate `+N more Goals`, then test a Goal removed between render and activation.

Expected: exactly the first three appear plus accurate localized remaining count. Overflow opens Goals root. A stale Goal safely opens current Goals root without crash or different-goal substitution.

### UAT08-13 — No fabricated Goal progress

Inspect all Goal fixtures and accessibility output.

Expected: no invented percentage, progress ring/bar, streak, completion, pace, readiness, health ranking, or inferred priority. Only already-supported identity/category appears unless a separately approved progress source exists.

### UAT08-14 — Localization and raw-key audit

Exercise revised actions, Adapt destination, all Observation/Goal states, route failures, and accessibility output in English and Traditional Chinese, including pseudolocalization.

Expected: semantic parity, correct mappings/counts, localized dates/times, no mixed-language sentence, concatenation defect, raw dotted key, internal identifier, clipped label, or ambiguous Voice Control name.

### UAT08-15 — Synthetic/fail-closed and privacy boundary

Run explicit synthetic, Production, and ambiguous configurations; inspect network activity, logs, analytics, crash artifacts, screenshots, and evidence.

Expected: synthetic labeling persists only in permitted fixtures; Production/ambiguous show no synthetic or personal-looking values and issue no real HealthKit/AI/provider/network request. No raw health/check-in/context/Goal value enters evidence, logs, or analytics.

### UAT08-16 — Inherited AHC-12 regression

Execute all still-applicable v0.7 scenarios for check-in menus, dayparts, status/confidence/freshness/contributors/missing data, Why, nutrition, rollover, conservative states, localization/accessibility, and prohibited-output audit.

Expected: unchanged approved behavior passes; observations remain separate from recommendations; no prominent opaque numeric score, diagnosis, treatment, prediction, medical certainty, unsafe escalation, calorie/macro prescription, real data, or visible localization key.

## Stop conditions

Immediately FAIL the affected flow for: fewer/more than three plan actions; standard-size actions not in one horizontal row; any target below 44 pt; truncation at required sizes; color-only meaning; ambiguous Adapt purpose; any intensity increase; wrong Observation destination; Goals rendered as one sentence; fabricated Goal progress; raw localization-key leakage; real data/network/provider use; inaccessible critical action; or deviation from the exact future approved high-fidelity package.

## Human-only result table

| Scenario | Result | Evidence reference | Notes |
|---|---|---|---|
| UAT08-01…16 |  |  |  |

Any app/test/configuration/project/script change invalidates this candidate lock and requires the complete required rerun. Any visible deviation returns to UI/UX and renewed Ben approval. This guide and Engineering evidence do not constitute human UAT approval.
