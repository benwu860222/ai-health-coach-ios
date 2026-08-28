---
artifact_id: AHC-12-EXACT-CANDIDATE-EVIDENCE-v0.9
issue: AHC-12
owner_role: coding-engineer
status: ready-for-human-local-uat
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
branch: codex/ahc-12-today-dashboard-v0.6
created_at: 2026-08-25
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.9 — exact-candidate Engineering evidence

## Candidate

- Commit: `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`
- Subject: `feat: implement AHC-12 baseline strips v0.9`
- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Local-only candidate; not pushed, merged, deployed, or released.
- Candidate app, test, configuration, project, and script scope is clean against HEAD after the exact-candidate run.

Candidate commit files (7; 405 insertions, 24 deletions):

1. `AIHealthCoach/Features/AppShellView.swift`
2. `AIHealthCoach/Resources/en.lproj/Localizable.strings`
3. `AIHealthCoach/Resources/zh-Hant.lproj/Localizable.strings`
4. `AIHealthCoachTests/DependencyBoundaryTests.swift`
5. `AIHealthCoachUITests/AppShellUITests.swift`
6. `docs/engineering/AHC-12/implementation-plan-v0.9.md`
7. `docs/engineering/AHC-12/pre-candidate-validation-v0.9.md`

The UAT guide lock and this self-referential evidence record are post-candidate documentation artifacts. They do not alter candidate app code, tests, configuration, project files, or scripts.

## Approved design integrity

- Approved Product/wireframe: v0.9 / `docs/design/AHC-12/today-dashboard-wireframe-v0.9/`.
- Approved visual package: `docs/design/AHC-12/high-fidelity-v0.5/`.
- Ben Wu approval: `docs/design/AHC-12/high-fidelity-v0.5/approvals/high-fidelity-v0.5-ben-wu-2026-08-25.md`.
- Screen manifest SHA-256: `656f96b8151be06f46a77ce39e6acc35864fae28a04b4e9e66770e988215e97f`.
- Image checksum verification: 339/339 PASS, 0 failures.
- Package manifest SHA-256: `7a711eeb142db6c0d46fa4c4dc2df5f6de00c88416fb23536cf6c17d3c490002`.
- Durable package checksum verification: 15/15 PASS, 0 failures.

## Exact-candidate validation

Required command, run against exact HEAD `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- AHC-7 scope guard: PASS
- Release clean build: PASS
- Debug build/test build: PASS
- Unit tests: 15/15 PASS, 0 failures
- UI tests: 23/23 PASS, 0 failures
- Automated total: 38/38 PASS, 0 failures
- UI suite duration: 446.250 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.25_22-52-47--0700.xcresult`

Coverage includes three ordered equal categorical slots, selected category/marker eligibility, deterministic Below/Usual/Above variants, missing/stale/excluded/unavailable no-marker behavior, Overnight Mixed outside the strip, exact destination routes and supported Today completion-state return, English/Traditional Chinese semantics, one row target, AX5 reflow semantics, raw-key prevention, inherited fail-closed/privacy behavior, and exactly 32 inherited Today fixtures.

## First-real-failure diagnosis and smallest repair

A sandbox-only compile probe encountered unavailable CoreSimulator/asset-catalog services before reaching an implementation result; it was not classified as a code failure. The first authorized complete command reached the Release compiler and failed because tuple-switch result branches in `TodayObservationFixture.state(for:)` lacked enough enum context for Swift inference. The smallest repair added explicit `TodayObservationState` return values without changing approved behavior or visuals. The complete pre-candidate command restarted from Release and passed, followed by the exact-candidate PASS above. No test was skipped, weakened, or deleted.

## UAT guide lock

- Guide: `docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.9.md`
- Guide SHA-256: `ce126182861333e7a937554eea8762b9750ee97f8c82ed86ebd8749db8bde9b0`
- Locked candidate: `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`
- Build ID: `AHC-12-local-2bca17f-debug-release`
- Human execution metadata, result, and attestation remain blank.

## Boundaries and limitations

- Deterministic synthetic/fail-closed presentation only; no real HealthKit, history/retention, provider, network, AI, or AHC-11 score execution.
- No new permissions, clinical claims, analytics, persistence migration, Concept B/C, Goal/nutrition visualization, or other-tab redesign.
- App locales remain English and Traditional Chinese; no in-app locale switch was added.
- Manual comprehension, perceived density, assistive-technology judgment, and control-versus-Concept-A timing require Ben Wu or his explicitly designated human tester.
- Engineering PASS is not Local UAT approval and does not authorize push.

## Migration and rollback

- Migration impact: none. No persistence schema, permission, entitlement, provider, or production-data change.
- Rollback: revert candidate commit `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`, rebuild both configurations, and rerun the complete repository check. Do not reuse this UAT lock or evidence for a changed commit.

## Workspace preservation

Concurrent Product, Design, QA, AHC-7, artifact-manifest, and orchestrator-owned `docs/handoffs/CURRENT.md` artifacts were preserved and excluded from the scoped candidate commit. Engineering did not edit those files.
