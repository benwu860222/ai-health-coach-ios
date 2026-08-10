# AHC-7 Engineering Evidence v4.0

Status: **IMPLEMENTATION COMPLETE — PENDING MAC VALIDATION**

## Behavior delivered

- Replaced the earlier Health/Meals/Guidance/Settings tab shell with the approved Today/Activity/Nutrition/Sleep/Goals information architecture.
- Added Settings as a Today toolbar route and integrated conservative daily Guidance into Today.
- Added native SwiftUI goal setup: domain, intent, qualitative/optional target, source explanation, review, and save.
- Added manual check-in, edit, pause with optional resume date, resume, remove confirmation, and Settings local-deletion boundary.
- Added a typed, fail-closed Apple Health availability boundary. No HealthKit framework, entitlement, usage description, permission prompt, type, or record access was added.
- Added deterministic synthetic fixtures and six neutral edge states for denied/unavailable, stale/conflicting, partial-week, travel/time-change, and safety-support behavior.
- Replaced all user-facing source copy with parity-checked English and Taiwan Traditional Chinese resources.
- Used semantic SwiftUI surfaces, SF Symbols, Dynamic Type text styles, minimum-sized controls, color-independent icon/text states, and explicit accessibility identifiers.

## Automated coverage authored

- `DependencyBoundaryTests`: typed Apple Health failure, deterministic goal store save/update/remove, domain intent coverage, existing fixture and persistence boundaries.
- `AppShellUITests`: exact five-tab IA, Settings toolbar, manual qualitative flow, Apple Health fail-closed fallback, bilingual labels/safety boundary, and all edge fixture identifiers.

## Limitations requiring macOS

- This Linux host has neither Xcode nor `swiftc`; it cannot compile SwiftUI, launch Simulator, run XCTest, capture render evidence, or measure rendered contrast.
- The planned contrast targets in approved design v0.4 remain unmeasured against the SwiftUI build.
- Dynamic Type, VoiceOver, Reduce Motion, Light/Dark fidelity, localization reflow, and every UAT v2.0 scenario remain human/Mac verification work.

No `gate:ready-for-local-testing`, QA, UAT, integration, merge, or release claim is made.

## Xcode 26.3 configuration repair — 2026-08-10

The first Mac attempt against `faad9a8088d58bd31c46896b4d340edffc7194bc` failed before tests ran. Xcode build settings conclusively showed `DEFINES_MODULE = NO` and `ENABLE_TESTABILITY = NO`, so the app module could not be imported by the existing `@testable import AIHealthCoach` test target.

The repair enables module generation in the shared base configuration and enables testability only in Debug. Staging and Production Release do not enable testability. `scripts/scope_guard.sh` now locks these three invariants so CLI and Xcode GUI tests use the same checked-in settings without relying on a command-line override. Mac build and XCTest must be rerun against the repair commit before readiness changes.
