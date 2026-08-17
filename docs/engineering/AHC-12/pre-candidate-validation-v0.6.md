---
artifact_id: AHC-12-PRE-CANDIDATE-VALIDATION-v0.6
issue: AHC-12
artifact_type: engineering-validation-evidence
owner_role: coding-engineer
status: validation-in-progress
version: v0.6
created_at: 2026-08-16
updated_at: 2026-08-16
candidate_commit: null
design_version: high-fidelity-v0.2
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 pre-candidate validation v0.6

## Required command

`AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh`

## Repair log

1. First real implementation failure: Release Swift compile rejected the incorrect SwiftUI environment key `accessibilityContrast`. Smallest repair: use the platform API `colorSchemeContrast`; full command restarted.
2. First test-source failure: a heterogeneous inferred enum literal array lacked `TodayFixture` context. Smallest repair: add the explicit `[TodayFixture]` type; full command restarted.
3. First UI-automation failure: XCTest propagated a container accessibility identifier to descendants, an assertion depended on synthesized label shape, and an AX5 action was below the initial viewport. Smallest repair: target unique visible content, assert deterministic fixture addressability independently of synthesized label formatting, and verify scroll reachability using an explicit control identifier; full command restarted.
4. First UI-test compile failure after that repair: `XCUIElement` does not expose `count`. Smallest repair: count the matching `XCUIElementQuery`; full command restarted.

Final results and exact xcresult are recorded in the exact-candidate evidence after a green run and local commit.
