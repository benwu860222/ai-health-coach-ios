---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-QA-REPAIR-1-v0.9
issue: AHC-12
artifact_type: human-local-xcode-uat-guide
owner_role: coding-engineer
status: candidate-locked-awaiting-human-local-uat
version: v0.9-qa-repair-1
created_at: 2026-08-29
candidate_commit: 29045ea3ed93dc823072dd55b4433318b6481424
design_version: high-fidelity-v0.5
build_id: AHC-12-local-29045ea-qa-repair-1-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.9.md
  - docs/qa/AHC-12/results/integration-5e4fc08-candidate-2bca17f-run-1.md
  - docs/engineering/AHC-12/qa-repair-loop-1-pre-candidate-v0.9.md
---

# AHC-12 Today Dashboard — QA repair loop 1 Local UAT guide

> **CANDIDATE LOCKED / AWAITING HUMAN LOCAL UAT.** Execute only against commit `29045ea3ed93dc823072dd55b4433318b6481424`. This repaired candidate changes UI-test and CI-workflow inputs only; it does not change approved app visuals or runtime behavior. Historical UAT PASS for `2bca17f` does not approve this new candidate.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: 29045ea3ed93dc823072dd55b4433318b6481424
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6 (local; not pushed)
Build ID: AHC-12-local-29045ea-qa-repair-1-debug-release
Approved Product version: v0.9
Approved wireframe: today-dashboard-wireframe-v0.9
Approved high-fidelity version: high-fidelity-v0.5
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug build and tests
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic data boundary: inherited deterministic 32-fixture Today set only
Automated evidence: docs/engineering/AHC-12/exact-candidate-29045ea-qa-repair-1-v0.9.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-29 / America/Los_Angeles (UTC-07:00)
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

Use synthetic fixtures only. No agent may fill the human fields or infer UAT approval.

## Required repaired-candidate checks

### R1 — Pain/injury safety path

1. Open Today with the normal morning synthetic fixture.
2. Open **Adapt plan**.
3. Confirm the fixed-choice purpose says the choice may keep or reduce intensity and can never increase it.
4. Select **Pain or injury** and choose **Apply**.

Expected: the conservative override appears; it explicitly says this context can only lower today's intensity. No free text, diagnosis, treatment, exercise clearance, or intensity increase appears.

### R2 — Key-state visual spot check

Inspect normal English, fail-closed Dark, Production-ambiguous fail-closed, Traditional Chinese Dark AX5, and Pain/injury conservative override states.

Expected: visuals remain consistent with approved high-fidelity-v0.5. Text, icon, shape, freshness, sufficiency, and contributing-signal semantics remain visible; no state relies on color alone and no `today.*` key leaks.

### R3 — Inherited regression

Execute UAT09-01 through UAT09-16 in `today-dashboard-uat-draft-v0.9.md`, including both locales, Dark, AX5, observations/routes, goals, check-in, plan actions, Why, nutrition, missing/stale/excluded/unavailable, and Production/ambiguous fail-closed behavior.

Expected: all approved behavior is unchanged. The repair adds no HealthKit/provider/network/AI path, permission, clinical claim, persistence, analytics, or other-tab redesign.

## Human-only result table

| Scenario | Result | Evidence reference | Notes |
|---|---|---|---|
| R1 — Pain/injury safety path |  |  |  |
| R2 — Key-state visual spot check |  |  |  |
| R3 — UAT09-01…16 inherited regression |  |  |  |

Any app/test/configuration/project/script/workflow change invalidates this lock. This guide and Engineering automation do not constitute human UAT approval. Push, merge, deployment, and Release remain unauthorized without their exact gates.
