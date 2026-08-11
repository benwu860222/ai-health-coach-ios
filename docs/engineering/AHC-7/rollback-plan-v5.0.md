---
artifact_id: AHC-7-engineering-rollback-plan-v5.0
issue: AHC-7
artifact_type: engineering-rollback-plan
owner_role: coding-engineer
status: ready-pre-candidate
version: v5.0
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: null
design_version: high-fidelity-v0.5
build_id: AHC-7-v0.5-pre-candidate-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-160428-PDT
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-7 Navigation and Settings — Rollback Plan v5.0

## Before candidate commit

Do not use destructive reset or checkout commands in the shared dirty worktree. If Engineering rollback is authorized, reverse only the six Engineering-owned app/test file changes with a reviewed patch and remove only the four new v5.0 Engineering evidence files. Preserve all Product, Design, UAT, manifest, handoff, and unrelated work.

## After candidate commit

Create a normal revert of the exact local v0.5 candidate commit. Do not rewrite history. If the candidate combines multiple owners' artifacts, prepare a reviewed inverse patch limited to the Engineering-owned paths instead of reverting approved documentation unintentionally.

## Data and migration safety

- No database/schema migration exists.
- No HealthKit or external data was created or changed.
- Goal fixtures are in-memory and synthetic; rollback requires no data conversion.
- Reverting restores the historical tab shell and old selector names, so the resulting build is not eligible for v0.5 UAT and must be clearly marked historical.

## Validation after rollback

Run `git diff --check`, localization parity, scope guard, Release build, and the complete Debug test suite. Invalidate any candidate lock, UAT, QA, or release evidence attached to the reverted SHA.
