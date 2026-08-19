---
artifact_id: AHC-12-PRE-CANDIDATE-VALIDATION-v0.7
issue: AHC-12
artifact_type: engineering-validation-evidence
owner_role: coding-engineer
status: passed-awaiting-exact-candidate
version: v0.7
created_at: 2026-08-18
updated_at: 2026-08-18
candidate_commit: null
design_version: high-fidelity-v0.3
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 v0.7 pre-candidate validation

Required command:

`AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh`

## Repair log

1. First real failure: new unit-test compilation timed out while type-checking one large concatenated required-localization-key expression. Smallest repair: split it into explicitly typed intermediate arrays; no assertion or coverage was removed.
2. The first localization regression predicate treated ordinary sentence-final “today.” as an internal key. Smallest repair: require a post-dot identifier segment.
3. New UI assertions initially queried below-fold child identifiers before SwiftUI materialized them. Smallest repair: use the native localized action label or bounded scrolling; behavior assertions remain intact.
4. XCTest rejected direct lookup of the approved purpose sentence because it exceeds the framework's 128-character identifier limit. Smallest repair: query `label` through an explicit predicate.
5. Runtime regression coverage then found a genuine limited-state VoiceOver defect: the combined accessibility label exposed raw dynamically constructed localization keys. Smallest repair: resolve all four limited-state fields through the fail-closed localization boundary and use localized generic safety copy if resolution fails.

The complete required command was restarted after each repair. No failing test was hidden, skipped, deleted, or weakened.

## Design integrity

- `screen-checksums.sha256`: PASS — 231/231; manifest SHA-256 `be7e4ca6c3885b508886ce35b2f6ca40d436b52fa488a811c83044831fe2caf1`.
- `package-checksums.sha256`: PASS — 246/246; manifest SHA-256 `27732b9b5bed8d502a6bd25bb1b89082b9e3b60021990fee77002f06e56d0c86`.

## Final pre-candidate result

- Scope/secret/configuration guard: PASS.
- Production Release clean build / fail-closed compilation: PASS.
- Debug clean build/test: PASS.
- Unit: PASS — 13 passed, 0 failed.
- UI: PASS — 15 passed, 0 failed.
- Combined: PASS — 28 passed, 0 failed.
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.18_23-55-02--0700.xcresult`.
