---
artifact_id: AHC-7-engineering-plan-v2.0
issue: AHC-7
artifact_type: implementation-plan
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
supersedes: null
related_artifacts:
  - docs/product/AHC-7/specification.md
  - docs/product/AHC-7/acceptance-criteria.md
  - docs/design/AHC-7/design-v0.1.md
  - docs/user-testing/AHC-7-swiftui-scaffold.md
---

# AHC-7 Engineering Implementation Plan

## Objective

Align the existing synthetic-only SwiftUI candidate with Product v1.0 and approved design v0.1 without enabling any sensitive integration or release behavior.

## Baseline and boundaries

- Product archive head supplied for comparison: `870ae4d30b2f1defa9e0fcf2b7622093d8dfb1d1`
- Local implementation base: `2a1c31e905e896fdb8e5b2e250db8fd64e2a1d29`
- Current candidate: local worktree only; no candidate commit or build ID exists yet
- Fixture behavior remains compile-time limited to explicit Debug/Staging configurations.
- Production and ambiguous configurations remain typed, neutral, and fail closed.
- No HealthKit, permission, camera/photo, network/AI, identity/cloud, analytics, notification, billing, signing, TestFlight, or deployment code is authorized.

## Planned deltas

1. Add a deterministic, session-only fresh-install onboarding gate and completion action before the five-tab shell.
2. Preserve Settings-to-onboarding review as a navigation destination that dismisses back to the selected Settings tab.
3. Align Health and Settings placeholders with the approved synthetic-data and local/ephemeral boundary language.
4. Keep Today hierarchy aligned with design v0.1 and preserve complete VoiceOver semantics for score, status, sufficiency, freshness, and contributors.
5. Add bilingual UI coverage for onboarding, navigation, Today semantics, onboarding review, and largest Accessibility Dynamic Type.
6. Execute Release UI tests so Production fail-closed behavior is tested, not only compiled.
7. Archive Linux-safe evidence and defer build/UI PASS to the prescribed macOS 15/Xcode 16.4 environment.

## Requirements trace plan

| Requirement | Planned implementation/evidence |
|---|---|
| REQ-01–REQ-02 | Session-only onboarding gate, explicit Continue action, five-tab shell UI test |
| REQ-03 | Today hierarchy and bilingual accessibility-label assertions |
| REQ-04 | Dedicated Health/Meals/Guidance/Settings scaffold presentations |
| REQ-05–REQ-06 | Compile-time fixture clients and Release unavailable-adapter UI test |
| REQ-07 | Key-parity validation and en/zh-Hant UI tests |
| REQ-08–REQ-09 | Text/icon status semantics, combined VoiceOver card, Dynamic Type UI test; manual Reduce Motion/Light/Dark remains UAT |
| REQ-10–REQ-12 | Scope guard, no network state or permission framework, offline UAT scenario |
| REQ-13 | Existing protocol dependency graph and deterministic client tests |
| REQ-14 | Settings onboarding-review return test |

## Completion criteria

- Linux-safe checks pass and are archived against a local reference.
- A future exact candidate passes Release and Debug tests under `scripts/check.sh` on macOS 15/Xcode 16.4.
- Independent QA and human UAT remain separate and unclaimed.

