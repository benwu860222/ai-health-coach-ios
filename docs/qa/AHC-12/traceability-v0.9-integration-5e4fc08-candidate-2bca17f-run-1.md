---
artifact_id: AHC-12-qa-traceability-v0.9-5e4fc08-2bca17f-run-1
issue: AHC-12
artifact_type: qa-traceability
owner_role: qa-engineer
status: executed-fail
version: v1.0
created_at: 2026-08-29
updated_at: 2026-08-29
integration_commit: 5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
qa_run: 1
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 QA Traceability — Run 1

| Requirement or risk group | Independent exact-commit evidence | Result |
|---|---|---|
| Pushed identity and provenance | GitHub `ls-remote` resolves the branch to exact `5e4fc08`; `2bca17f` is an ancestor | PASS |
| Executable-input identity | Matching Git tree IDs for app `7822df2`, unit tests `9d969e0`, UI tests `4df69fe`, Xcode project `f641b9b`, configurations `e3a582c`, scripts `13ee017`, and `.github` `d05a021` | PASS |
| UAT entry gate | Ben Wu's durable result names candidate `2bca17f`, Build ID, guide v0.9, and exact guide checksum | PASS |
| Product/design integrity | Wireframe SVG/PNG hashes match; high-fidelity manifest hashes match; 339/339 PNG and 15/15 durable package entries verify | PASS |
| Release build | Required command clean Release build | PASS |
| Debug build and unit tests | Debug test build completes; 15 unit tests pass, 0 fail | PASS |
| UI automation | 22 pass, 1 fail; `testTodayContextIsPurposeFirstFixedChoiceAndNeverShowsAdjust` fails at `AppShellUITests.swift:215` | **FAIL — QA-AUTO-001** |
| Normal hierarchy/one plan/check-in | Automated normal fixture, check-in, One Plan, completion, context, Why, observations, goals, nutrition, and human UAT coverage | PASS except the failed context-flow regression |
| Denied/unavailable/unsupported capability | Neutral denied/unavailable fixtures, typed unavailable adapters, manual Apple Health fallback, no permission inference | PASS for synthetic scope |
| Empty/no-goals/more-than-three | Deterministic empty and no-goal fixtures plus first-three/overflow route UI coverage | PASS |
| Partial/missing/stale/excluded | Partial Why semantics and missing/stale/excluded no-marker fixtures are covered in source/unit/UI checks | PASS |
| Offline/loading/failure/AI disabled/kill switch | Deterministic fixture enumeration and UI addressability coverage; no network/provider path exists | PASS |
| Contradictory/anomalous/user-device conflict | Fail-closed classification and UI fixture coverage; Dark contradictory state included | PASS |
| Observation visualization/routes | Three equal categories, no-marker states, Overnight outside strip, exact routes, return state, and unavailable route covered | PASS |
| Accessibility | VoiceOver summaries, one-row identifiers, AX5 target/reflow semantics, English/zh-Hant, and approved human UAT evidence | PASS for tested criteria; no automated screenshot/visual-regression proof |
| Localization/appearance | Both `.strings` files lint; exact key parity unit test passes; bilingual, Dark, AX5 UI coverage passes | PASS |
| Deletion/retention boundary | Shipping check-in/context/nutrition persistence is prohibited; in-memory Goal store removal unit coverage passes; no Production personal data is authorized | PASS for current nonpersistent synthetic slice |
| Privacy/security | Scope guard passes; expanded source scan finds no HealthKit/CloudKit/PhotosUI/network/permission/entitlement/provider/secret/logging path | PASS for current synthetic slice |
| Health safety | Conservative fixture classification, fixed non-escalatory context choices, bounded wellness copy, and prohibited-output source review | PASS except context UI regression prevents full automated gate |
| Performance | UI suite takes 53,008.823 seconds; several tests take 24 minutes to 3h21m; CI timeout is 30 minutes; no explicit p95 dashboard-render test exists | **FAIL — QA-PERF-001** |
| Screenshot tests | Linear explicitly requires screenshot tests for key states; exact unit/UI test blobs contain no `XCTAttachment`, `XCUIScreen`, screenshot, or snapshot test | **FAIL — QA-TEST-001** |
| Linear scope/workflow state | Linear remains Backlog with only `role:engineering`; its recovery-score AC conflicts with approved no-prominent-score/AHC-11 boundary and no comments resolve it | **FAIL — QA-SCOPE-001** |
| GitHub CI | Exact SHA has zero statuses, zero check-runs, and zero Actions runs; workflow triggers only PRs and pushes to `main` | **FAIL — QA-CI-001** |
| Durable current status | `CURRENT.md` still names `b4d1aee` as QA target/advertised head rather than final remote `5e4fc08`, and says there is no active integration blocker | **FAIL — QA-DOC-001** |
| Rollback | No migration; documented revert of `2bca17f` plus complete rebuild/test is technically adequate but not executed | PASS as a plan only |
| Release readiness | Required automation, CI, acceptance, performance, and status gates fail | FAIL; merge and Release remain unauthorized |

## Exact automated totals

- Release: PASS.
- Debug build: PASS; Debug test action: FAIL.
- Unit: 15 passed, 0 failed.
- UI: 22 passed, 1 failed.
- Combined: 37 passed, 1 failed, 0 skipped, 0 expected failures.
- UI suite duration: 53,008.823 seconds.
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.28_02-27-16--0700.xcresult`.
