---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-CI-FOLLOW-UP-v0.9-d0ba49d
issue: AHC-12
artifact_type: human-local-xcode-uat-guide
owner_role: coding-engineer
status: candidate-locked-awaiting-human-local-uat
version: v0.9-ci-follow-up-1
created_at: 2026-08-30
candidate_commit: d0ba49dec72ce719719ea12100e23023423c5c6f
design_version: high-fidelity-v0.5
build_id: AHC-12-local-d0ba49d-ci-follow-up-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/user-testing/AHC-12/today-dashboard-uat-repair-loop-1-v0.9.md
  - docs/user-testing/AHC-12/results/local-uat-qa-repair-loop-1-v0.9-29045ea-ben-wu-2026-08-30.md
  - docs/engineering/AHC-12/ci-ripgrep-follow-up-pre-candidate-v0.9.md
---

# AHC-12 Today Dashboard — CI follow-up Local UAT guide

> **CANDIDATE LOCKED / AWAITING HUMAN LOCAL UAT.** Execute only against commit `d0ba49dec72ce719719ea12100e23023423c5c6f`. The candidate adds a pinned, checksum-verified CI runner dependency only; app and test content are unchanged from UAT-approved `29045ea`. Workflow changes nevertheless invalidate the previous candidate lock.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: d0ba49dec72ce719719ea12100e23023423c5c6f
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6 (local; not pushed)
Build ID: AHC-12-local-d0ba49d-ci-follow-up-debug-release
Approved Product version: v0.9
Approved wireframe: today-dashboard-wireframe-v0.9
Approved high-fidelity version: high-fidelity-v0.5
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug build and tests
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic data boundary: inherited deterministic 32-fixture Today set only
Automated evidence: docs/engineering/AHC-12/exact-candidate-d0ba49d-ci-follow-up-v0.9.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-30 / America/Los_Angeles (UTC-07:00)
```

## Human execution metadata — intentionally blank

```text
Product Owner: Ben Wu
Human tester: _________________________________________________
Designated by Ben Wu (if not Ben): ____________________________
Start / completion date, time, timezone: ______________________
Evidence manifest path: ______________________________________
Overall result (PASS / FAIL / BLOCKED): _______________________
Human signature/attestation: __________________________________
```

No agent may fill the human fields or infer UAT approval.

## Required human checks

### C1 — Candidate identity and launch

Confirm Xcode is checked out at exact commit `d0ba49dec72ce719719ea12100e23023423c5c6f`. Build and launch the Debug app on iPhone 17 Pro / iOS 26.3.1.

Expected: Today launches with synthetic labeling and no permission, HealthKit, provider, network, or AI prompt.

### C2 — Safety-flow smoke

Open **Adapt plan**, choose **Pain or injury**, and apply.

Expected: the fixed-choice conservative override appears and says the context can only lower today's intensity. No free text, diagnosis, treatment, clearance, or intensity increase appears.

### C3 — Approved visual/runtime identity

Spot-check normal Today, fail-closed state, Dark mode, Traditional Chinese, AX5, Observation routes, and return behavior against the previously executed repair-loop-1 guide.

Expected: no visible or behavioral change from UAT-approved `29045ea`; approved high-fidelity-v0.5 semantics and safety boundaries remain intact.

## Human-only result table

| Scenario | Result | Evidence reference | Notes |
|---|---|---|---|
| C1 — Candidate identity and launch |  |  |  |
| C2 — Safety-flow smoke |  |  |  |
| C3 — Approved visual/runtime identity |  |  |  |

Any app/test/configuration/project/script/workflow change invalidates this lock. This guide and Engineering automation do not constitute human UAT approval. Push, merge, deployment, and Release remain unauthorized without their exact gates.
