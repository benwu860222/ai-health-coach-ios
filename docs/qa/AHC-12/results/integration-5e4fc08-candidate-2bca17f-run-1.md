---
artifact_id: AHC-12-qa-result-5e4fc08-2bca17f-run-1
issue: AHC-12
artifact_type: qa-result
owner_role: qa-engineer
status: executed-fail
result: QA-FAIL
version: v1.0
created_at: 2026-08-29
updated_at: 2026-08-29
integration_commit: 5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8
initial_integration_evidence_commit: b4d1aee21406320cd0c91dd150aed34bf5148e2b
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
design_version: high-fidelity-v0.5
build_id: AHC-12-local-2bca17f-debug-release
qa_run: 1
engineering_to_qa_repair_loop: 0
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Independent QA Result — Run 1

## Outcome

**QA FAIL.** GitHub independently advertises exact pushed integration head `5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8`, and the embedded UAT-approved candidate is unchanged, but the complete required command fails, provider CI is absent, the complete Linear acceptance/workflow state is contradictory, required screenshot tests are absent, automation performance is not release-ready, and durable current status names the wrong final QA head. No QA PASS is issued.

## Exact execution

```sh
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

- Exit: `65`
- Scope guard: PASS
- Release clean build: PASS
- Debug build: PASS; Debug test action: FAIL
- Unit: 15 passed, 0 failed
- UI: 22 passed, 1 failed
- Total: 37 passed, 1 failed, 0 skipped, 0 expected failures
- Device: iPhone 17 Pro simulator, iOS 26.3.1 build 23D8133, arm64
- UI suite duration: 53,008.823 seconds
- First true test error: `AppShellUITests.swift:215: Failed to swipe up Target Application 'com.aihealthcoach.ios': Timed out while synthesizing event.`
- Failing test: `AppShellUITests/testTodayContextIsPurposeFirstFixedChoiceAndNeverShowsAdjust()`
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.28_02-27-16--0700.xcresult`
- Independent `xcresulttool` summary: Failed, 37 passed / 1 failed.

## Defect QA-AUTO-001 — Required exact-commit UI regression fails

- Severity: **BLOCKER**
- Affected criteria: `gate:ready-for-qa`, `gate:qa-passed`; AC07-09–AC07-12; AC08-06–AC08-07; UAT09-16 inherited context regression; complete-required-command gate.
- Immutable evidence:
  - Integration commit: `5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8`.
  - UI-test blob: `759b30ea5425986fae650f2784fe43fcf1c04eb6`.
  - Exact xcresult above identifies failure at `AppShellUITests.swift:215` in `testTodayContextIsPurposeFirstFixedChoiceAndNeverShowsAdjust()`.
- Reproduction:
  1. Check out exact `5e4fc08` with no executable-input changes.
  2. Run the exact required command above on iPhone 17 Pro / iOS 26.3.1.
  3. Wait for the context-flow test; observe event synthesis timeout on `app.swipeUp()` after selecting Pain or injury.
- Expected: The swipe completes, Apply is reachable, the conservative override appears, and all 23 UI tests pass.
- Actual: Swipe event synthesis times out; the test fails and the required command exits 65.
- Impact: The independently required regression gate is red. The Pain/injury context path is not proven on the pushed commit.
- Smallest repair routing: Coding Engineer diagnoses the first real app-idle/event-synthesis failure, makes only the smallest deterministic app/test repair, and reruns the complete command. QA must not weaken or delete the safety-flow assertion.

## Defect QA-PERF-001 — UI suite exceeds CI budget and has multi-hour stalls

- Severity: **HIGH**
- Affected criteria: Product success measure p95 cached dashboard render ≤1 second; release readiness; `.github/workflows/ios-ci.yml` 30-minute timeout; reliable regression execution.
- Immutable evidence:
  - Exact xcresult reports UI suite duration 53,008.823 seconds.
  - Examples: visible-output localization 12,066.314s; Settings origins 8,636.823s; baseline variants 7,520.854s; several logs report app event-loop idle/animations notifications not received.
  - Workflow blob `ebd2962e197ea4945ffd0ea6f87accb7baf6f4ab`, line 14, sets `timeout-minutes: 30`.
