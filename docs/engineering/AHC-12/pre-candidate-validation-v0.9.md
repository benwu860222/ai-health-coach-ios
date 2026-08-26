---
artifact_id: AHC-12-PRE-CANDIDATE-VALIDATION-v0.9
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-pass
created_at: 2026-08-25
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.9 — pre-candidate validation

## Approved implementation boundary

- Product, acceptance criteria, decision amendment, and UAT draft: v0.9.
- Ben-approved wireframe: `docs/design/AHC-12/today-dashboard-wireframe-v0.9/`.
- Ben-approved visual package: `docs/design/AHC-12/high-fidelity-v0.5/`.
- Implementation is Concept A only and remains deterministic synthetic/fail-closed. It adds no HealthKit, retained history, AHC-11 score, provider, network, AI, permission, analytics, persistence-schema, Concept B/C, Goal/nutrition visualization, or other-tab redesign scope.

## Pre-candidate full validation

Required command:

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
- UI suite duration: 445.470 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.25_21-52-20--0700.xcresult`

Coverage includes exactly three ordered categorical positions, selected categorical state eligibility, deterministic Below/Usual/Above variants, missing/stale/excluded/unavailable no-marker semantics, Overnight Mixed outside the strip, exact routes and supported Today completion-state return, English/Traditional Chinese summaries, single-row accessibility grouping, AX5 target/reflow semantics, localization-key leakage, inherited safety/privacy behavior, and exactly 32 inherited Today fixtures.

## Design and static integrity

- `screen-checksums.sha256` SHA-256: `656f96b8151be06f46a77ce39e6acc35864fae28a04b4e9e66770e988215e97f`.
- Image checksum entries: 339/339 PASS.
- `package-checksums.sha256` SHA-256: `7a711eeb142db6c0d46fa4c4dc2df5f6de00c88416fb23536cf6c17d3c490002`.
- Durable package entries: 15/15 PASS.
- English/Traditional Chinese localization-key parity: PASS.
- `git diff --check`: PASS.

## First-real-failure diagnosis and smallest repair

A sandbox-only compile probe first encountered unavailable CoreSimulator/asset-catalog services before a code result; this was an environment boundary, not an implementation failure. The first authorized complete command reached the Release Swift compiler and failed because tuple-switch branches in `TodayObservationFixture.state(for:)` did not provide enough enum context. The smallest repair added explicit `TodayObservationState` return values without changing behavior or design. The complete command restarted from Release and passed in full as recorded above. No test was skipped, weakened, or deleted.

## Migration and rollback

- Migration impact: none; no persistence model, permission, entitlement, provider, or production-data change.
- Rollback: revert only the scoped v0.9 candidate commit, rebuild Release and Debug, and rerun the complete repository check. Any changed candidate requires new evidence and a new UAT lock.
