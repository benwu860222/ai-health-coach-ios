---
artifact_id: AHC-7-rollback-plan-v1.0
issue: AHC-7
artifact_type: rollback-plan
owner_role: coding-engineer
status: in-review
version: v1.0
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: v0.1
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/engineering/AHC-7/implementation-plan.md
  - docs/engineering/AHC-7/implementation-evidence-v2.0.md
---

# AHC-7 Rollback Plan

## Rollback unit

AHC-7 is a source-only synthetic scaffold. It has no database migration, server state, user account, cloud record, analytics identity, StoreKit product, entitlement, signed build, or Production deployment to reverse.

## Trigger conditions

Rollback the future candidate if any of the following occurs before merge:

- Release configuration displays synthetic recovery or health values.
- A sensitive permission, outbound request, deferred framework, credential, account, paid, chat, or release path appears.
- Fresh onboarding, five-tab navigation, localization, accessibility semantics, or Settings review return fails required checks.
- The implementation deviates from approved design v0.1 without renewed visual approval.

## Procedure

1. Stop the gate progression; do not mark ready for QA/UAT or merge.
2. Preserve failing logs without personal or health data.
3. Revert only the future AHC-7 implementation candidate commit using a normal Git revert; do not rewrite shared history.
4. Restore the last reviewed source commit while retaining immutable Product, Engineering, and QA evidence.
5. Re-run `scripts/check.sh` on the reverted exact commit before resuming work.

## Data impact

None. The scaffold uses deterministic repository fixtures and session/in-memory state only. No real user data or external state is created, migrated, or deleted.

## Verification

- Scope guard passes.
- Production fail-closed UI test passes.
- Debug unit and UI tests pass.
- Feature manifest identifies the actual replacement candidate and does not reuse invalidated QA/UAT evidence.

