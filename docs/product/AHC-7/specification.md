---
artifact_id: AHC-7-specification-v1.0
issue: AHC-7
artifact_type: product-specification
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
  - docs/product/AHC-7/discovery.md
  - docs/product/AHC-7/acceptance-criteria.md
  - docs/design/AHC-7/flow.md
  - docs/design/AHC-7/design-v0.1.md
  - docs/user-testing/AHC-7-swiftui-scaffold.md
---

# AHC-7 Product Specification

## Scope statement

AHC-7 delivers the approved SwiftUI application shell and architecture seams using synthetic-only fixtures. It establishes navigation, localization, accessibility, environment separation, and safe unavailable states. It does not implement any sensitive or Production product capability.

## Functional requirements

| ID | Requirement |
|---|---|
| REQ-01 | The app provides an onboarding boundary and a five-tab shell for Today, Health, Meals, Guidance, and Settings. |
| REQ-02 | Onboarding explains that the increment is a synthetic scaffold, targets adults, uses no personal data, and is not medical advice. |
| REQ-03 | Today presents the approved hierarchy: recovery score, textual status, data sufficiency, freshness, contributors, general guidance, and non-medical disclaimer. |
| REQ-04 | Health, Meals, and Guidance remain bounded placeholders; Settings exposes only scaffold-safe review/settings boundaries. |
| REQ-05 | Debug or staging may load deterministic fixtures that are visibly labeled synthetic wherever a reasonable user could interpret them as personal. |
| REQ-06 | Production configuration must fail closed: unimplemented capabilities show neutral unavailable states and do not display fixture recovery or health values. |
| REQ-07 | All user-visible strings are localized in English and Traditional Chinese. Neither locale may contain placeholder copy or unintended fallback from the other locale. |
| REQ-08 | Status, data sufficiency, freshness, contributor direction, navigation, and interactive controls convey meaning through text and accessibility semantics, not color alone. |
| REQ-09 | The shell supports VoiceOver, the largest supported Accessibility Dynamic Type size, Reduce Motion, and Light/Dark appearance without loss of essential function or meaning. |
| REQ-10 | The scaffold remains usable and deterministic offline and must not present login, retry, synchronization, or network-error UI. |
| REQ-11 | The app requests no Health, camera, photo-library, notification, tracking, account, or other sensitive permission. |
| REQ-12 | The runtime includes no HealthKit, camera/photo picker, network/AI, account/CloudKit, analytics, StoreKit, subscription, paywall, premium, open-ended chat, signing, TestFlight, or Production deployment implementation. |
| REQ-13 | Fixture providers and future service boundaries are replaceable/testable without embedding real data, credentials, or deferred framework implementations. |
| REQ-14 | The Settings onboarding-review boundary returns to the shell without corrupting the selected tab or creating a personal-data control outside scope. |

## Required content boundaries

### Onboarding

- Synthetic scaffold disclosure
- Adult-audience statement
- Fitness/lifestyle and non-medical boundary
- No real-data or permission request
- A deterministic completion/review route

### Today

- Clearly fictional recovery value in non-Production only
- Textual recovery state
- Data-sufficiency state
- Freshness text
- Sleep and HRV contributor examples
- General, conservative lifestyle guidance
- Visible non-medical disclaimer

### Health

- Architectural boundary only
- No HealthKit authorization, query, entitlement, or real-data state
- Synthetic preview or neutral unavailable presentation according to build configuration

### Meals

- Architectural boundary only
- No camera, Photos Picker, image persistence, recognition, upload, calories, or macros

### Guidance

- Structured preview boundary only
- No AI request, backend, prompt, diagnosis, treatment, or open-ended chat

### Settings

- Scaffold-safe localization/about/onboarding review boundaries
- No account, consent persistence, export/delete implementation, analytics, notification, billing, or cloud control

## State matrix

| ID | State | Required behavior |
|---|---|---|
| STATE-01 | Fresh install | Starts at onboarding without requesting permissions. |
| STATE-02 | Onboarding completed | Enters Today and exposes all five tabs. |
| STATE-03 | Non-Production fixture | Deterministic data is clearly labeled synthetic. |
| STATE-04 | Production unavailable | No fixture values; neutral unavailable state explains that the capability is not enabled. |
| STATE-05 | English | Complete, meaningful English copy. |
| STATE-06 | Traditional Chinese | Complete, meaningful Traditional Chinese copy with no English fallback. |
| STATE-07 | Offline | Same deterministic scaffold behavior; no retry/login/network error. |
| STATE-08 | Largest Dynamic Type | Content remains readable and controls remain reachable without clipping or overlap. |
| STATE-09 | VoiceOver | Logical focus order and meaningful combined labels for cards, states, contributors, and tabs. |
| STATE-10 | Reduce Motion | No essential information or navigation depends on animation. |
| STATE-11 | Light/Dark | Text and controls remain legible; meaning is not color-only. |
| STATE-12 | Reopened onboarding | User can return to the shell without navigation corruption. |

## Explicit non-goals

- Real HealthKit authorization, queries, samples, derived health storage, or health permissions
- Camera, Photos Picker, meal records, meal images, image metadata, recognition, calories, or macros
- AI processing, backend traffic, API keys, recommendations from real data, or open-ended chat
- Account, authentication, CloudKit, synchronization, analytics, crash-service integration, or remote logging
- Notifications, Live Activities, remote push, or background delivery
- StoreKit, premium entitlement, free trial, subscription, purchase, restore, or paywall
- Signing, TestFlight submission, App Store metadata, Production rollout, or monitoring
- Medical diagnosis, treatment, disease prediction, emergency advice, or clinical validation

## Privacy and safety requirements

- Use synthetic fixtures only and keep repository evidence free of personal data.
- Clearly distinguish fixture content from personal information.
- Keep recommendations generic, conservative, and non-diagnostic.
- Do not request, infer, persist, transmit, log, or export health or meal data.
- Do not add secrets or privileged service credentials.
- Fail closed whenever a build configuration cannot prove that synthetic preview behavior is permitted.

## Observability and analytics

None in this increment. Automated test output may contain build/test status but no user, health, meal, prompt, or model content.

## Rollout

AHC-7 may be merged only after exact-candidate Agent QA and human UAT gates pass. It is not independently eligible for App Store Production release. Any later enabling of sensitive integrations requires separate Product, Design, Security/Privacy, Engineering, QA, Human UAT, and Release evidence.

## Open questions

No Product or Design decision blocks implementation of this bounded scope. Candidate commit, signed/testable build, designated tester if not Ben, and test date remain delivery evidence to be supplied after implementation; they do not alter the specified behavior.
