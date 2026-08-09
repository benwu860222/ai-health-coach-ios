---
artifact_id: AHC-7-user-testing-guide-v1.0
issue: AHC-7
artifact_type: human-uat-guide
owner_role: product-manager
status: approved
version: v1.0
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: v0.1
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: Product Manager
approved_at: 2026-08-09
supersedes: Draft v0.1
related_artifacts:
  - docs/product/AHC-7/specification.md
  - docs/product/AHC-7/acceptance-criteria.md
  - docs/design/AHC-7/design-v0.1.md
  - docs/design/AHC-7/approvals/design-v0.1-ben-wu-2026-08-09.md
---

# AHC-7 — SwiftUI Scaffold User Testing Guide

## Metadata

- Linear issue: [AHC-7](https://linear.app/benwu-workspace/issue/AHC-7/coding-engineer-scaffold-swiftui-architecture-synthetic-fixtures-and)
- Guide version: Locked planning version v1.0
- Approved design version: AHC-7 design v0.1 — approved by Ben Wu on 2026-08-09
- Build or TestFlight version: TBD — no human-testable signed build is linked yet
- Commit SHA: TBD — must match the final UAT build
- Product owner: Ben Wu
- Designated tester: Ben Wu by default, or a human he explicitly designates
- Test date: TBD

Every scenario is testable once a human-testable build is supplied. This planning version is locked for Development and QA traceability, but it is not executable UAT evidence and cannot pass `gate:ready-for-uat` until build, commit, and tester fields are locked together.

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

- Design package: `docs/design/AHC-7/design-v0.1.md`
- Wireframes: `docs/design/AHC-7/renders/wireframes-v0.1-archived-github.png`
- Today Light/Dark visual: `docs/design/AHC-7/renders/today-visual-v0.1-github.png`
- Product Owner approval: `docs/design/AHC-7/approvals/design-v0.1-ben-wu-2026-08-09.md`

## Test scenarios

| ID | Priority | Preconditions | Steps | Expected result | Required evidence | Result | Evidence link | Notes |
|---|---|---|---|---|---|---|---|---|
| UAT-01 | Required | Fresh install, English | Launch the app and complete/review onboarding | Onboarding explains the synthetic scaffold, adult audience, no personal-data use, and non-medical boundary; no permission appears | Screenshot |  |  | AC-01, AC-02 |
| UAT-02 | Required | English, non-Production build | Open Today | Today follows design v0.1, clearly labels synthetic data, and shows score, textual status, sufficiency, freshness, contributors, conservative guidance, and non-medical disclaimer | Screenshot |  |  | AC-03, AC-05 |
| UAT-03 | Required | Traditional Chinese | Repeat onboarding and visit all five tabs | All visible content is meaningful Traditional Chinese without English fallback or placeholder copy | Screenshots of onboarding and each tab |  |  | AC-05 |
| UAT-04 | Required | English | Visit Health, Meals, Guidance, and Settings | Every approved boundary is reachable; no HealthKit, camera/photo, AI, account/cloud, analytics, Premium, Subscription, Paywall, or Chat capability appears | Screen recording |  |  | AC-02, AC-06 |
| UAT-05 | Required | Production configuration of the candidate | Open every tab | Unimplemented capabilities show a neutral unavailable state; no fixture recovery or health value is displayed as personal data | Screenshots of every applicable unavailable state |  |  | AC-04 |
| UAT-06 | Required | VoiceOver enabled | Focus the Today recovery card and primary navigation | VoiceOver communicates score, status, data sufficiency, freshness, sleep and HRV contributors, labels, controls, and logical navigation order | Short recording or tester notes |  |  | AC-07 |
| UAT-07 | Required | Largest Accessibility Dynamic Type | Open onboarding, Today, and Settings and scroll through each | Text remains readable and operable without clipping, overlap, or unreachable controls | Screenshots |  |  | AC-08 |
| UAT-08 | Required | Reduce Motion enabled | Navigate all tabs and onboarding boundary | No essential meaning depends on animation and navigation remains usable | Tester notes |  |  | AC-09 |
| UAT-09 | Required | Airplane Mode | Relaunch and navigate all tabs | Scaffold remains deterministic; no network, sync, login, retry, or network-error flow appears | Tester notes |  |  | AC-10 |
| UAT-10 | Required | Fresh install | Observe system prompts while completing onboarding and navigating all features | No Health, camera, photo-library, notification, tracking, account, or other sensitive prompt appears | Screen recording or attestation |  |  | AC-01, AC-11 |
| UAT-11 | Required | Light and Dark appearance | Review all screens in both modes | Content remains legible and status, sufficiency, freshness, and contributor meaning do not depend on color alone | Representative screenshots |  |  | AC-12 |
| UAT-12 | Required | Settings with a non-Today tab selected before review | Open the onboarding review boundary, then return | Flow returns to a usable shell without corrupting navigation state or introducing personal-data controls outside scope | Screen recording |  |  | AC-13 |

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
