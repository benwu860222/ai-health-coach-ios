---
artifact_id: AHC-7-exact-candidate-test-evidence-83f46e9-2026-08-11
issue: AHC-7
artifact_type: engineering-test-evidence
owner_role: coding-engineer
status: executed-pass
version: v1.0
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: 83f46e9a401ea68f5145146ad78aed3a9388b09f
design_version: high-fidelity-v0.5
build_id: AHC-7-83f46e9-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-165103-PDT
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: docs/engineering/AHC-7/test-evidence/v0.5-pre-candidate-mac-2026-08-11.md
related_artifacts:
  - docs/engineering/AHC-7/implementation-evidence-v5.0.md
  - docs/engineering/AHC-7/rollback-plan-v5.0.md
  - docs/user-testing/AHC-7/personal-goals-local-xcode-uat-v2.1.md
---

# AHC-7 Exact-Candidate Mac Validation — `83f46e9`

## Candidate and environment

- Branch/local candidate reference: `codex/ahc-7-v0.5-navigation-settings`
- Exact candidate commit: `83f46e9a401ea68f5145146ad78aed3a9388b09f`
- Candidate working tree before validation: clean
- Build ID: `AHC-7-83f46e9-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-165103-PDT`
- Scheme: `AIHealthCoach`
- Release configuration: clean build for `generic/platform=iOS Simulator`
- Debug configuration: clean build and XCTest for iPhone 17 Pro
- Host: macOS 15.6.1 (`24G90`)
- Xcode: 26.3 (`17C529`)
- Simulator: iPhone 17 Pro, iOS 26.3.1, arm64
- Fixture mode: `SYNTHETIC_FIXTURES`
- Deterministic selector mapping: `-AHCEdgeState none|empty|loading|error|offline|denied|stale|conflicting`
- Data: deterministic repository-owned synthetic fixtures only

## Complete exact-candidate validation

Command:

```sh
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result:

- Command exit code: `0`
- Scope guard: **PASS**
- Release clean build: **PASS** — `** BUILD SUCCEEDED **`
- Debug clean test build: **PASS**
- Unit tests: **8 passed, 0 failed**
- UI tests: **7 passed, 0 failed**
- Combined: **15 passed, 0 failed, 0 skipped, 15 executed**
- Expected failures: `0`
- Final xcodebuild result: `** TEST SUCCEEDED **`
- First real error: **none**

XCTest result bundle:

`/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.11_16-51-03--0700.xcresult`

The runtime evidence covers the exact English and Traditional Chinese destination order, Settings presentation and return from all five origins, Dark Mode conservative conflict behavior, all seven synthetic edge selectors, goal management, and fail-closed Apple Health behavior.

## Integrity and boundary checks

- Approved high-fidelity v0.5 render checksum manifest: **PASS — 80/80**.
- Complete high-fidelity v0.5 package checksum manifest: **PASS — 94/94**.
- English and Traditional Chinese localization resource syntax: **PASS**.
- Localization key parity: **PASS — 143/143 unique keys**.
- No HealthKit entitlement/query, network/provider, account/cloud, billing, analytics, notification, camera, or Production behavior was added.
- No persistence schema or migration change exists.

## UAT guide checksum relationship

- Candidate-committed Product guide v2.1 checksum before Engineering lock: `411b42d93b9fe51f3bac0c6461e44c84a8641f1ee8cd2691547cdab9345864f8`.
- Candidate-locked guide v2.1 checksum after filling only Engineering exact-candidate metadata: `c5db560c8efe343d3b85e5c1642b7975c201122145f0d9a1c507561beff6d929`.
- Locked guide path: `docs/user-testing/AHC-7/personal-goals-local-xcode-uat-v2.1.md`.
- The documentation-only lock records the exact candidate, Build ID, environment, fixture selectors, and this evidence path. It does not change any scenario, expected result, exit criterion, human metadata, result block, or attestation, and therefore does not invalidate the application/test candidate.
- The Orchestrator-owned artifact manifest must record the new locked-guide checksum; Engineering did not edit it.

## Gate boundary

This evidence establishes automated Engineering validation for the exact local application/test candidate commit. Human Local UAT remains **NOT EXECUTED**. No agent filled human execution metadata or attestation, and no UAT PASS is inferred.

GitHub push, independent QA, merge, deployment, Production, and release remain unauthorized until the required exact-candidate human and downstream gates pass.