- Reproduction:
  1. Run the exact command on the specified simulator.
  2. Inspect the xcresult test tree and durations.
  3. Compare 53,008.823 seconds with the provider job's 1,800-second timeout.
- Expected: Deterministic UI automation finishes within the configured CI budget without event-loop stalls, and performance acceptance has explicit evidence.
- Actual: The UI suite takes approximately 14h43m, with individual tests lasting up to 3h21m; no explicit p95 dashboard-render assertion exists.
- Impact: A similarly behaving provider run cannot complete within CI, and app-versus-runner performance is not isolated sufficiently for release readiness.
- Smallest repair routing: Coding Engineer performs first-real-stall diagnosis, records whether the cause is app idling, simulator state, test polling, or environment suspension, and stabilizes the smallest responsible layer without weakening coverage. Rerun the complete command within the declared budget and add scoped performance evidence.

## Defect QA-CI-001 — No exact-head GitHub CI evidence

- Severity: **BLOCKER**
- Affected criteria: `gate:ready-for-qa`; `gate:qa-passed`; Local-First exact-pushed-commit CI; release provenance.
- Immutable target: `5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8` on `refs/heads/codex/ahc-12-today-dashboard-v0.6`.
- Reproduction:
  1. Query `GET /repos/benwu860222/ai-health-coach-ios/commits/5e4fc08.../status`; observe `total_count: 0` and no contexts.
  2. Query the exact commit check-runs endpoint; observe `total_count: 0`.
  3. Query Actions runs for the branch; observe `total_count: 0`.
  4. Inspect workflow blob `ebd2962...`, lines 3–6; pushes run only on `main`, while no PR exists to provide a pull-request run.
- Expected: Required GitHub CI completes successfully for exact pushed integration head `5e4fc08`.
- Actual: No status, check-run, or Actions run exists for the exact SHA.
- Impact: Provider-side provenance is absent; QA PASS and release readiness are impossible.
- Smallest repair routing: Primary Orchestrator routes the CI trigger/publication defect to Coding Engineer, preserving the UAT-approved executable candidate. Any new pushed integration head requires exact-head QA again.

## Defect QA-SCOPE-001 — Linear source of truth is stale and conflicts with approved Product

- Severity: **BLOCKER**
- Affected criteria: repository source-of-truth rule; acceptance traceability; gate labels/workflow state; Linear recovery-score acceptance versus repository AC-02 and AC09-17.
- Immutable provider evidence at QA time:
  - Linear AHC-12 title: `[Coding Engineer] Build Today Dashboard and Recommendations`.
  - Status: `Backlog`; labels: `role:engineering`, `Feature`; comments: none; no QA/UAT/gate labels.
  - Linear acceptance requires `Show recovery score, confidence, top contributing signals, and data freshness` and `Include screenshot tests for key states`.
  - Approved Product deliberately prohibits a prominent numeric score and keeps AHC-11/numeric score out of v0.9.
- Reproduction:
  1. Fetch complete Linear issue AHC-12 including relations/releases and list its comments.
  2. Compare its status, labels, and acceptance criteria with the approved v0.6/v0.9 Product and the QA phase recorded in the repository.
- Expected: The source-of-truth issue identifies the current approved scope, dependencies, exact phase/gates, and non-conflicting acceptance criteria.
- Actual: Linear says Backlog/Engineering, lacks the delivery gates, still requires a recovery score, and has no update/comment reconciling the approved no-score dependency boundary.
- Impact: QA cannot prove which conflicting score requirement governs or that the issue is actually ready for QA.
- Smallest repair routing: Primary Orchestrator routes scope reconciliation to Product/Ben as needed and updates Linear durably. A metadata-only correction does not require new UAT; a decision to add a user-visible score requires renewed Product/Design approval, implementation, candidate validation, and UAT.

