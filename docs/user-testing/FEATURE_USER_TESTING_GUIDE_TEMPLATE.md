# AHC-<id> — <Feature> User Testing Guide

## Metadata

- Linear issue:
- Guide version:
- Approved design version:
- Build or TestFlight version:
- Commit SHA:
- Product owner: Ben Wu
- Designated tester:
- Test date:

## Purpose and user value

Describe what the feature enables and the user problem it solves.

## Scope

List the behavior included in this test.

## Non-goals

List behavior explicitly excluded from this candidate.

## Preconditions

- Required device and OS:
- Installation instructions:
- Account requirements:
- Permissions:
- Test fixtures or data:
- Network state:
- Feature flags:

## Privacy and safety instructions

- State whether synthetic or real data may be used.
- Do not capture or upload sensitive health or personal data unless the guide explicitly requires and permits it.
- Record permission withdrawal, data reset, and deletion steps where applicable.
- Verify the approved fitness/lifestyle disclaimer and conservative health-safety fallback.

## Approved visual references

- Wireframes and version:
- Visual renders and version:
- Product Owner approval record:

## Test scenarios

| ID | Priority | Preconditions | Steps | Expected result | Required evidence | Result | Evidence link | Notes |
|---|---|---|---|---|---|---|---|---|
| UAT-01 | Required |  |  |  | Screenshot |  |  |  |

Include every applicable area:

- happy path and first run
- empty, loading, error, retry, offline, stale, and invalid states
- permission denied and partial permission
- Traditional Chinese and English
- Dynamic Type, VoiceOver, Reduce Motion, and color-independent meaning
- destructive actions and deletion
- privacy/network boundaries and health-safety fallback
- adjacent-flow regression

## Evidence rules

Specify required screenshots, recordings, timestamps, logs, and redaction rules. Evidence must not unnecessarily expose health or personal data.

## Exit criteria

- Every Required scenario is PASS.
- No unresolved blocking defect exists.
- Tested build matches the recorded commit and approved design.
- Tester attestation is complete.

## Defect report template

- Scenario ID:
- Build and commit:
- Device and OS:
- Expected:
- Actual:
- Reproduction steps:
- Evidence:
- Severity:

## Execution record

Record PASS, FAIL, or BLOCKED for every scenario in the table above.

## Tester attestation

I confirm that I personally executed the required scenarios against the recorded build and that the results above are accurate.

- Tester:
- Date:
- Final result: PASS / FAIL

## Retest history

| Date | Build/commit | Tester | Scenarios retested | Result |
|---|---|---|---|---|
