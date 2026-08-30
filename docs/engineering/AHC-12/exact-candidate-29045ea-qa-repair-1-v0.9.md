---
artifact_id: AHC-12-EXACT-CANDIDATE-QA-REPAIR-1-v0.9
issue: AHC-12
owner_role: coding-engineer
status: ready-for-human-local-uat
candidate_commit: 29045ea3ed93dc823072dd55b4433318b6481424
branch: codex/ahc-12-today-dashboard-v0.6
qa_run: 1
repair_loop: 1
created_at: 2026-08-29
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 QA repair loop 1 — exact-candidate Engineering evidence

## Candidate and scope

- Exact local candidate: `29045ea3ed93dc823072dd55b4433318b6481424`
- Subject: `test: repair AHC-12 QA automation`
- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Parent exact pushed QA Run 1 head: `5e4fc087147a81d8b9dfd803aa51c8379e3dd6f8`
- Historical UAT-approved app candidate: `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`
- Local-only; not pushed, merged, deployed, or released.

Candidate commit files:

1. `.github/workflows/ios-ci.yml`
2. `AIHealthCoachUITests/AppShellUITests.swift`
3. `docs/engineering/AHC-12/qa-repair-loop-1-pre-candidate-v0.9.md`

There is no app source, unit-test, project, configuration, script, localization, Product, Design, QA, CURRENT, or AHC-7 change in the candidate. This exact-candidate record and locked guide are post-candidate documentation and do not alter executable/test/workflow inputs.

## First true root cause and repair

QA-AUTO-001 occurred when the Pain/injury test performed an application-wide `swipeUp()` after choosing the fixed safety option. The generic application target was broader than the owning context sheet and the gesture had no bound. The smallest repair targets the identified context sheet, scrolls slowly at most three times, and explicitly fails unless the identified Apply control becomes hittable. It preserves and strengthens the required checks: fixed choice, no free text, Pain/injury selection, conservative override, and visible `This context can only lower today's intensity.` text.

QA-PERF-001's 53,008.823-second UI duration was not reproducible. Fresh runs completed the UI suite in 448.014 seconds pre-candidate and 450.739 seconds on exact candidate. The multi-hour prior durations were therefore attributable to host/simulator suspension or event-service unavailability during the QA run, not a deterministic app computation path. The 30-minute CI timeout was retained.

QA-TEST-001 is covered by five retained named PNG `XCTAttachment` screenshots from existing deterministic assertions. QA-CI-001 is repaired by adding this exact integration branch to the workflow push trigger while preserving `pull_request`, `main`, the required check script, and the 30-minute job timeout.

## Exact-candidate validation

Required command run against exact HEAD `29045ea3ed93dc823072dd55b4433318b6481424`:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- AHC-7 scope guard: PASS
- Release clean build: PASS
- Debug build/test: PASS
- Unit tests: 15 passed, 0 failed
- UI tests: 23 passed, 0 failed
- Automated total: 38 passed, 0 failed, 0 skipped, 0 expected failures
- UI suite duration: 450.739 seconds (7m 30.739s)
- Complete Debug test action elapsed: 468.409 seconds (7m 48.409s)
- CI budget margin: 1,331.591 seconds under the retained 1,800-second timeout
- Device: iPhone 17 Pro simulator, iOS 26.3.1 build 23D8133, arm64
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.29_00-30-50--0700.xcresult`

The focused repaired Pain/injury test also passed before the complete runs: 1 passed, 0 failed, 9.954 seconds.

## Exact-candidate screenshot evidence

`xcresulttool export attachments` verified these five named PNGs in the exact-candidate xcresult:

| State | SHA-256 |
|---|---|
| `today-normal-en` | `916f856b73a28311e9a8bc1281b938e71d2311f6bdbf762e2640731c41832ee9` |
| `today-fail-closed-dark` | `0aa848e62b7e2862c117c24e8113af807515b4d6e0a7c0f80d9078fe6d9e4bc6` |
| `today-fail-closed-production-ambiguous` | `badbb13bb0f65dcf01b971b924937fe493086e86c63d3a3e91aacbce1498e626` |
| `today-nutrition-zh-Hant-dark-AX5` | `e558efa1c026b11eb1bc232474097acaf265bb1af8a1d1580e9f9f441404b908` |
| `today-pain-injury-conservative-override` | `b45c1928ab91c388473fed59853a451cd5c960f60ac936f149d1a7e044a5bb8c` |

Exact export manifest SHA-256: `d6f65cd1b2aeb27fff8c729d3d9090c81e664eb90d4147fd207e50887bb2489a`.

## Approved design integrity

- Approved high-fidelity package: `docs/design/AHC-12/high-fidelity-v0.5/`
- Screen manifest verification: 339/339 PASS; SHA-256 `656f96b8151be06f46a77ce39e6acc35864fae28a04b4e9e66770e988215e97f`
- Durable package verification: 15/15 PASS; SHA-256 `7a711eeb142db6c0d46fa4c4dc2df5f6de00c88416fb23536cf6c17d3c490002`
- No approved visual or runtime UI code changed.

## UAT lock

- Candidate-specific guide: `docs/user-testing/AHC-12/today-dashboard-uat-repair-loop-1-v0.9.md`
- Guide SHA-256: `97a47df82cc7d5c90bf086ddd6a9d1b911a09ff5831b0f73c81ef8478f7ae881`
- Build ID: `AHC-12-local-29045ea-qa-repair-1-debug-release`
- Human execution metadata, result, and attestation remain blank.
- Prior UAT for `2bca17f` is historical and does not approve `29045ea`.

## Boundaries, migration, rollback, and workspace preservation

- Synthetic/fail-closed scope remains unchanged; no HealthKit, permission, provider, network, AI, clinical, analytics, logging, persistence, or Production-data path was added.
- Migration impact: none.
- Rollback: revert `29045ea3ed93dc823072dd55b4433318b6481424`, then rerun the complete required command. Do not reuse this guide or evidence for a changed commit.
- Concurrent Product scope reconciliation, QA Run 1 evidence, orchestrator-owned CURRENT, AHC-7 manifest, and unrelated files were preserved and excluded.
- GitHub push is not authorized until renewed exact-candidate human Local UAT PASS. Merge, deployment, and Release remain unauthorized.
