# Delivery state model

| Linear state | Owner | Exit evidence |
|---|---|---|
| Backlog | Product | Selected and prioritized |
| Todo | Product or Engineering | Approved specification and `gate:ready-for-dev` |
| In Progress | Engineering | Implementation commit, green required checks, and `gate:ready-for-qa` |
| In Review | QA | Independent PASS evidence or a defect handback |
| Done | Release | Verified App Store rollout state and post-release health |

## Release gate

Production automation may merge and submit only when all of these refer to the same commit:

- accepted Linear specification
- green required CI checks
- no unresolved critical or high defects
- independent QA PASS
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
