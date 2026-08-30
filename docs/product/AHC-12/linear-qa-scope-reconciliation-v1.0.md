---
artifact_id: AHC-12-LINEAR-QA-SCOPE-RECONCILIATION-v1.0
issue: AHC-12
artifact_type: product-scope-reconciliation
owner_role: product-manager
status: applied
version: v1.0
created_at: 2026-08-29
updated_at: 2026-08-29
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-v0.6.md
  - docs/product/AHC-12/today-dashboard-decision-log-v0.6.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.7.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.8.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.9.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.9.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.9.md
  - docs/qa/AHC-12/results/integration-5e4fc08-candidate-2bca17f-run-1.md
---

# AHC-12 Linear QA-SCOPE-001 Reconciliation v1.0

## Outcome

Linear AHC-12 was reconciled on 2026-08-29 to the already-approved Product v0.6–v0.9 contract and the current Engineering Repair phase. The conflicting numeric recovery-score requirement was removed. Deterministic screenshot regression coverage for approved key states remains required. This is a metadata and traceability correction only; it adds no Product scope and changes no app, test, Design, Engineering, QA, UAT, release, manifest, or current-handoff artifact.

No Product Owner decision is required. Ben Wu already approved the controlling no-prominent-score Product direction through the named v0.6–v0.9 wireframe and visual gates. Adding a numeric or computed recovery output in the future remains an AHC-11 Product decision and would require the dependent Product, Design, Engineering, UAT, and QA gates.

## Evidence and controlling interpretation

- Product v0.6 AC-02 requires no prominent numeric score. Any future AHC-11 number is secondary, experimental, and requires method, confidence, freshness, contributors, and missing-input disclosure.
- Product v0.6 D-01 leads with qualitative baseline-relative status; D-12 reserves weights and thresholds to AHC-11.
- Product v0.9 explicitly excludes AHC-11/numeric score, score/gauge/ring, numeric baseline, contribution weights, and confidence/freshness gauges.
- Product v0.9 AC09-03 prohibits a score or continuous-distance cue in the qualitative personal-baseline strip; AC09-17 keeps AHC-11/numeric score absent.
- Product v0.6 AC-19 requires deterministic, screenshot-testable key states. QA Run 1 independently found that no screenshot implementation existed, so the Linear screenshot requirement remains valid and was clarified rather than removed.
- `docs/handoffs/CURRENT.md` records Engineering Repair after QA Run 1 and says a repaired candidate must complete exact validation and renewed Local UAT.

## Exact Linear state before reconciliation

Provider fetch immediately before the write returned:

| Field | Before |
|---|---|
| Issue | `AHC-12` |
| Title | `[Coding Engineer] Build Today Dashboard and Recommendations` |
| Status | `Backlog` (`backlog`) |
| Labels | `role:engineering`, `Feature` |
| Relations | No blocked-by, blocks, or related issues |
| Comments | None |
| Updated at | `2026-08-08T20:03:54.159Z` |

The description acceptance criteria required: `Show recovery score, confidence, top contributing signals, and data freshness`; separate observations and recommendations; context correction; low-confidence/missing-data states; accessibility/localization; and screenshot tests for key states.

The first clause conflicted with approved Product. The screenshot clause did not conflict.

## Applied Linear changes

1. Replaced the short stale description with an authoritative scope summary that links the repository Product v0.6–v0.9 files and QA Run 1 evidence.
2. Replaced `Show recovery score...` with a qualitative personal-baseline requirement and an explicit prohibition on a prominent numeric recovery score.
3. Preserved confidence, contributing-observation, freshness, missing/excluded-data, observation/recommendation-separation, conservative-context, accessibility, localization, and safety requirements.
4. Preserved and clarified deterministic screenshot regression coverage for approved normal, conservative/fail-closed, Dark, bilingual, and AX5 states, using synthetic fixtures only.
5. Added an explicit AHC-11 boundary: AHC-11 owns any future computed or numeric method and is related context, not a blocker for the already-approved qualitative AHC-12 v0.9 scope.
6. Changed status from `Backlog` to `In Progress` to reflect Engineering Repair.
7. Set labels to `role:engineering`, `Feature`, `risk:health-safety`, `gate:product-specified`, `gate:visual-approved`, and `gate:ready-for-dev`.
8. Did not add candidate-bound `gate:ready-for-uat`, `gate:uat-approved`, `gate:ready-for-qa`, `gate:qa-passed`, or `gate:release-approved`. QA Run 1 is FAIL and the repaired candidate will require renewed exact-candidate evidence.
9. Added AHC-11 as `relatedTo`, not `blockedBy`.
10. Added Product reconciliation comment `9344895c-e526-4477-b86d-45e28460669f` with the QA-SCOPE-001 disposition and authorization boundary.

## Exact Linear state after reconciliation

Provider re-fetch after both writes returned:

| Field | After |
|---|---|
| Issue | `AHC-12` |
| Title | `[Coding Engineer] Build Today Dashboard and Recommendations` (unchanged) |
| Status | `In Progress` (`started`) |
| Labels | `gate:visual-approved`, `gate:product-specified`, `gate:ready-for-dev`, `risk:health-safety`, `role:engineering`, `Feature` |
| Related issue | `AHC-11 — [Product Manager] Specify Explainable Recovery Score v0` |
| Candidate-bound QA/UAT/Release labels | None |
| Comment | `9344895c-e526-4477-b86d-45e28460669f` |
| Updated at | `2026-08-29T07:19:34.816Z` |

The re-fetched description states that AHC-12 v0.9 is qualitative and synthetic-only, prohibits the numeric score surfaces owned by AHC-11, retains screenshot coverage, and identifies `ENGINEERING REPAIR — QA Run 1 failed` with exact candidate and integration SHAs.

## Workflow and authorization boundary

- QA-SCOPE-001 is resolved as a Linear metadata/scope contradiction.
- QA-TEST-001 remains open for Engineering; this Product correction does not implement screenshot tests.
- QA Run 1 remains FAIL.
- Historical Local UAT PASS applies only to candidate `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`.
- A repaired candidate requires full validation and renewed manual Local UAT before another push and independent QA.
- No QA PASS, merge, TestFlight, Release, rollout, or Production authorization is claimed.

## Open decisions

None for this reconciliation. A future request to add any computed or numeric recovery output must be handled through AHC-11 and the full sequential approval workflow; it is not authorized by AHC-12 v0.9.
