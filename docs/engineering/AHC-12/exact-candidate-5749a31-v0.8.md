---
artifact_id: AHC-12-EXACT-CANDIDATE-EVIDENCE-v0.8
issue: AHC-12
owner_role: coding-engineer
status: ready-for-human-local-uat
candidate_commit: 5749a311d907ebfb2b58de2c5cf0124142152983
branch: codex/ahc-12-today-dashboard-v0.6
created_at: 2026-08-21
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.8 — exact-candidate Engineering evidence

## Candidate

- Commit: `5749a311d907ebfb2b58de2c5cf0124142152983`
- Subject: `fix: implement AHC-12 Today UAT repair v0.8`
- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Local-only candidate; not pushed, merged, deployed, or released.
- Candidate app, test, configuration, project, and script scope was clean against HEAD after the exact-candidate run.

Candidate commit files (7; 544 insertions, 71 deletions):

1. `AIHealthCoach/Features/AppShellView.swift`
2. `AIHealthCoach/Resources/en.lproj/Localizable.strings`
3. `AIHealthCoach/Resources/zh-Hant.lproj/Localizable.strings`
4. `AIHealthCoachTests/DependencyBoundaryTests.swift`
5. `AIHealthCoachUITests/AppShellUITests.swift`
6. `docs/engineering/AHC-12/pre-candidate-validation-v0.8.md`
7. `docs/engineering/AHC-12/uat-repair-plan-v0.8.md`

The UAT guide lock and this self-referential evidence record are post-candidate documentation artifacts. They do not alter candidate app code, tests, configuration, project files, or scripts.

## Approved design integrity

- Approved visual package: `docs/design/AHC-12/high-fidelity-v0.4/`
- Ben Wu approval: `docs/design/AHC-12/high-fidelity-v0.4/approvals/high-fidelity-v0.4-ben-wu-2026-08-21.md`
- Screen manifest SHA-256: `e84cdbbe9d066fee85e7e042ca0c8319bac90bb4c360a037f4e79d7052ac1657`
- Screen checksum verification: 285/285 PASS, 0 failures.
- Package manifest SHA-256: `79e6e94a90cb63f36af0117cd05aed1696fc8176953ced946f849dd2bdd2ed19`
- Durable package checksum verification: 301/301 PASS, 0 failures.

## Exact-candidate validation

Required command, run against exact HEAD `5749a311d907ebfb2b58de2c5cf0124142152983`:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- AHC-7 scope guard: PASS
- Release clean build: PASS
- Debug build/test build: PASS
- Unit tests: 14/14 PASS, 0 failures
- UI tests: 20/20 PASS, 0 failures
- Automated total: 34/34 PASS, 0 failures
- UI suite duration: 363.211 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.21_16-10-30--0700.xcresult`

Coverage includes the default compact equal-width action row and AX5/long-content reflow; completion/Undo; fixed-choice, never-increasing Adapt flow; exact Observation destinations and neutral route failure; distinct Goal rows, counts, overflow, and truthful root fallback; Why used/not-used semantics; raw localization-key regression; English and Traditional Chinese; accessibility; fail-closed boundaries; and the inherited exactly 32 deterministic Today fixtures.

## First-real-failure diagnosis and smallest repairs

The first real implementation failure was a Swift compiler error because the new local `Observation` type shadowed Swift's `Observation` module used by SwiftData's `@Model` macro. The smallest repair renamed the mapping type to `TodayObservation`; Debug compilation then passed.

The first complete command then reported three UI failures after Release, Debug, and all 14 unit tests passed. Two were ambiguous settings `Done` queries introduced by the approved plan action label and were repaired by scoping to established semantic identifiers/navigation context. The third revealed that the plan actions reflowed at the simulator's real logical content width and subsequently exposed intrinsic unequal accessibility frames. The layout was calibrated to measured localized labels and compact available width, and labels were allowed to fill equal slots. The focused default/equal-width/AX5 test passed, the complete pre-candidate rerun passed, and the exact-candidate rerun above passed. No test was skipped, weakened, or deleted.

One pre-commit static check found a trailing blank line in this pre-candidate evidence document. That documentation-only whitespace was removed before the candidate commit; the staged diff then passed `git diff --check`.

## UAT guide lock

- Guide: `docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.8.md`
- Guide SHA-256: `8a6aa9f27d093987ac8a2c00d239f19ec22519030f96b490f06ec4374042ce0e`
- Locked candidate: `5749a311d907ebfb2b58de2c5cf0124142152983`
- Build ID: `AHC-12-local-5749a31-debug-release`
- Human execution metadata, result, and attestation remain blank.

## Boundaries and limitations

- Deterministic synthetic/fail-closed data only; no real HealthKit, provider, network, or AI execution.
- No new permissions, clinical claims, analytics, persistence migration, or other-tab redesign.
- App locales remain English and Traditional Chinese; no in-app locale switch was added.
- Runtime and manual assistive-technology judgment still require Ben Wu or his explicitly designated human tester.
- Engineering PASS is not Local UAT approval and does not authorize push.

## Migration and rollback

- Migration impact: none. No persistence schema, permission, entitlement, provider, or production-data change.
- Rollback: revert candidate commit `5749a311d907ebfb2b58de2c5cf0124142152983`, rebuild both configurations, and rerun the complete repository check. Do not reuse this UAT lock or evidence for a changed commit.

## Workspace preservation

Concurrent Product, Design, QA, AHC-7, and orchestrator-owned `docs/handoffs/CURRENT.md` artifacts were preserved and excluded from the scoped candidate commit. Engineering did not edit `CURRENT.md`.