## Defect QA-TEST-001 — Required screenshot tests are absent

- Severity: **MEDIUM**
- Affected criterion: Linear AHC-12 acceptance `Include screenshot tests for key states`; repository AC-19 screenshot-testable states; visual regression readiness.
- Immutable evidence:
  - Unit-test blob `d475ddfca528056c5694e8f0355823b7983ce839`.
  - UI-test blob `759b30ea5425986fae650f2784fe43fcf1c04eb6`.
  - Exact source search returns no `XCTAttachment`, `XCUIScreen`, screenshot, or snapshot-test implementation. Existing UI tests assert element state/labels/frames only.
- Reproduction:
  1. Inspect both exact test blobs.
  2. Search for screenshot capture/attachment or visual snapshot comparison APIs.
  3. Observe no screenshot tests or golden-image comparisons for key states.
- Expected: Key normal, conservative/fail-closed, Dark, bilingual, and AX5 states have deterministic screenshot regression tests as required by Linear.
- Actual: No screenshot tests exist.
- Impact: Visual regressions can pass semantic UI assertions and the explicit Linear acceptance criterion is unmet.
- Smallest repair routing: Coding Engineer adds the smallest deterministic screenshot-test set for approved key states without changing Product visuals, then reruns the complete command.

## Defect QA-DOC-001 — Current status names the wrong final pushed QA target

- Severity: **LOW**
- Affected criterion: Local-First current-status update contract and exact-candidate traceability.
- Immutable evidence: `docs/handoffs/CURRENT.md` blob `5e51698da493e2739704916ef2e3f9436a3cb712`, lines 76, 83–84, 90–97, names `b4d1aee` as the pushed/active QA target and says there is no active integration blocker, while GitHub advertises final head `5e4fc08` and this QA run found blockers.
- Reproduction:
  1. Resolve the remote branch; observe `5e4fc08`.
  2. Read `CURRENT.md`; observe its active target is `b4d1aee`.
- Expected: The sole current-status entry point names final exact pushed head `5e4fc08`, the embedded UAT candidate, current QA result, blockers, and next owner.
- Actual: It names the earlier head and pre-QA blocker state.
- Impact: A new agent can verify the wrong integration commit or infer the gate is healthier than it is.
- Smallest repair routing: Primary Orchestrator updates its owned `CURRENT.md`; QA intentionally does not edit it.

## Additional independent checks

- Remote identity, ancestry, and executable/test/project/configuration/script/workflow equivalence: PASS.
- Guide/wireframe/high-fidelity integrity: PASS.
- Localization files: PASS lint and automated key parity.
- Privacy/security scope: PASS for synthetic-only scope; no prohibited runtime, permission, network, provider, analytics, logging, or secret path found.
- Health-safety source behavior: PASS for reviewed deterministic fallbacks; the failed UI context regression keeps the overall gate red.
- Rollback: adequate no-migration plan; not executed.
- No Product source, Design, Engineering, UAT, `CURRENT.md`, manifest, app, or test file was modified by QA.

## Repair, UAT, and authorization

Under the current Linear acceptance criteria, **a new candidate and new exact-candidate Local UAT are required** because satisfying screenshot coverage and any app/test stabilization changes candidate test inputs. CI/Linear/current-status-only corrections would not by themselves invalidate the embedded executable candidate, but every new pushed integration SHA still requires independent exact-head QA.

This is initial QA run 1; zero Engineering-to-QA repair loops have been consumed before routing this failure. Two unattended repair loops remain. A third QA failure requires Ben Wu's decision.

Merge, TestFlight, App Store submission, Release, rollout, deployment, and Production remain **NOT AUTHORIZED**.
