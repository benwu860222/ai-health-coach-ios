---
artifact_id: AHC-12-UAT-REPAIR-PLAN-v0.8
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-validation-complete
version: v0.8
created_at: 2026-08-21
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.8 — Engineering repair plan

## Approved basis

- Direct v0.7 Local UAT changes request: `docs/user-testing/AHC-12/results/local-uat-v0.7-8e9e03f-ben-wu-2026-08-20.md`
- Product/AC/decision amendment v0.8 and UAT draft v0.8
- Approved complete wireframe `today-dashboard-wireframe-v0.8`
- Approved complete revised visual package `high-fidelity-v0.4`, including Ben's Why-signal feedback
- Visual integrity before implementation: 285/285 screen entries and 301/301 package entries PASS

## Implementation

1. Replace v0.7 plan actions with a measured native layout: equal horizontal controls when intrinsic content fits, otherwise same-order vertical full-width controls, forced at Accessibility Dynamic Type.
2. Apply exact Done/Undo, Adapt plan, Why roles, wording, icons, shapes, accessibility names, and conservative Adapt destination copy.
3. Convert Observations to destination-explicit full-row buttons with exact tab-root mappings and a localized fail-closed unavailable route.
4. Convert Goals to individual identity/category rows with 0, 1–3, >3, overflow, and truthful Goals-root fallback behavior; fabricate no progress.
5. Convert Why contributors to individual checked used-signal rows and neutral/caution not-used rows with explicit VoiceOver state.
6. Preserve all 32 existing deterministic Today fixtures and inherited synthetic/fail-closed, safety, privacy, localization, and other-tab boundaries.

## Verification

- Add deterministic unit/UI regression coverage for mappings, keys, compact/reflow geometry, destinations, unavailable routing, Goal objects/overflow, and Why used/not-used semantics.
- Run the exact repository command on the working candidate until fully green.
- Create one scoped local candidate commit, rerun the complete command against exact HEAD, then archive exact-candidate evidence and lock only Engineering fields in the v0.8 UAT guide.

## Boundaries, migration, rollback

- No HealthKit/provider/network/AI execution, permissions, analytics, clinical claims, schema migration, or other-tab redesign.
- Migration impact: none.
- Rollback: revert the eventual scoped candidate commit and rerun the complete check; never reuse UAT/QA evidence for a changed SHA.
