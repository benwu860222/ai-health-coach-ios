# AHC-7 — SwiftUI Scaffold User Testing Guide

## Metadata

- Linear issue: [AHC-7](https://linear.app/benwu-workspace/issue/AHC-7/coding-engineer-scaffold-swiftui-architecture-synthetic-fixtures-and)
- Guide version: Draft v0.1
- Approved design version: AHC-7 design v0.1 — approved by Ben Wu on 2026-08-09
- Build or TestFlight version: TBD — no human-testable signed build is linked yet
- Commit SHA: TBD — must match the final UAT build
- Product owner: Ben Wu
- Designated tester: Ben Wu by default, or a human he explicitly designates
- Test date: TBD

This draft may guide planning but is not executable UAT evidence until the design version, build, and commit fields are locked together.

## Purpose and user value

Confirm that the synthetic-only iOS foundation communicates its boundaries clearly, supports the approved navigation in Traditional Chinese and English, works with accessibility settings, and never suggests that fixture data belongs to the tester.

## Scope

- Onboarding, Today, Health, Meals, Guidance, and Settings boundaries
- Deterministic synthetic preview content in a non-Production build
- Neutral unavailable states in the Production configuration
- Traditional Chinese and English localization
- VoiceOver, Dynamic Type, Reduce Motion, and color-independent meaning
- No account, cloud, permissions, outbound app request, or paid-feature flow

## Non-goals

- Real HealthKit authorization or data
- Camera, Photos Picker, or user meal-photo storage
- AI or backend processing
- Open-ended chat
- StoreKit, subscription, premium, trial, purchase, or restore
- Account, CloudKit, analytics, signing, TestFlight submission, or Production deployment

## Preconditions

- Required device and OS: iPhone running the supported iOS version recorded with the UAT build
- Installation: use only the TestFlight or signed artifact linked in Metadata
- Account: none
- Permissions: the app must not request Health, camera, photo-library, notification, or tracking permission
- Test data: synthetic fixtures supplied by the build only; do not enter real health or meal information
- Network: test once online and once in Airplane Mode
- Feature flags: record the build configuration; Debug/Staging may show labeled fixtures, Production must fail closed

## Privacy and safety instructions

- Do not use real health records or meal photos in this scaffold test.
- Do not attach screenshots containing unrelated notifications, names, Apple IDs, or personal information.
- The app must label synthetic content and state that wellness information is not medical advice.
- Stop and report a blocking defect if the app requests a sensitive permission, makes fixture data appear personal, shows diagnostic language, or exposes a paid/account/cloud flow.

## Approved visual references

- Wireframes: TBD — `docs/design/AHC-7/`
- Visual renders: TBD — `docs/design/AHC-7/`
- Product Owner approval: TBD — must identify the exact design version

## Test scenarios

| ID | Priority | Preconditions | Steps | Expected result | Required evidence | Result | Evidence link | Notes |
|---|---|---|---|---|---|---|---|---|
| UAT-01 | Required | Fresh install, English | Launch the app and complete/review onboarding | Onboarding explains the synthetic scaffold, adult audience, and no personal-data use | Screenshot |  |  |  |
| UAT-02 | Required | English, non-Production build | Open Today | Today clearly labels synthetic data and shows score, textual status, sufficiency, freshness, contributors, guidance, and non-medical disclaimer | Screenshot |  |  |  |
| UAT-03 | Required | Traditional Chinese | Repeat onboarding and Today flow | All visible content is meaningful Traditional Chinese without English fallback | Two screenshots |  |  |  |
| UAT-04 | Required | English | Visit Health, Meals, Guidance, and Settings | Every approved boundary is reachable; no Premium, Subscription, Paywall, or Chat boundary appears | Screen recording |  |  |  |
| UAT-05 | Required | Production candidate | Open every tab | Unimplemented capabilities show a neutral unavailable state and never display synthetic values as personal data | Screenshots of applicable states |  |  |  |
| UAT-06 | Required | VoiceOver enabled | Focus the Today recovery card and primary navigation | VoiceOver communicates score, status, data sufficiency, freshness, sleep and HRV contributors, labels, and navigation order | Short recording or tester notes |  |  |  |
| UAT-07 | Required | Largest Accessibility Dynamic Type | Open onboarding, Today, and Settings | Text remains readable without clipping, overlap, or inaccessible controls | Screenshots |  |  |  |
| UAT-08 | Required | Reduce Motion enabled | Navigate all tabs and onboarding boundary | No essential meaning depends on animation and navigation remains usable | Tester notes |  |  |  |
| UAT-09 | Required | Airplane Mode | Relaunch and navigate all tabs | Scaffold remains deterministic; no network error, login, or retry flow appears | Tester notes |  |  |  |
| UAT-10 | Required | Fresh install | Observe system prompts while navigating all features | No Health, camera, photo-library, notification, tracking, or account prompt appears | Screen recording or attestation |  |  |  |
| UAT-11 | Required | Light and Dark appearance | Review all screens in both modes | Content remains legible and status meaning does not depend on color alone | Representative screenshots |  |  |  |
| UAT-12 | Required | Settings | Open the onboarding review boundary, then return | Flow works without losing navigation state or introducing personal-data controls outside scope | Screen recording |  |  |  |

## Evidence rules

- Name evidence files with scenario ID, build number, locale, and date.
- Redact notifications, device names, Apple IDs, and unrelated personal content.
- Do not capture or upload real health data or meal photos.
- A written tester note is acceptable only where the scenario explicitly allows it; required screenshots or recordings cannot be replaced by an Agent summary.

## Exit criteria

- All 12 Required scenarios are PASS.
- No unresolved blocking defect exists.
- Tested build, commit SHA, guide version, and approved design version match the Metadata.
- Ben or his explicitly designated human tester completes the attestation.

## Defect report template

- Scenario ID:
- Build and commit:
- Device and OS:
- Locale and accessibility settings:
- Expected:
- Actual:
- Reproduction steps:
- Evidence:
- Severity: blocking / non-blocking

## Tester attestation

I confirm that I personally executed the required scenarios against the recorded build and that the results above are accurate.

- Tester:
- Date:
- Final result: PASS / FAIL

## Retest history

| Date | Build/commit | Tester | Scenarios retested | Result |
|---|---|---|---|---|
