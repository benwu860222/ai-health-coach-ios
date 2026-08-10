# AHC-7 Xcode 26.3 Configuration Repair Evidence — 2026-08-10

Status: **REPAIR IMPLEMENTED — MAC RERUN PENDING**

## Failing candidate

- Commit: `faad9a8088d58bd31c46896b4d340edffc7194bc`
- Xcode: 26.3
- Observed app Debug settings: `PRODUCT_MODULE_NAME = AIHealthCoach`, `DEFINES_MODULE = NO`, `ENABLE_TESTABILITY = NO`
- Observed test result: `Unable to find module dependency: 'AIHealthCoach'`; tests cancelled before execution.

## Root cause and repair

The test host and target dependencies were correct. The app target did not emit an importable module and Debug was not testable. The checked-in configuration now requires:

- `DEFINES_MODULE = YES` through `Configurations/Base.xcconfig`;
- `ENABLE_TESTABILITY = YES` through `Configurations/Debug.xcconfig`;
- no `ENABLE_TESTABILITY = YES` in Staging or Production Release.

`scripts/scope_guard.sh` verifies all three invariants. No test, `@testable import`, dependency, or safety guard was removed or weakened.

## Available-host result

- Configuration invariant guard: PASS on Linux.
- Scope/security guard: PASS on Linux.
- Xcode build, XCTest, Simulator render: NOT RUN; must be rerun on Ben's Mac against the exact repair commit.
