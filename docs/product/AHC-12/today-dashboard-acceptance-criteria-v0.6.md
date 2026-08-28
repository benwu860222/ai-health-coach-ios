---
artifact_id: AHC-12-TODAY-DASHBOARD-AC-v0.6
issue: AHC-12
artifact_type: acceptance-criteria
owner_role: product-manager
status: proposed-awaiting-wireframe-approval
version: v0.6
created_at: 2026-08-13
updated_at: 2026-08-13
approver: null
approved_at: null
---

# AHC-12 Today Dashboard — Acceptance Criteria v0.6

These criteria are testable Product requirements, not evidence of implementation or approval.

## Core hierarchy

- **AC-01:** Given the default sufficient synthetic state, Today renders in this order: daypart/freshness, qualitative status, Energy/Soreness/Stress check-in, exactly one plan, three compact observations, up to three priorities, optional nutrition behavior, safety boundary.
- **AC-02:** The primary status contains no prominent numeric score and uses baseline-relative language. Any future AHC-11 number is secondary inside `Why this plan`, labeled experimental, and never shown without method, confidence, freshness, contributors, and missing inputs.
- **AC-03:** Observations and recommendations have explicit headings and are distinguishable by text and accessibility semantics, not color alone.
- **AC-04:** Today retains the approved five-tab order and global Settings behavior; no sixth tab or Today-driven change to other roots is introduced.

## Check-in and plan

- **AC-05:** Energy, Soreness, and Stress each support all specified values, `Not set`, Skip, atomic Save, Edit, and localized saved time.
- **AC-06:** Saving Low energy, A lot of soreness, or High stress never increases plan intensity; “A lot” soreness suppresses vigorous/maximal guidance.
- **AC-07:** Exactly one plan includes action, defensible duration/repetition if applicable, relative intensity, one reason citing ≤2 contributors/context inputs, Adjust, and optional Mark done.
- **AC-08:** Marking a plan done preserves it as completed and never generates a harder replacement that local day.
- **AC-09:** Adjust supports the fixed context categories. Travel/planned rest produce equal-or-more-conservative guidance. Feeling unwell, pain/injury, or unusual fatigue suppress training escalation without assessing symptoms or urgency.

## Explainability and signals

- **AC-10:** Sleep, Activity & load, and Overnight signals each show label, direction versus personal baseline, availability, and localized freshness in the default fixture.
- **AC-11:** `Why this plan` shows confidence, overall/per-input freshness, ordered contributors, missing/excluded inputs, observation/recommendation separation, and approved AHC-11 method disclosure.
- **AC-12:** Confidence is described as data coverage, freshness, and agreement; it is never called medical accuracy, certainty, validation, or prediction.
- **AC-13:** The interface makes no causal inference from HRV, resting heart rate, sleep, stress, soreness, or activity.

## Priorities and nutrition

- **AC-14:** Today displays 0–3 priorities in user order. More than three shows `+N more`; health data never auto-orders them; Review routes to Goals.
- **AC-15:** Nutrition check-in is optional, behavior-only, multi-select, editable, and includes Skip/Not today without penalty. It contains no calorie, macro, portion, fasting, supplement, or weight-loss prescription and does not alter recovery status.

## Daypart and time

- **AC-16:** Morning prioritizes overnight summary/check-in/plan; daytime prioritizes progress/recent load; evening prioritizes completion/wind-down/optional nutrition, using the approved local-time boundaries.
- **AC-17:** New daytime inputs may maintain or reduce the plan, never silently increase it after conservative user context or completion.
- **AC-18:** DST/time-zone fixtures preserve one daily record, display the zone/freshness change, and do not duplicate completion or reset check-ins unexpectedly.

## Conservative states

- **AC-19:** Baseline-building, insufficient, missing, stale, contradictory, anomalous, user/device-conflict, offline, loading, error, AI-disabled/kill-switch, health-unavailable, no-priority, and Production-fail-closed fixtures are deterministic and screenshot-testable.
- **AC-20:** Insufficient/stale/contradictory/anomalous/low-confidence states never show an escalatory plan or personal-looking fixture value in Production/ambiguous configuration.
- **AC-21:** Missing read data is described neutrally; the app never asserts a specific HealthKit read permission was denied.
- **AC-22:** Loading preserves the last safe dashboard; offline preserves only explicitly cached on-device content with original freshness; error/kill-switch uses deterministic safe guidance without fabricated causes.
- **AC-23:** Every recommendation remains fitness/lifestyle-only and contains no diagnosis, treatment, disease/injury prediction, medical certainty, maximal/PR/failure escalation, or precise nutritional prescription.

## Privacy and configuration

- **AC-24:** Until later approval, every health-like value is deterministic synthetic data with persistent labeling; Production and ambiguous builds show neutral unavailable state and request no HealthKit access.
- **AC-25:** Raw health values, subjective check-in selections, nutrition behaviors, recommendation text, prompts, and personal identifiers do not enter logs, analytics, crash reports, screenshots, GitHub, Linear, or UAT artifacts.
- **AC-26:** Check-in/context/nutrition persistence cannot ship until retention, deletion, export/correction, and local protection behavior are approved and testable.

## Accessibility, localization, appearance

- **AC-27:** English and Traditional Chinese contain equivalent complete copy with locale-aware times/dates/durations; no placeholder, missing key, mixed-language sentence, or string-concatenated unit appears.
- **AC-28:** Light/Dark and Increase Contrast preserve readable semantic contrast; status meaning uses text plus icon/shape and never hue alone.
- **AC-29:** At every Dynamic Type category through AX5, content reflows with no clipped/overlapping/hidden text or forced horizontal body scrolling; all actions remain reachable and targets are ≥44×44 pt.
- **AC-30:** VoiceOver follows the specified order, exposes headings/values/hints/selected states, groups compact observation meaning, announces a plan update once, and restores focus after sheets.
- **AC-31:** Reduce Motion removes bespoke motion without information loss. Voice Control, Switch Control, Full Keyboard Access, Bold Text, Button Shapes, Differentiate Without Color, and RTL-safe layout remain operable.

## Gate criteria

- **AC-32:** AHC-11’s deterministic method and normal/missing/stale/contradictory/anomalous reference examples are approved and traceable before Engineering implements computed recovery output.
- **AC-33:** Ben Wu explicitly approves the complete named low-fidelity `today-dashboard-wireframe-v0.6`; silence or partial feedback is not approval.
- **AC-34:** UI/UX produces separate high-fidelity renders for every in-scope state and Ben explicitly approves that named package before Engineering.
- **AC-35:** No push occurs before exact-candidate local UAT PASS; no agent fills the human attestation or self-approves Product, wireframe, visual design, UAT, QA, or release.

