---
artifact_id: AHC-7-exact-candidate-test-evidence-7cbd091-2026-08-10
issue: AHC-7
artifact_type: engineering-test-evidence
owner_role: coding-engineer
status: executed
version: v1.0
created_at: 2026-08-10
updated_at: 2026-08-10
candidate_commit: 7cbd0915d77450f4778c2c00a972f2f4adb273b8
design_version: v0.4
build_id: AHC-7-7cbd091-Xcode26.3-iPhone17Pro-iOS26.3.1-20260810-223739-PDT
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/engineering/AHC-7/test-evidence/ui-query-repair-mac-2026-08-10.md
  - docs/user-testing/AHC-7/personal-goals-local-xcode-uat-v2.0.md
---

# AHC-7 Exact-Candidate Mac Validation — `7cbd091`

## Candidate and environment

- Branch: `ahc-7-v0.4-local-implementation`
- Candidate commit: `7cbd0915d77450f4778c2c00a972f2f4adb273b8`
- Candidate working tree before validation: clean
- Scheme: `AIHealthCoach`
- Release configuration: clean build for `generic/platform=iOS Simulator`
- Debug configuration: clean build and XCTest for iPhone 17 Pro
- Host: macOS 15.6.1
- Xcode: 26.3 (`17C529`)
- Simulator: iPhone 17 Pro, iOS 26.3.1, arm64 (`23D8133`)
- Data: deterministic repository-owned synthetic fixtures only

## Complete validation

Command:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result:

- Command exit code: `0`
- Scope and secret guard: **PASS**
- Release clean build: **PASS** — `** BUILD SUCCEEDED **`
- Debug clean test build: **PASS**
- Unit tests: **6 passed, 0 failed**
- UI tests: **5 passed, 0 failed**
- Combined: **11 passed, 0 failed, 0 skipped, 11 executed**
- Expected failures: `0`
- Final xcodebuild result: `** TEST SUCCEEDED **`
- First true error: **none**

XCTest result bundle:

`/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.10_22-37-39--0700.xcresult`

`xcresulttool get test-results summary` independently reported `result: Passed`, `totalTestCount: 11`, `passedTests: 11`, `failedTests: 0`, and `skippedTests: 0` for the named simulator/runtime.

## Gate boundary

This evidence establishes automated Engineering validation for the exact application/test candidate commit. The following handoff commit may add only documentation that references this candidate; any application, test, configuration, project, or script change requires a new candidate and complete rerun.

Human Local UAT remains **NOT EXECUTED**. Ben Wu or a human tester explicitly designated by Ben must execute the locked v2.0 guide. GitHub push, independent QA, merge, deployment, and Production remain unauthorized.
