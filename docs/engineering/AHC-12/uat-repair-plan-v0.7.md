---
artifact_id: AHC-12-UAT-REPAIR-PLAN-v0.7
issue: AHC-12
artifact_type: engineering-implementation-plan
owner_role: coding-engineer
status: implemented-and-validated-awaiting-exact-candidate
version: v0.7
created_at: 2026-08-18
updated_at: 2026-08-18
candidate_commit: null
design_version: high-fidelity-v0.3
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 v0.7 UAT repair implementation plan

## Authorized input

- Direct changes-requested evidence: `docs/user-testing/AHC-12/results/local-uat-v0.6-0b59d4a-ben-wu-2026-08-17.md`.
- Approved Product amendment and acceptance criteria: v0.7.
- Approved low-fidelity package: `today-dashboard-wireframe-v0.7`.
- Approved visual package: `high-fidelity-v0.3`, Direction C.

## Implementation

1. Replace inline check-in pickers with three compact native SwiftUI `Menu` rows whose local staged values commit atomically only on Save.
2. Use one vertically stacked full-width plan action component across sufficient and limited roots: filled completion/Undo plus matching bordered context and explanation actions.
3. Replace Adjust with a purpose-first, fixed-choice, session-local context sheet. Apply may keep/reduce only; Cancel/dismiss does not mutate; No additional context clears.
4. Rename Today priorities language and fixture selectors to Goals while retaining the existing Goals-tab route.
5. Resolve dynamic optional/localized content through a fail-closed boundary and cover English/Traditional Chinese parity, required keys, visible/VoiceOver key leakage, fixed choices, and workflows.

## Boundaries

No real HealthKit, provider/AI, network, permissions, analytics, clinical interpretation, free text, persistence, other-tab redesign, or production-looking fixture data. Preserve all 32 deterministic states and prior safety/accessibility behavior.

## Verification and rollback

Run the repository command exactly against the working implementation and again against the immutable local candidate. Rollback is a single revert of the future repair candidate; no schema, entitlement, permission, or retained-data cleanup is required.

Pre-candidate validation passed Release, Debug, 13 unit tests, and 15 UI tests on the required iPhone 17 Pro / iOS 26.3.1 destination.
