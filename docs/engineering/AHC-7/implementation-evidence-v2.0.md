---
artifact_id: AHC-7-engineering-evidence-v2.0
issue: AHC-7
artifact_type: implementation-evidence
owner_role: coding-engineer
status: in-review
version: v2.0
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: v0.1
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: AHC-7-engineering-evidence-71faa98e
related_artifacts:
  - docs/engineering/AHC-7/implementation-plan.md
  - docs/engineering/AHC-7/test-evidence/local-worktree-2026-08-09-01.md
  - docs/engineering/AHC-7/rollback-plan.md
---

# AHC-7 Engineering Evidence v2.0

## Current state

This evidence describes an uncommitted local Engineering candidate derived from the approved Product v1.0 and design v0.1 archive. It does not establish `gate:ready-for-qa`, QA PASS, UAT readiness, UAT PASS, merge approval, or release approval.

The immutable historical evidence remains at `docs/engineering/AHC-7/implementation-evidence.md` and is not reused for this candidate.

## Implemented deltas

- Fresh launch presents localized onboarding before exposing the five-tab shell.
- Onboarding explicitly states adult audience, synthetic/no-personal-data behavior, no permission request, and the non-medical boundary.
- Continue enters Today; Settings can reopen onboarding and dismiss back without replacing the tab shell.
- Today preserves design v0.1 hierarchy and complete textual/VoiceOver recovery semantics.
- Health now presents only synthetic/local/no-external-source architecture boundaries rather than repeating a recovery card.
- Meals and Guidance remain deterministic previews with visible synthetic and non-medical boundaries.
- Settings communicates no network/cloud, no account, local/ephemeral state, and onboarding review only.
- Release tests exercise Production typed-unavailable adapters and assert fixture UI is absent.
- Debug UI tests cover English and Traditional Chinese, onboarding, five-tab navigation, Today VoiceOver semantics, onboarding-review return, and largest Accessibility Dynamic Type.

## REQ-01–REQ-14 comparison

| Requirement | Engineering result | Evidence status |
|---|---|---|
| REQ-01–REQ-04 | Implemented in SwiftUI shell and feature boundaries | macOS execution pending |
| REQ-05 | Compile-time deterministic fixtures remain explicitly labeled | Linux scope inspection passed; macOS UI pending |
| REQ-06 | Production uses unavailable adapters; Release UI test added | macOS Release test pending |
| REQ-07 | English and Traditional Chinese key sets match | Linux key-parity passed; UI execution pending |
| REQ-08 | Status, sufficiency, freshness, and contributors are textual/icon based | Source inspection passed; VoiceOver execution pending |
| REQ-09 | Scroll/reflow foundations and largest-text UI test added; no custom animation exists | macOS/UI/UAT pending |
| REQ-10–REQ-12 | No network/error/login/permission/deferred implementation | Scope guard passed; human offline/prompt observation pending |
| REQ-13 | Protocol-injected clients and deterministic tests preserved | Source inspection passed; macOS unit test pending |
| REQ-14 | Settings review uses navigation dismissal and has a UI regression test | macOS UI test pending |

## AC-01–AC-16 disposition

- AC-01–AC-07, AC-13–AC-14: implementation and automated coverage are present; execution on exact candidate remains pending.
- AC-08: automated largest-text coverage is present; manual visual inspection remains required.
- AC-09–AC-12: implementation has no custom motion, network dependency, permission request, or color-only state; the prescribed manual/UAT observations remain required.
- AC-15: not passed; no exact candidate commit and green macOS CI evidence yet.
- AC-16: not passed; no human UAT execution or attestation exists.

## Architecture decision record

No ADR was added. The changes apply the already approved flow and existing compile-time dependency strategy; they do not introduce a new material architecture decision.

