---
artifact_id: AHC-12-EXACT-CANDIDATE-d0ba49d-CI-FOLLOW-UP-v0.9
issue: AHC-12
owner_role: coding-engineer
status: ready-for-human-local-uat
repair_loop: 1
candidate_commit: d0ba49dec72ce719719ea12100e23023423c5c6f
parent_integration_commit: e5fc18780acdbf35925b1f6b9073a8555347e886
prior_uat_candidate: 29045ea3ed93dc823072dd55b4433318b6481424
github_actions_run: 33299047808
created_at: 2026-08-30
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 exact candidate — CI ripgrep follow-up

## Candidate identity and scope

- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Exact local candidate: `d0ba49dec72ce719719ea12100e23023423c5c6f`
- Parent integration commit: `e5fc18780acdbf35925b1f6b9073a8555347e886`
- Prior UAT-approved executable candidate: `29045ea3ed93dc823072dd55b4433318b6481424`
- Publication status: local only; not pushed
- Candidate commit files:
  - `.github/workflows/ios-ci.yml`
  - `docs/engineering/AHC-12/ci-ripgrep-follow-up-pre-candidate-v0.9.md`
- Candidate commit diff: 113 insertions, 1 deletion across 2 files.

No app source, unit/UI test, Xcode project, configuration, repository script, Product, Design, QA, human UAT result, CURRENT, or AHC-7 artifact is part of the candidate.

## First true failure and repair

GitHub Actions run `33299047808` exited 127 before Release build or tests because the macOS runner did not provide the repository-required `rg` executable:

```text
AHC-7 scope guard: required tool 'rg' (ripgrep) is not installed or not on PATH.
```

The repair adds one fail-closed workflow setup step before the unchanged repository check:

- Pin upstream ripgrep to `14.1.1`.
- Select only supported official `x86_64-apple-darwin` or `aarch64-apple-darwin` archives; reject any other architecture.
- Download over HTTPS/TLS with transfer failure handling.
- Verify the architecture-specific embedded SHA-256 before extraction.
- Add only the verified temporary install directory to the job PATH.
- Require the installed binary to report exactly `ripgrep 14.1.1`.
- Record `rg --version` alongside the Xcode toolchain.

Pinned archive digests:

- x86_64: `fc87e78f7cb3fea12d69072e7ef3b21509754717b746368fd40d88963630e2b3`
- arm64: `24ad76777745fbff131c8fbc466742b011f925bfa4fffa2ded6def23b5b937be`

The workflow's triggers, read-only permission, 30-minute timeout, failure artifact upload, and exact `scripts/check.sh` build/test command remain unchanged. No guard, test, or safety assertion was skipped or weakened.

## Workflow/static verification

- Workflow YAML parse: PASS
- Extracted installer shell syntax: PASS
- Exact installer execution in a temporary arm64 runner harness: PASS
- Archive SHA-256 verification: PASS
- Installed result: `ripgrep 14.1.1 (rev 4649aa9700)`
- Build-and-test step still invokes `scripts/check.sh`: PASS
- `timeout-minutes: 30` unchanged: PASS
- Candidate `git diff --check`: PASS

The first local harness attempt failed before exercising the workflow because the harness had not created its simulated GitHub-provided `RUNNER_TEMP` directory. Creating that harness prerequisite made the exact extracted installer pass; no workflow change resulted from this harness-only setup error.

## Complete validation before candidate creation

Command:

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- Scope guard: PASS
- Release clean build: PASS
- Debug build/test: PASS
- Unit: 15 passed, 0 failed
- UI: 23 passed, 0 failed
- Automated total: 38 passed, 0 failed
- UI suite duration: 453.861 seconds
- Debug test action elapsed: 509.561 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.30_00-25-32--0700.xcresult`

## Complete exact-HEAD validation

The same complete command was rerun with `HEAD` equal to `d0ba49dec72ce719719ea12100e23023423c5c6f`.

Result: PASS (exit 0)

- Scope guard: PASS
- Release clean build: PASS
- Debug build/test: PASS
- Unit: 15 passed, 0 failed
- UI: 23 passed, 0 failed
- Automated total: 38 passed, 0 failed
- UI suite duration: 447.689 seconds
- Debug test action elapsed: 481.073 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.30_00-35-24--0700.xcresult`
- Independent `xcresulttool` summary: Passed; 38 passed, 0 failed, 0 skipped, 0 expected failures; iPhone 17 Pro / iOS 26.3.1 / arm64.

## Candidate-locked human guide

- Guide: `docs/user-testing/AHC-12/today-dashboard-uat-ci-follow-up-v0.9-d0ba49d.md`
- SHA-256: `f2396ba01acb14eff88d3f1e6606a1f73da782e629364ed606564c1d866dbe17`
- Human execution and attestation fields: intentionally blank

Because a workflow input changed after the prior human approval, renewed Local UAT must reference this exact candidate and guide before publication. Engineering automation does not constitute human UAT.

## Boundaries, migration, limitations, and rollback

- Runtime/data boundary remains deterministic synthetic/fail-closed; no HealthKit, provider, network, AI, permission, or privacy behavior changed.
- Migration impact: none.
- Known limitation: GitHub-hosted runner execution of this candidate is intentionally pending publication authorization after renewed exact-candidate Local UAT.
- Rollback: revert candidate `d0ba49dec72ce719719ea12100e23023423c5c6f` and rerun the complete required command.
- Push, merge, deployment, and Release are not authorized by this record.
- Concurrent Product, QA, CURRENT, UAT result, and AHC-7 working-tree artifacts were preserved and excluded.
