---
artifact_id: AHC-12-IMPLEMENTATION-PLAN-v0.9
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-validation-complete
version: v0.9
created_at: 2026-08-25
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.9 — Engineering implementation plan

## Approved basis

- Product, acceptance criteria, and decision amendment v0.9, preserving v0.6–v0.8 invariants.
- Ben-approved complete `today-dashboard-wireframe-v0.9` Concept A package.
- Ben-approved complete `high-fidelity-v0.5` package and Engineering handoff.
- Approved design integrity before implementation: 339/339 image entries and 15/15 durable package entries PASS.

## Implementation

1. Add a deterministic categorical Observation presentation model with Below usual, Usual range, and Above usual, plus fail-closed missing, stale/excluded, unavailable, and Overnight Mixed states.
2. Render three equal, noninteractive native SwiftUI category slots for supported Sleep and Activity & load values; selected state uses explicit text, filled diamond, and selected container shape.
3. Remove every category marker for missing, stale/excluded, unavailable, and Production-ambiguous states; retain explicit state/reason/freshness semantics. Keep Overnight Mixed outside the strip with split symbol and explicit no-strip accessibility meaning.
4. Preserve exact Observation routes, supported Today return state, one full-row accessibility target, bilingual semantics, Dark/contrast/non-color meaning, AX5 order/reflow, 32 inherited Today fixtures, and all synthetic/fail-closed/privacy boundaries.

## Verification

- Add deterministic unit coverage for category order, fixture/state mapping, selected-marker eligibility, Overnight exclusion, route stability, and locale keys.
- Add UI coverage for default and Below/Above semantics, missing/stale/unavailable no-marker semantics, Overnight Mixed, exact navigation/return, English/Traditional Chinese, one-row accessibility grouping, and AX5 behavior.
- Run the exact complete repository command until green, create one scoped local-only candidate commit, rerun the complete command against exact HEAD, archive evidence, and lock only Engineering fields in the v0.9 UAT guide.

## Boundaries, migration, and rollback

- No HealthKit, history/retention, AHC-11 score, provider/network/AI execution, permissions, analytics, persistence schema, Concept B/C, or Goal/nutrition visualization.
- Migration impact: none.
- Rollback: revert only the eventual scoped v0.9 candidate commit and rerun Release, Debug, unit, UI, scope, localization, and documentation checks. Never reuse UAT or QA evidence for a changed SHA.
