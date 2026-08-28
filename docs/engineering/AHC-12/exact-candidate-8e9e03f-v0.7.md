---
artifact_id: AHC-12-EXACT-CANDIDATE-EVIDENCE-v0.7
issue: AHC-12
owner_role: coding-engineer
status: ready-for-human-local-uat
candidate_commit: 8e9e03f9b9a150b86b66c034a959f7475384d39a
branch: codex/ahc-12-today-dashboard-v0.6
created_at: 2026-08-19
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.7 — exact-candidate Engineering evidence

## Candidate

- Commit: `8e9e03f9b9a150b86b66c034a959f7475384d39a`
- Subject: `fix: implement AHC-12 Today UAT repair v0.7`
- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Local-only candidate; not pushed, merged, deployed, or released.
- Candidate source/test/configuration scope was clean against HEAD before and after the exact-candidate run.

Candidate commit files (8; 454 insertions, 76 deletions):

1. `AIHealthCoach/Core/Models/DomainModels.swift`
2. `AIHealthCoach/Features/AppShellView.swift`
3. `AIHealthCoach/Resources/en.lproj/Localizable.strings`
4. `AIHealthCoach/Resources/zh-Hant.lproj/Localizable.strings`
5. `AIHealthCoachTests/DependencyBoundaryTests.swift`
6. `AIHealthCoachUITests/AppShellUITests.swift`
7. `docs/engineering/AHC-12/pre-candidate-validation-v0.7.md`
8. `docs/engineering/AHC-12/uat-repair-plan-v0.7.md`

The UAT guide lock and this self-referential evidence record are post-candidate documentation artifacts. They do not alter candidate app code, tests, configuration, project files, or scripts.

## Approved design integrity

- Approved visual package: `docs/design/AHC-12/high-fidelity-v0.3/`
- Ben Wu approval: `docs/design/AHC-12/high-fidelity-v0.3/approvals/high-fidelity-v0.3-ben-wu-2026-08-18.md`
- Screen manifest SHA-256: `be7e4ca6c3885b508886ce35b2f6ca40d436b52fa488a811c83044831fe2caf1`
- Screen checksum verification: 231/231 PASS, 0 failures.
- Package manifest SHA-256: `27732b9b5bed8d502a6bd25bb1b89082b9e3b60021990fee77002f06e56d0c86`
- Durable package checksum verification: 246/246 PASS, 0 failures.

## Exact-candidate validation

Required command, run against exact HEAD `8e9e03f9b9a150b86b66c034a959f7475384d39a`:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- AHC-7 scope guard: PASS
- Release clean build: PASS
- Debug build/test build: PASS
- Unit tests: 13/13 PASS, 0 failures
- UI tests: 15/15 PASS, 0 failures
- Automated total: 28/28 PASS, 0 failures
- UI suite duration: 320.985 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.19_00-02-44--0700.xcresult`

Coverage includes the fixed compact menu workflows, atomic Save/Cancel/Skip behavior, fixed-choice conservative context flow, symmetric plan actions, completion/Undo, Goals terminology/navigation, locale parity and visible/VoiceOver localization-key leakage, existing accessibility semantics, fail-closed boundaries, and exactly 32 deterministic Today fixtures.

## First-real-failure diagnosis and smallest repairs

The first pre-candidate failure was a Swift compiler type-check timeout in a new localization-key unit test caused by one large concatenated expression. The smallest repair was splitting it into explicitly typed arrays; the complete command was restarted.

Subsequent complete reruns exposed and repaired, without skipping or weakening coverage:

- a key-leak assertion that incorrectly treated a normal sentence ending in `today.` as an internal key (tightened to require an identifier after the dot);
- UI element lookup constraints for content below a lazy list fold (targeted scroll/query repairs);
- XCTest's 128-character direct-identifier limit (label predicate query);
- a genuine limited-state VoiceOver localization leak (dynamic status fields now resolve fail-closed to localized text with a generic localized fallback).

All repairs were followed by complete command reruns. The final pre-candidate run and the exact-candidate run both passed.

## UAT guide lock

- Guide: `docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.7.md`
- Guide SHA-256: `4369169cb6e043ab9e8fed839a1b8963c1fc00b073d5b9dab41a8da2bcf0f497`
- Locked candidate: `8e9e03f9b9a150b86b66c034a959f7475384d39a`
- Build ID: `AHC-12-local-8e9e03f-debug-release`
- Human execution metadata and attestation remain blank.

## Boundaries and limitations

- Deterministic synthetic/fail-closed data only; no real HealthKit, provider, network, or AI execution.
- No new permissions, clinical claims, analytics, or other-tab redesign.
- Both app locales are English and Traditional Chinese; no in-app locale switch was added.
- Runtime and manual assistive-technology judgment still require Ben Wu or his explicitly designated human tester.
- This Engineering PASS is not Local UAT approval and does not authorize push.

## Migration and rollback

- Migration impact: none. No persistence schema, permission, entitlement, provider, or production-data change.
- Rollback: revert candidate commit `8e9e03f9b9a150b86b66c034a959f7475384d39a`, rebuild both configurations, and rerun the complete repository check. Do not reuse this UAT lock or evidence for a changed commit.

## Workspace preservation

Concurrent Product, Design, QA, AHC-7, and orchestrator-owned `docs/handoffs/CURRENT.md` artifacts were preserved and excluded from the scoped candidate commit. Engineering did not edit `CURRENT.md`.
