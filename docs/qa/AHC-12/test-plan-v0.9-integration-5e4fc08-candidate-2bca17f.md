---
artifact_id: AHC-12-qa-test-plan-v0.9-5e4fc08-2bca17f
issue: AHC-12
artifact_type: qa-test-plan
owner_role: qa-engineer
status: executed-fail
version: v1.0
created_at: 2026-08-28
updated_at: 2026-08-29
integration_commit: 5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
design_version: high-fidelity-v0.5
build_id: AHC-12-local-2bca17f-debug-release
qa_run: 1
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Independent QA Test Plan — v0.9 / Run 1

## Entry gate

GitHub integration QA was allowed to begin because durable repository evidence records Ben Wu's Local UAT PASS for exact executable/test candidate `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`, Build ID `AHC-12-local-2bca17f-debug-release`, and locked guide v0.9 SHA-256 `ce126182861333e7a937554eea8762b9750ee97f8c82ed86ebd8749db8bde9b0`. The candidate was then pushed within the ancestry of the integration branch.

The QA target is the final advertised remote head `5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8`, not the earlier initial integration-evidence commit `b4d1aee21406320cd0c91dd150aed34bf5148e2b`.

## Planned verification

1. Read `AGENTS.md`, `docs/handoffs/CURRENT.md`, `docs/workflow/LOCAL_FIRST_DELIVERY.md`, the complete Linear AHC-12 issue and comments, repository Product v0.6 plus v0.7–v0.9 amendments, acceptance criteria, approvals, Engineering evidence, UAT lock/result, health-safety/privacy policy, actual diff, CI workflow, and rollback plan.
2. Independently resolve the GitHub remote branch and provider status/check/Actions state for exact `5e4fc08`.
3. Verify candidate ancestry and byte identity of app, unit tests, UI tests, Xcode project, configurations, scripts, and workflow inputs between `2bca17f` and `5e4fc08`.
4. Verify locked-guide, wireframe, and complete approved high-fidelity package checksums.
5. On the exact pushed head, run:

```sh
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

6. Inspect the generated `.xcresult` independently for device/OS, result, unit/UI totals, durations, warnings, and first true failure.
7. Trace normal, denied/unavailable, empty, stale, partial/missing, offline, loading, failure, contradictory/anomalous, unsupported capability/device, deletion, boundary, accessibility, localization, performance, privacy, security, health-safety, rollback, provider CI, and release-readiness behavior as applicable to this synthetic-only slice.
8. Issue QA PASS only if every required criterion, automated check, provider CI gate, and regression check passes for the exact pushed integration commit.

## Stop and routing rules

- A required command failure, missing required provider CI, acceptance ambiguity, or unverified required criterion is QA FAIL.
- Product/app/test/configuration/project/script defects are not repaired by QA. They return to the Primary Orchestrator for Coding Engineer or Product routing.
- Any app or test repair creates a new candidate and requires a complete validation plus new exact-candidate Local UAT before another pushed-commit QA run.
- At most two unattended Engineering-to-QA repair loops are allowed. This is the initial QA run, before any repair loop.
- QA PASS would not authorize merge, Release, TestFlight, App Store submission, rollout, deployment, or healthy Production status.
