---
artifact_id: AHC-7-discovery-v1.0
issue: AHC-7
artifact_type: product-discovery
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
  - docs/PRD.md
  - docs/HEALTH_SAFETY_PRIVACY.md
  - docs/design/AHC-7/design-v0.1.md
  - docs/product/AHC-7/specification.md
---

# AHC-7 Product Discovery

## Problem statement

The project needs a safe, testable native iOS foundation before HealthKit, meal photos, AI recommendations, accounts, cloud storage, analytics, billing, or release automation can be introduced. Without that foundation, later work cannot prove navigation, localization, accessibility, dependency boundaries, or fail-closed Production behavior independently of sensitive integrations.

## Target user for this increment

The immediate users are the Product Owner, engineers, QA, and a designated human tester evaluating the application shell. No Production end user or real health-data workflow is enabled by AHC-7.

## Desired outcome

Deliver a SwiftUI application scaffold that:

- exposes the approved Onboarding, Today, Health, Meals, Guidance, and Settings boundaries;
- uses deterministic, clearly labeled synthetic content only outside Production;
- fails closed in Production with no synthetic content presented as personal data;
- supports English and Traditional Chinese;
- provides accessible semantics and layout foundations;
- introduces no sensitive permission, data collection, network, account, AI, chat, analytics, billing, signing, or release behavior.

## User and delivery value

| ID | Value |
|---|---|
| DISC-01 | Product can review the information architecture and approved visual direction in a runnable shell. |
| DISC-02 | Engineering can add later features behind explicit interfaces without prematurely importing sensitive frameworks. |
| DISC-03 | QA can test localization, accessibility, navigation, synthetic labeling, and Production fail-closed behavior deterministically. |
| DISC-04 | Human UAT can evaluate the exact candidate through a feature-specific guide without real health or personal data. |

## Success criteria

| ID | Measure |
|---|---|
| DISC-SC-01 | All six approved boundaries are reachable according to the approved flow. |
| DISC-SC-02 | All user-visible scaffold copy is available in `en` and `zh-Hant`, with no placeholder or unintended fallback. |
| DISC-SC-03 | Debug or staging fixtures are visibly labeled as synthetic; Production displays neutral unavailable states instead. |
| DISC-SC-04 | No sensitive system permission prompt, outbound application request, account, cloud, AI, chat, analytics, StoreKit, paywall, or subscription path exists. |
| DISC-SC-05 | Automated tests and the feature UAT guide cover navigation, localization, accessibility, offline behavior, permission absence, Light/Dark appearance, and Production fail-closed behavior. |

## Constraints

- Native iOS using SwiftUI and the repository's approved architecture.
- MVP access is free; monetization is deferred.
- Synthetic fixtures contain no real or plausibly identifiable health or meal data.
- No secret or privileged credential may enter the client, logs, repository artifacts, or test evidence.
- AHC-7 does not satisfy or replace the unresolved health-safety, privacy/legal, processor, signing, TestFlight, or App Store decisions in the global MVP documents.

## Assumptions

- Product Owner approval of design v0.1 is limited to the archived visual artifacts and documented design intent.
- A human-testable build and exact candidate commit will be supplied later.
- The scaffold is an internal foundation, not a Production health feature.

## Dependencies

- Approved design v0.1 and its immutable approval record.
- A macOS host with the repository-required Xcode and Simulator versions for full build and test evidence.
- A future signed build or otherwise authorized human-testable artifact before UAT.

## Risks and mitigations

| ID | Risk | Mitigation |
|---|---|---|
| DISC-R-01 | Synthetic values could be mistaken for personal health data. | Persistent synthetic labels; Production fail-closed states; AC and UAT coverage. |
| DISC-R-02 | Scaffold code could silently add a sensitive integration. | Explicit non-goals, scope guard, code review, and QA inspection. |
| DISC-R-03 | Localization or accessibility could be deferred until later. | Treat both locales and applicable accessibility states as acceptance criteria now. |
| DISC-R-04 | Visual approval could be misread as implementation, QA, UAT, merge, or release approval. | Preserve separate gates and cite the exact approval scope. |

## Discovery conclusion

AHC-7 is justified as a bounded, synthetic-only foundation. It may proceed through Product and Engineering gates independently of real HealthKit, AI, meal-photo, billing, or Production release work, but it cannot pass human UAT or release gates without evidence for the exact future build.
