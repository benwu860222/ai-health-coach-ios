# Delivery Documentation Standard

## Principle

Every Product Manager, UI/UX Designer, Coding Engineer, QA Engineer, human tester, security/privacy reviewer, and Release owner output must be archived in GitHub and linked from a feature manifest. A conversational statement or Linear label without repository evidence cannot pass a gate.

## Required structure

```text
docs/
  features/AHC-<id>/{README.md,artifact-manifest.yaml}
  product/AHC-<id>/{discovery.md,specification.md,acceptance-criteria.md,decision-log.md}
  design/AHC-<id>/{flow.md,design-v<version>.md,wireframes/,high-fidelity-v<version>/,renders/}
  engineering/AHC-<id>/{implementation-plan.md,implementation-evidence.md,test-evidence/,rollback-plan.md}
  adr/NNNN-<decision>.md
  qa/AHC-<id>/{test-plan.md,traceability.md,results/}
  user-testing/AHC-<id>/{guide-v<version>.md,results/}
  security/AHC-<id>/security-review.md
  privacy/AHC-<id>/privacy-review.md
  operations/{monitoring.md,incident-response.md,recommendation-kill-switch.md,rollback-runbook.md}
  releases/app-store/<marketing-version>/
```

The feature `artifact-manifest.yaml` is the canonical index. It references original artifacts; it must not duplicate or invent their evidence.

## Mandatory artifacts by owner

| Owner | Required repository evidence |
|---|---|
| Product Manager | Discovery, specification, acceptance criteria, decision log, user flow, low-fidelity wireframes, UAT guide draft |
| UI/UX Designer | Dated trend research with sources, design system/tokens, per-screen high-fidelity Light/Dark renders, states, accessibility/localization decisions, assets, interaction and engineering handoff specifications |
| Product Owner | Separate exact wireframe and complete high-fidelity visual approval or rejection records naming the artifact versions; human tester designation when delegated |
| Coding Engineer | Implementation plan, applicable ADRs, implementation evidence, exact-commit test evidence, rollback plan |
| QA Engineer | Test plan, acceptance-criteria traceability, immutable exact-commit result for every run |
| Human tester | Locked guide execution, device/OS/build, scenario results, redacted evidence, personal attestation |
| Security/Privacy | Feature review whenever health data, permissions, storage, deletion, photos, network, AI, identity, billing, or analytics change |
| Release owner | Version manifest, readiness, changelog, App Store metadata/privacy, health-safety review, signing provenance, TestFlight, submission, rollout and post-release evidence |

## Artifact metadata

Every Markdown artifact begins with YAML front matter containing:

```yaml
artifact_id: AHC-<id>-<type>-<version>
issue: AHC-<id>
artifact_type: <type>
owner_role: <role>
status: draft | in-review | approved | executed | failed | superseded | released
version: <immutable version>
created_at: YYYY-MM-DD
updated_at: YYYY-MM-DD
candidate_commit: null
design_version: null
build_id: null
data_classification: synthetic-only | confidential | restricted
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts: []
```

Executed evidence also records executor, timestamp, result, exact candidate/build, evidence links, and SHA-256 for binary evidence. Approval evidence records authority, scope, source link, and exact approval text.

## Versioning and immutability

- Drafts may be revised in place only while unapproved and unexecuted.
- Approved or executed artifacts are immutable. Changes create a new version; the old version remains and is marked superseded.
- Do not name artifacts `final` or `latest`; use explicit versions, full commit SHAs, run numbers, build IDs, and dates.
- A candidate commit change invalidates prior QA and UAT applicability to the new candidate.
- A user-visible change invalidates prior visual approval.
- Binary evidence records SHA-256. Large artifacts use Git LFS when configured.
- Never store real HealthKit records, meal photos, personal data, secrets, credentials, receipts, or unredacted sensitive logs in GitHub.

## Gate evidence mapping

| Gate | Minimum immutable repository evidence |
|---|---|
| `gate:product-specified` | Product set, design package draft, and feature UAT guide |
| `gate:wireframe-approved` | Versioned low-fidelity wireframes plus Ben Wu's exact approval record |
| `gate:visual-design-ready-for-review` | Complete per-screen high-fidelity review package; no approval implied |
| `gate:visual-approved` | Complete named high-fidelity version plus Ben Wu's exact approval record covering every in-scope screen/state |
| `gate:ready-for-dev` | Complete manifest, wireframe and visual approvals, and no blocking Product/Design decision |
| `gate:ready-for-local-testing` | Local Engineering build/test evidence, exact candidate, rendered app, and locked guide |
| `gate:ready-for-qa` | Engineering set, PR, exact commit, and green CI evidence |
| `gate:qa-passed` | Test plan, traceability, and exact-commit QA PASS |
| `gate:ready-for-uat` | Locked guide, named tester, exact signed build and commit |
| `gate:uat-approved` | Human execution record, evidence, and tester attestation |
| `gate:release-approved` | Security/privacy, TestFlight, signing, App Store, operations, rollback, and rollout package |

No Agent may create Product Owner visual approval or human tester attestation on a person's behalf.
