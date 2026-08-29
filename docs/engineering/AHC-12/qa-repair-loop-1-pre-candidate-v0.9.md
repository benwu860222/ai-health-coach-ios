---
artifact_id: AHC-12-QA-REPAIR-LOOP-1-PRE-CANDIDATE-v0.9
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-validation-pass
qa_run: 1
repair_loop: 1
source_integration_commit: 5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8
source_candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
design_version: high-fidelity-v0.5
created_at: 2026-08-29
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 QA repair loop 1 — pre-candidate validation

## Defects and first true root cause

QA Run 1 failed at `AppShellUITests.swift:215` while the test synthesized an application-wide `swipeUp()` after selecting the fixed `Pain or injury` choice. The swipe was not itself a safety requirement and targeted the entire application rather than the context sheet that owns the Apply control. The first true automation defect was therefore an unbounded, overly broad scroll gesture at the safety-flow boundary. The test still had to prove that Pain/injury reaches the conservative override and can never raise plan intensity.

The QA xcresult's 53,008.823-second UI duration was not reproduced. Its multi-hour per-test durations were inconsistent with the same deterministic operations and with fresh simulator execution. A fresh focused repair test completed in 9.954 seconds, and the complete fresh UI suite completed in 448.014 seconds. This evidence isolates the extreme QA duration to host/simulator suspension or event-service unavailability during that run rather than an app computation path. No timeout was raised and no test was removed or weakened.

## Smallest repair

- Replace the application-wide swipe in the Pain/injury test with a bounded helper that scrolls only the identified context sheet, at slow velocity, at most three times, and fails if the identified Apply control does not become hittable.
- Preserve the fixed-choice, no-free-text, Pain/injury selection, conservative override, and explicit `This context can only lower today's intensity.` assertions.
- Retain deterministic `XCTAttachment` screenshots from existing tests for normal English, fail-closed Dark, Production-ambiguous fail-closed, Traditional Chinese Dark AX5, and Pain/injury conservative override states. No approved visual changed.
- Extend the existing GitHub Actions push trigger to `codex/ahc-12-today-dashboard-v0.6` while retaining pull-request coverage, `main`, the complete `scripts/check.sh` command, and the 30-minute timeout.

## Pre-candidate validation

Required command:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- Scope guard: PASS
- Release clean build: PASS
- Debug build/test: PASS
- Unit tests: 15 passed, 0 failed
- UI tests: 23 passed, 0 failed
- Automated total: 38 passed, 0 failed
- UI suite duration: 448.014 seconds (7m 28.014s), within the 30-minute CI job budget
- Complete test action elapsed: 463.837 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.29_00-20-53--0700.xcresult`

Focused Pain/injury result: PASS, 1/1, 9.954 seconds; xcresult `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Test-AIHealthCoach-2026.08.29_00-20-11--0700.xcresult`.

## Screenshot attachment evidence

The complete xcresult exported five named PNG attachments:

| State | SHA-256 |
|---|---|
| `today-normal-en` | `916f856b73a28311e9a8bc1281b938e71d2311f6bdbf762e2640731c41832ee9` |
| `today-fail-closed-dark` | `0aa848e62b7e2862c117c24e8113af807515b4d6e0a7c0f80d9078fe6d9e4bc6` |
| `today-fail-closed-production-ambiguous` | `badbb13bb0f65dcf01b971b924937fe493086e86c63d3a3e91aacbce1498e626` |
| `today-nutrition-zh-Hant-dark-AX5` | `e558efa1c026b11eb1bc232474097acaf265bb1af8a1d1580e9f9f441404b908` |
| `today-pain-injury-conservative-override` | `0be6b4900adadf80b86e8c94a97118856144c43799b511d5f136d038a3570800` |

Export manifest SHA-256: `a8e4cf4048cd6fc76587b0034d078d2207d453109bafcea8f6ffed7c95ca631c`. The two additional text attachments were XCTest-generated issue descriptions for a non-failing native Menu runtime warning; they are not screenshot evidence.

## Boundaries, migration, and rollback

- No app source, Product, Design, localization, fixture, persistence, permission, HealthKit, network, AI, or provider behavior changed.
- No migration impact.
- Candidate test/workflow changes invalidate prior UAT and QA for the repaired candidate.
- Rollback is a scoped revert of the repair candidate followed by the complete required command; historical candidate `2bca17f` and QA Run 1 evidence remain immutable.
- Push, merge, deployment, and Release are not authorized. A new exact-candidate Local UAT PASS is required before publication.
