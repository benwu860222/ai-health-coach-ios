---
artifact_id: AHC-7-acceptance-criteria-v1.0
issue: AHC-7
artifact_type: acceptance-criteria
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
  - docs/product/AHC-7/specification.md
  - docs/design/AHC-7/flow.md
  - docs/user-testing/AHC-7-swiftui-scaffold.md
---

# AHC-7 Acceptance Criteria

Every criterion is required. “Verified by” identifies planned evidence, not an existing PASS.

| ID | Acceptance criterion | Traces to | Verified by |
|---|---|---|---|
| AC-01 | On a fresh install, the app presents onboarding and requests no system permission. | REQ-01, REQ-02, REQ-11; STATE-01 | Automated UI test; UAT-01, UAT-10 |
| AC-02 | Completing onboarding opens Today and makes Today, Health, Meals, Guidance, and Settings reachable. | REQ-01; STATE-02 | Automated UI test; UAT-01, UAT-04 |
| AC-03 | In a permitted non-Production configuration, Today follows design v0.1 and displays an unmistakable synthetic label, recovery value, textual status, sufficiency, freshness, contributors, conservative guidance, and non-medical disclaimer. | REQ-03, REQ-05; STATE-03 | Snapshot/UI test; UAT-02 |
| AC-04 | Production configuration displays neutral unavailable states for unimplemented capabilities and never displays synthetic recovery or health values as personal data. | REQ-06; STATE-04 | Production build test; UAT-05 |
| AC-05 | English and Traditional Chinese contain complete, meaningful localized copy across onboarding and all five tabs, with no development placeholder or unintended cross-locale fallback. | REQ-07; STATE-05, STATE-06 | Localization test; UAT-02, UAT-03, UAT-04 |
| AC-06 | Health, Meals, Guidance, and Settings remain within their documented scaffold boundaries and expose no deferred sensitive or paid feature. | REQ-04, REQ-12 | Scope guard/code inspection; UAT-04 |
| AC-07 | VoiceOver communicates Today score, status, sufficiency, freshness, contributors, navigation, and controls in a logical order. | REQ-08, REQ-09; STATE-09 | Accessibility inspection; UAT-06 |
| AC-08 | At the largest supported Accessibility Dynamic Type size, onboarding, Today, and Settings remain readable and operable without clipped text, overlap, or unreachable controls. | REQ-09; STATE-08 | UI test/manual inspection; UAT-07 |
| AC-09 | With Reduce Motion enabled, navigation remains usable and no essential meaning depends on animation. | REQ-09; STATE-10 | Manual inspection; UAT-08 |
| AC-10 | In Airplane Mode, the scaffold launches and all boundaries remain deterministic without network, login, synchronization, retry, or network-error UI. | REQ-10; STATE-07 | Manual/automated test; UAT-09 |
| AC-11 | During the complete scaffold flow, no Health, camera, photo-library, notification, tracking, account, or other sensitive prompt appears. | REQ-11 | Scope guard and human observation; UAT-10 |
| AC-12 | Light and Dark appearance remain legible, and status/sufficiency/contributor meaning never depends on color alone. | REQ-08, REQ-09; STATE-11 | Visual inspection; UAT-11 |
| AC-13 | Opening onboarding from Settings and returning preserves a usable shell and selected navigation state without introducing out-of-scope personal-data controls. | REQ-14; STATE-12 | UI test; UAT-12 |
| AC-14 | Repository scope checks find no HealthKit, camera/photo picker, outbound application networking, AI, account/CloudKit, analytics, chat, StoreKit, premium, subscription, paywall, credential, or sensitive entitlement implementation. | REQ-12, REQ-13 | `scripts/scope_guard.sh`; code review |
| AC-15 | Required build, unit, and UI checks pass on the exact candidate commit using the repository-prescribed macOS/Xcode environment. | REQ-01–REQ-14 | `scripts/check.sh`; immutable Engineering and QA evidence |
| AC-16 | Human UAT is not considered passed until Ben or his explicitly designated human tester executes guide v1.0 against the exact linked build and commit and records every Required scenario plus attestation. | Delivery policy | Human UAT result artifact |

## Gate interpretation

- AC definitions may support `gate:product-specified` and `gate:ready-for-dev` when the complete Product archive and approved design v0.1 are linked.
- These criteria do not claim implementation or QA PASS.
- AC-15 cannot pass until exact-candidate evidence exists.
- AC-16 cannot pass while build and commit remain TBD.
