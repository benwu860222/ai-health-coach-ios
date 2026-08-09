---
artifact_id: AHC-7-engineering-test-local-2026-08-09-01
issue: AHC-7
artifact_type: engineering-test-evidence
owner_role: coding-engineer
status: executed
version: 1.0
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
executor: coding-engineer
executed_at: 2026-08-09
result: partial-pass-linux-safe
local_reference: AHC-7-local-worktree-2026-08-09-01
base_commit: 2a1c31e905e896fdb8e5b2e250db8fd64e2a1d29
product_archive_head: 870ae4d30b2f1defa9e0fcf2b7622093d8dfb1d1
related_artifacts:
  - docs/engineering/AHC-7/implementation-plan.md
  - docs/engineering/AHC-7/implementation-evidence-v2.0.md
---

# AHC-7 Linux-safe Test Evidence — Local Worktree 01

## Scope

This record covers only checks executable in the Linux workspace. It is not exact-commit CI, Agent QA, human UAT, or release evidence.

## Commands and results

| Check | Command | Result |
|---|---|---|
| Scope and secret boundary | `bash scripts/scope_guard.sh` | PASS |
| Shell syntax | `bash -n scripts/check.sh scripts/scope_guard.sh` | PASS |
| Asset-catalog JSON | `jq empty` over the three tracked asset JSON files | PASS |
| Localization syntax/parity | Repository Python validation over `en` and `zh-Hant` strings | PASS; equal key sets |
| Patch whitespace | `git diff --check` | PASS |
| Required macOS check | `bash scripts/check.sh` | BLOCKED after scope PASS: `xcodebuild` is unavailable on Linux |

## Pending exact-candidate evidence

The following must run on macOS 15 with Xcode 16.4 and the iOS 18.5 iPhone 16 Pro simulator:

1. Release clean test, including Production fail-closed UI assertions.
2. Debug clean test, including unit and bilingual UI/accessibility assertions.
3. Immutable CI run link and exact candidate SHA.
4. Independent QA against that exact candidate.

No PASS is claimed for AC-15 or AC-16.
