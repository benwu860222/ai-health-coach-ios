---
artifact_id: AHC-12-CI-RIPGREP-FOLLOW-UP-PRE-CANDIDATE-v0.9
issue: AHC-12
owner_role: coding-engineer
status: pre-candidate-validation-pass
repair_loop: 1
source_integration_commit: e5fc18780acdbf35925b1f6b9073a8555347e886
source_candidate_commit: 29045ea3ed93dc823072dd55b4433318b6481424
github_actions_run: 33299047808
created_at: 2026-08-30
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 CI ripgrep follow-up — pre-candidate validation

## First true failure

GitHub Actions run `33299047808` triggered on the intended integration branch, then failed with exit 127 before any Release build or test:

```text
AHC-7 scope guard: required tool 'rg' (ripgrep) is not installed or not on PATH.
```

The workflow assumed the runner image supplied a repository-required tool. `scripts/check.sh` and `scripts/scope_guard.sh` behaved correctly and were not changed.

## Minimal repair

Only `.github/workflows/ios-ci.yml` changes:

- Install upstream ripgrep `14.1.1` before selecting Xcode and running the unchanged repository check.
- Select the official macOS archive for `x86_64` or `arm64`; fail closed on any other runner architecture.
- Restrict download transport to HTTPS/TLS, retry transient transfer failures, and embed the official SHA-256 for each supported archive.
- Verify the archive with `shasum -a 256 -c` before extraction.
- Add only the verified temporary install directory to the GitHub Actions PATH and verify `ripgrep 14.1.1` before continuing.
- Record `rg --version` with the Xcode toolchain.

Official upstream archive checksums:

- `ripgrep-14.1.1-x86_64-apple-darwin.tar.gz`: `fc87e78f7cb3fea12d69072e7ef3b21509754717b746368fd40d88963630e2b3`
- `ripgrep-14.1.1-aarch64-apple-darwin.tar.gz`: `24ad76777745fbff131c8fbc466742b011f925bfa4fffa2ded6def23b5b937be`

The workflow still covers pull requests and pushes to `main` and `codex/ahc-12-today-dashboard-v0.6`; `timeout-minutes: 30`, `scripts/check.sh`, failure artifact upload, and read-only contents permission are unchanged.

## Installer and static verification

- YAML parse: PASS.
- Extracted installer shell syntax: PASS.
- Exact extracted installer execution in a temporary arm64 runner harness: PASS.
- Archive digest verification: PASS.
- Installed version: `ripgrep 14.1.1 (rev 4649aa9700)`.
- Required Build-and-test step present: PASS.
- 30-minute timeout unchanged: PASS.
- `git diff --check`: PASS.

## Complete pre-candidate validation

```bash
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

Result: PASS (exit 0)

- Scope guard: PASS
- Release clean build: PASS
- Debug build/test: PASS
- Unit tests: 15 passed, 0 failed
- UI tests: 23 passed, 0 failed
- Automated total: 38 passed, 0 failed
- UI suite duration: 453.861 seconds
- Complete Debug test action elapsed: 509.561 seconds
- xcresult: `/var/folders/1q/z68ly8n17_v92pqjc9ddnybh0000gn/T/ai-health-coach-derived-data/Logs/Test/Run-AIHealthCoach-2026.08.30_00-25-32--0700.xcresult`

## Boundaries and authorization

- No app, unit/UI test, project, configuration, script, Product, Design, QA, UAT result, CURRENT, or AHC-7 artifact changed.
- No test, safety assertion, scope guard, branch trigger, timeout, or protection was bypassed or weakened.
- Migration impact: none.
- Rollback: revert the workflow repair candidate and rerun the complete required command.
- This workflow change invalidates the previous candidate lock. A new exact candidate and renewed human Local UAT PASS are required before push; merge, deployment, and Release remain unauthorized.
