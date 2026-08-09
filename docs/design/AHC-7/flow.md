---
artifact_id: AHC-7-user-flow-v1.0
issue: AHC-7
artifact_type: user-flow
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
supersedes: null
related_artifacts:
  - docs/design/AHC-7/design-v0.1.md
  - docs/product/AHC-7/specification.md
  - docs/product/AHC-7/acceptance-criteria.md
---

# AHC-7 User Flow

## Primary flow

| Step ID | User action | System response | Trace |
|---|---|---|---|
| FLOW-01 | Launch a fresh installation. | Present onboarding with synthetic-only, adult-audience, and non-medical boundaries; request no permission. | REQ-01, REQ-02, AC-01 |
| FLOW-02 | Complete onboarding. | Enter the app shell on Today. | REQ-01, AC-02 |
| FLOW-03 | Review Today. | In non-Production, show the approved labeled synthetic recovery presentation; in Production, show a neutral unavailable state. | REQ-03, REQ-05, REQ-06, AC-03, AC-04 |
| FLOW-04 | Select Health. | Show the scaffold boundary without HealthKit access or real-data claims. | REQ-04, REQ-12, AC-06 |
| FLOW-05 | Select Meals. | Show the scaffold boundary without camera, photo, storage, analysis, calories, or macros. | REQ-04, REQ-12, AC-06 |
| FLOW-06 | Select Guidance. | Show the structured scaffold boundary without AI, backend, medical output, or chat. | REQ-04, REQ-12, AC-06 |
| FLOW-07 | Select Settings. | Show scaffold-safe settings and onboarding review entry without account, cloud, analytics, notification, privacy-data controls, or billing behavior. | REQ-04, REQ-14, AC-06 |
| FLOW-08 | Open onboarding review, then return. | Return to a usable shell without losing or corrupting navigation state. | REQ-14, AC-13 |

## Configuration branch

```text
Launch
  ├─ explicitly permitted Debug/Staging fixture configuration
  │    └─ deterministic synthetic preview + persistent synthetic labeling
  └─ Production or ambiguous configuration
       └─ neutral unavailable states + no fixture health values
```

No branch may request a permission, contact a service, load user data, show paid functionality, or display a login/retry flow.

## Edge and accessibility flows

| Flow ID | Condition | Expected response | Trace |
|---|---|---|---|
| FLOW-E01 | Device is offline or in Airplane Mode. | All scaffold navigation remains deterministic; no network error, retry, sync, or login state. | STATE-07, AC-10 |
| FLOW-E02 | Locale is `zh-Hant`. | All visible content is meaningful Traditional Chinese with no unintended English fallback. | STATE-06, AC-05 |
| FLOW-E03 | VoiceOver is enabled. | Cards and controls expose meaningful labels, values, traits, hints where needed, and logical focus order. | STATE-09, AC-07 |
| FLOW-E04 | Largest Accessibility Dynamic Type is enabled. | Content scrolls/reflows and remains readable and operable. | STATE-08, AC-08 |
| FLOW-E05 | Reduce Motion is enabled. | Navigation works without essential animation. | STATE-10, AC-09 |
| FLOW-E06 | Light or Dark appearance changes. | Contrast and legibility remain adequate and status meaning stays text/icon based. | STATE-11, AC-12 |
| FLOW-E07 | User traverses the entire app. | No sensitive system prompt appears. | REQ-11, AC-11 |

## Failure behavior

If the app cannot prove it is running in an explicitly permitted fixture configuration, it must select the Production-safe unavailable path. It must not fall back to unlabeled fixtures, sample health values, a network request, or a diagnostic/retry experience.

## Flow exclusions

There is no HealthKit consent, camera/photo selection, meal save/delete, AI generation, account, cloud sync, notification, analytics, chat, purchase, subscription, TestFlight, or App Store flow in AHC-7.
