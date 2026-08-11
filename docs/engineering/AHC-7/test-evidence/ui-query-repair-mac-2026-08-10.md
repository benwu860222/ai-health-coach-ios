# AHC-7 UI Query Repair — Mac Test Evidence — 2026-08-10

Status: **AUTOMATED ENGINEERING VALIDATION PASS — READY TO FIX LOCAL CANDIDATE**

## Candidate and environment

- Branch: `ahc-7-v0.4-local-implementation`
- Baseline commit: `70ae15980ed11c35d3836866bdc791f719465d79`
- Validated source state: baseline commit plus the UI-test query repair in `AIHealthCoachUITests/AppShellUITests.swift` and this evidence file
- Candidate commit: the local commit containing the two Coding Engineer-owned files; its exact SHA and post-commit rerun result are recorded in the orchestrator handoff because a commit cannot embed its own SHA
- Other worktree state: untracked `docs/handoffs/` files are owned by the delivery orchestrator and were not modified by Coding Engineer
- Host toolchain: Xcode 26.3 (`17C529`), Apple Swift 6.2.4
- Simulator: iPhone 17 Pro, iOS 26.3.1, arm64
- Data classification: repository-owned synthetic fixtures only

## Failure evidence and root cause

Baseline result bundle:

`/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.10_16-25-17--0700.xcresult`

The baseline contained 11 tests: 7 passed and 4 failed. The four failures were:

1. `testFiveDestinationIAAndSettingsToolbar` at `AppShellUITests.swift:22`
2. `testManualQualitativeGoalSetupAndManagement` at `AppShellUITests.swift:37`
3. `testTraditionalChineseNavigationAndSafetyBoundary` at `AppShellUITests.swift:66`
4. `testNeutralEdgeFixturesAreAddressable` at `AppShellUITests.swift:72`

The exported XCTest diagnostics showed that every expected accessibility identifier was present in the rendered hierarchy, but not as an `Other` element:

- `settings-screen`: `CollectionView`
- `goal-review`: propagated to `StaticText` and `Button` descendants
- `wellness-boundary`: `StaticText`
- `edge-state-healthAccessDenied`: combined `StaticText`

The common root cause was the UI tests' use of `app.otherElements[identifier]`. Native SwiftUI accessibility element types differ by container and composition, and iOS 26.3.1 correctly exposed these views as their native types. The failure was therefore an over-constrained XCTest query, not missing UI or missing accessibility identifiers.

## Minimal repair

Added one UI-test helper that searches all accessibility element types while retaining an exact identifier match:

```swift
app.descendants(matching: .any).matching(identifier: identifier).firstMatch
```

The four failing assertions now use that helper and `waitForExistence(timeout: 5)`. No app source, localization, accessibility semantics, visual layout, approved interaction, fixture, safety behavior, or production boundary changed. No test was removed, skipped, or made optional.

## Full validation command

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Command exit code: `0`

Results reported by the complete command:

- Scope and secret guard: PASS
- Release clean build, generic iOS Simulator: PASS (`** BUILD SUCCEEDED **`)
- Debug clean test build, iPhone 17 Pro / iOS 26.3.1: PASS
- Unit tests: 6 passed, 0 failed
- UI tests: 5 passed, 0 failed
- Automated tests total: 11 passed, 0 failed
- Final xcodebuild result: `** TEST SUCCEEDED **`

Passing result bundle:

`/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.10_16-35-52--0700.xcresult`

The xcodebuild console output separately reported the 6/6 unit and 5/5 UI counts. A later sandboxed `xcresulttool` summary read was denied permission to create an internal `TestReport` file; this did not affect the completed xcodebuild run, its exit code, or its emitted test counts.

`git diff --check`: PASS after the source repair and before adding this evidence file.

## Changed files owned by Coding Engineer

- `AIHealthCoachUITests/AppShellUITests.swift`
- `docs/engineering/AHC-7/test-evidence/ui-query-repair-mac-2026-08-10.md`

## Migration and rollback

- Migration impact: none; test code and documentation only
- Runtime impact: none
- Rollback: remove the identifier-query helper and restore the four prior `otherElements` assertions. This would intentionally restore the iOS 26.3.1 UI-test incompatibility and is not recommended.

## Safety and delivery gates

- Synthetic-only and Production fail-closed boundaries remain unchanged.
- No HealthKit, permission, network, AI/provider, credential, meal-photo, account, CloudKit, StoreKit, analytics, signing, or release behavior was added.
- Automated Engineering validation passes for the exact source and documentation snapshot subsequently fixed in the local candidate commit.
- Human local UAT v2.0 remains NOT EXECUTED and must be performed by Ben Wu or his explicitly designated tester against the eventual exact candidate commit/build.
- `gate:uat-approved`, GitHub push, independent QA PASS, merge, deployment, and Production release remain unauthorized.
