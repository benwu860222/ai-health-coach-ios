---
artifact_id: AHC-12-EXACT-CANDIDATE-0b59d4a-v0.6
issue: AHC-12
artifact_type: engineering-exact-candidate-evidence
owner_role: coding-engineer
status: ready-for-local-uat
version: v0.6
created_at: 2026-08-16
updated_at: 2026-08-16
candidate_commit: 0b59d4a75c69fe02562678cadfcf6205dd83d07b
design_version: high-fidelity-v0.2
build_id: AHC-12-local-0b59d4a-debug-release
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 exact local candidate evidence

## Candidate

- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Immutable local candidate: `0b59d4a75c69fe02562678cadfcf6205dd83d07b`
- Commit subject: `feat: implement AHC-12 Today dashboard v0.6`
- Push: **NOT AUTHORIZED / NOT PERFORMED**
- Scheme: `AIHealthCoach`
- Release build: generic iOS Simulator, `CODE_SIGNING_ALLOWED=NO`
- Debug test destination: `platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1`

## Exact changed-file scope

- `AIHealthCoach/Core/Models/DomainModels.swift`
- `AIHealthCoach/Features/AppShellView.swift`
- `AIHealthCoach/Resources/en.lproj/Localizable.strings`
- `AIHealthCoach/Resources/zh-Hant.lproj/Localizable.strings`
- `AIHealthCoachTests/DependencyBoundaryTests.swift`
- `AIHealthCoachUITests/AppShellUITests.swift`
- `docs/engineering/AHC-12/implementation-plan-v0.6.md`
- `docs/engineering/AHC-12/pre-candidate-validation-v0.6.md`

Concurrent Product, Design, QA, AHC-7 manifest, and `docs/handoffs/CURRENT.md` work was explicitly excluded from this commit and preserved.

## Exact-candidate validation

Command:

`AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh`

| Check | Result |
|---|---|
| Scope/secret/configuration guard | PASS |
| Production Release clean build / fail-closed compilation | PASS |
| Debug clean build and tests | PASS |
| Unit tests | PASS — 11 passed, 0 failed |
| UI tests | PASS — 11 passed, 0 failed |
| Combined automated tests | PASS — 22 passed, 0 failed |
| English / Traditional Chinese key parity | PASS — no differences |
| Git whitespace check | PASS |
| Approved screen checksum manifest | PASS — 155/155; manifest SHA-256 `e94205fd60ffc5ad04c47fbedaea218ced2a0f779d292101cac9f490d242b482` |
| Reconciled durable Design package | PASS — 168/168; manifest SHA-256 `d97c210e3083e4ffcc9221d50eff57a317fea0f058bd4848e72691ffff0a8acc` |

Exact-candidate xcresult:

`/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.16_21-44-49--0700.xcresult`

Runtime evidence is contained in the xcresult: deterministic fixture launches, native sheet interactions, plan completion/Undo, explicit status accessibility semantics, conservative/fail-closed state launches, Traditional Chinese navigation, Dark appearance, and AX5 nutrition scroll reachability.

## First real failure and repair

The first real implementation failure was a Release Swift compile error for the non-existent SwiftUI environment key `accessibilityContrast`. The smallest defensible repair changed it to the platform API `colorSchemeContrast`. The complete required command was rerun. Later failures were confined to new test-source/query targeting and were repaired without weakening or skipping coverage. A final audit then found that limited-state Adjust opened check-in rather than the approved context workflow; the route was corrected, a UI assertion was added, the candidate was amended, and the complete required command passed against the amended exact commit. The full sequence is preserved in `pre-candidate-validation-v0.6.md`.

## Candidate-locked UAT guide

- Guide: `docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.6.md`
- Locked guide SHA-256: `2651d7cabc77ea762442921e73ce160807797db572c126a07678e11162f1ee13`
- Candidate named by guide: `0b59d4a75c69fe02562678cadfcf6205dd83d07b`
- Human execution metadata and attestation remain blank.
- Guide status is candidate-locked awaiting human Local UAT; this Engineering evidence is not UAT PASS.

## Safety, privacy, and boundaries

- Debug health-like values are deterministic and persistently labeled synthetic.
- Production and ambiguous configuration compile to neutral unavailable/fail-closed Today behavior with no personal-looking values.
- No HealthKit import, type, entitlement, permission prompt, provider/AI request, network call, analytics, account, sensitive logging, or clinical claim was added.
- Visible and VoiceOver status semantics include data sufficiency, freshness, confidence meaning, and contributing signals; meaning also uses text and symbol/shape, not hue alone.
- Check-in, context, completion, and nutrition are intentionally session-only. No retention or persistence migration ships.

## Known limitations, migration, rollback

- AHC-11 computed recovery output remains out of scope; no numeric recovery algorithm or score is invented.
- Synthetic fixtures support review but do not represent a real HealthKit flow.
- Human visual comparison, VoiceOver/focus, accommodations, localization, and privacy execution remains required under the locked guide.
- Migration impact: none; no SwiftData schema, entitlement, permission, or retained-record change.
- Rollback: revert candidate `0b59d4a75c69fe02562678cadfcf6205dd83d07b`. No user-data migration or cleanup is needed.

## Engineering conclusion

Engineering implementation and exact-candidate automation are complete with no blocking Engineering defect. Local UAT may begin only through the locked guide and only Ben Wu or his explicitly designated human tester may record PASS/FAIL. GitHub push, QA, merge, Release, and deployment remain unauthorized.
