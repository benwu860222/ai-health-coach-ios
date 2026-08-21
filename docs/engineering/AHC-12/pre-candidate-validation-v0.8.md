---
artifact_id: AHC-12-PRE-CANDIDATE-VALIDATION-v0.8
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-pass
created_at: 2026-08-21
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard v0.8 — pre-candidate validation

## Approved implementation boundary

- Product and acceptance-criteria amendment: v0.8.
- Approved wireframe: `docs/design/AHC-12/today-dashboard-wireframe-v0.8/`.
- Approved visual package: `docs/design/AHC-12/high-fidelity-v0.4/`.
- Ben Wu visual approval: `docs/design/AHC-12/high-fidelity-v0.4/approvals/high-fidelity-v0.4-ben-wu-2026-08-21.md`.
- Implementation remains deterministic synthetic/fail-closed. It adds no HealthKit, provider, network, AI, permission, analytics, persistence-schema, or other-tab redesign scope.

## Pre-candidate full validation

Required command:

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
- UI suite duration: 369.575 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.21_16-01-46--0700.xcresult`

Coverage includes the standard-size compact equal-width action row and AX5 reflow, completion/Undo hierarchy, fixed-choice conservative Adapt plan flow, exact Observation routes and neutral unavailable fallback, individual Goal states and overflow, Why used/not-used semantics, localization-key leakage prevention, both locales, accessibility, fail-closed boundaries, and the inherited exactly 32 deterministic Today fixtures.

## Design and static integrity

- `screen-checksums.sha256` SHA-256: `e84cdbbe9d066fee85e7e042ca0c8319bac90bb4c360a037f4e79d7052ac1657`.
- Screen checksum entries: 285/285 PASS.
- `package-checksums.sha256` SHA-256: `79e6e94a90cb63f36af0117cd05aed1696fc8176953ced946f849dd2bdd2ed19`.
- Durable package entries: 301/301 PASS.
- English/Traditional Chinese localization-key parity: PASS.
- `git diff --check`: PASS.

## First-real-failure diagnosis and repair history

The first real implementation failure was a Swift compiler error because the new `Observation` type shadowed Swift's `Observation` module used by the SwiftData `@Model` macro. The smallest repair renamed the local mapping type to `TodayObservation`; Debug compilation then passed.

The first complete command ran Release, Debug, and all 14 unit tests successfully, then reported three UI failures. Two were ambiguous `Done` lookups after the approved plan action introduced another visible Done button; tests were scoped to the established settings semantic identifier/navigation context. The third showed the action layout reflowing at the simulator's real logical content width and then exposed intrinsic unequal accessibility frames. The layout was calibrated to measured localized labels and available compact width, and each label was allowed to expand into an equal slot. A focused standard/equal-width/AX5 test passed, followed by the complete successful rerun recorded above. No test was skipped, weakened, or deleted.

## Migration and rollback

- Migration impact: none; no persistence model, permission, entitlement, provider, or production-data change.
- Rollback: revert only the scoped v0.8 candidate commit, rebuild Release and Debug, and rerun the complete repository check. Any changed candidate requires a new UAT lock and evidence.
