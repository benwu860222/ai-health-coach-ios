# Delivery state model

| Linear state | Owner | Exit evidence |
|---|---|---|
| Backlog | Product | Selected and prioritized |
| Todo | Product | Specification, testing guide, versioned wireframes/renders, and Ben's explicit visual approval |
| In Progress | Engineering | Implementation commit, green required checks, and `gate:ready-for-qa` |
| In Review | QA, then human tester | Agent QA PASS, testable build, and manual UAT PASS from Ben or his designated tester |
| Done | Release | Verified App Store rollout state and post-release health |

## Human-in-the-loop product gates

The required positive gates are:

1. `gate:product-specified`: acceptance criteria, non-goals, risks, design package, and a feature-specific User Testing Guide are complete.
2. `gate:visual-approved`: Ben explicitly approved the named wireframe/render version after reviewing it. Agents cannot grant or infer this gate.
3. `gate:ready-for-dev`: both prior gates exist, the guide is linked, and no blocking product/design decision remains.
4. `gate:ready-for-qa`: Engineering links the exact PR commit and green required checks.
5. `gate:qa-passed`: independent Agent QA passes the exact commit. This is not human acceptance.
6. `gate:ready-for-uat`: an exact human-testable build, designated tester, locked guide version, and commit are cross-linked.
7. `gate:uat-approved`: Ben or a tester explicitly designated by Ben personally executes the guide and records UAT PASS.
8. `gate:release-approved`: all technical, human, safety, privacy, signing, deployment, and operational evidence passes.

Missing evidence is a failed gate. Before `gate:uat-approved`, a user-visible feature must remain unmerged. A TestFlight candidate that needs integration must use a candidate release branch rather than merging to the Production branch first.

### Visual approval record

The Product Manager must show Ben the versioned wireframes and visual renders in the conversation. Approval must identify the issue and design version. A durable Linear record must include the approved artifact links, states/locales, exceptions, date, and Ben's exact approval words. “Looks good,” silence, or general permission to continue is not sufficient unless it explicitly approves the named version for implementation.

### Human UAT record

Ben is the default tester. Another human may test only after Ben records their name, scope, build, and authority to report PASS or FAIL. The tester must use the feature-specific guide, record device/OS, build/commit, results for every required scenario, evidence links, observations, and a personal attestation. Agents may prepare the guide and summarize results but may not execute or attest final UAT.

### Gate invalidation

- A user-visible behavior or visual change invalidates `gate:visual-approved` and `gate:ready-for-dev` until Ben approves a new design version.
- Any candidate commit change invalidates `gate:qa-passed`, `gate:ready-for-uat`, and `gate:uat-approved` for the new candidate.
- Agent QA failure returns the issue to Engineering. Human UAT failure also returns it to Engineering and requires both QA and UAT on the repaired candidate.

## Release gate

Production automation may merge and submit only when all of these refer to the same commit:

- accepted Linear specification
- green required CI checks
- no unresolved critical or high defects
- independent QA PASS
- Ben or his designated human tester completed the versioned User Testing Guide and recorded UAT PASS
- privacy and health-safety verification
- signed artifact provenance
- TestFlight smoke-test evidence
- App Store metadata and privacy disclosures
- monitoring, alerting, rollback, and AI recommendation kill switch

Missing evidence is a failed gate, not an assumption.

## Bounded repair loop

QA may return a candidate to Engineering twice during one unattended run. On the third failure, stop automation, preserve evidence, and request a human product or engineering decision.

# Local engineering check

AHC-7 uses one required local command from a macOS host with Xcode 16.4 and the iOS 18.5 Simulator installed:

```bash
./scripts/check.sh
```

The command first builds the fail-closed Production configuration, then builds Debug and runs the unit and UI test targets on an iPhone 16 Pro simulator. It writes only Xcode build/test evidence to a temporary Derived Data directory; fixtures contain no user or health data.

The Linux workspace cannot execute Xcode. Engineers may run `./scripts/scope_guard.sh` there for the bounded-scope and secret checks, but that is not a substitute for the required macOS build and tests.
