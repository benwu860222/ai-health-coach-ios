# AI Health Coach iOS project instructions

## Product

Build a native iOS fitness and lifestyle coach that translates Apple Health signals into understandable daily recovery, training, and nutrition guidance. Use SwiftUI, SwiftData, and HealthKit. Treat Android as out of scope for the MVP.

The Linear project `AI Health Coach iOS` in team `AI Health Coach` (`AHC`) is the source of truth for product scope and workflow state.

## Delivery workflow

Use `$software-delivery-dispatcher` for backlog, feature, bug, QA, release, and scheduled-delivery work.

Route new feature work sequentially:

1. `product_manager` defines scope, non-goals, metrics, risks, acceptance criteria, a versioned feature-specific User Testing Guide, annotated wireframes, and visual renders.
2. Product Owner Ben Wu reviews the versioned wireframes and visual renders. Only Ben's explicit approval may add `gate:visual-approved`; silence, general encouragement, or an agent decision is never approval.
3. `coding_engineer` implements the explicitly approved design version in an isolated branch and records test evidence.
4. `qa_engineer` verifies the actual candidate independently and returns PASS or FAIL. Agent QA is technical evidence and cannot approve human acceptance.
5. Ben, or a human tester explicitly designated by Ben, manually executes the versioned User Testing Guide against the linked build and records UAT PASS or FAIL.
6. Release automation acts only after every required gate, including human UAT, passes on the exact release candidate.

Use Linear labels:

- `role:product`, `role:engineering`, `role:qa`
- `gate:product-specified`, `gate:visual-approved`, `gate:ready-for-dev`
- `gate:ready-for-qa`, `gate:qa-passed`, `gate:ready-for-uat`, `gate:uat-approved`, `gate:release-approved`
- `risk:health-safety`

For human-readable ticket titles and comments, use `[Product Manager]`, `[Coding Engineer]`, or `[QA Engineer]` as a prefix that matches the role label. Treat the `role:*` label—not the title prefix—as the machine-routing source of truth. Linear issue keys such as `AHC-5` are team-generated identifiers, not role names.

Do not infer readiness from a label alone. Verify the linked specification, commit, checks, QA evidence, and provider state.

Before Engineering starts, every user-visible feature must link a versioned design package under `docs/design/AHC-<id>/` and a feature-specific guide under `docs/user-testing/`. Show the wireframes and visual renders to Ben in the conversation and wait for explicit approval of the named version. If implementation must deviate from the approved design, stop and return to Product review.

Agents must never impersonate a human tester, fill the tester attestation, infer UAT approval, or add `gate:uat-approved` without a manual execution record from Ben or his explicitly designated tester. A user-visible or visual change invalidates prior visual approval; any candidate commit change invalidates prior QA and UAT evidence for the new candidate.

## Safety and privacy invariants

- Provide fitness and lifestyle guidance only; never diagnose or treat.
- Use personal baselines and expose confidence, missing data, freshness, and contributing signals.
- Prefer conservative fallbacks when evidence is missing, contradictory, anomalous, or low confidence.
- Request only HealthKit types that have an approved, plain-language product purpose.
- Keep raw HealthKit data on device unless a reviewed requirement explicitly permits minimized transmission.
- Never embed provider API keys or privileged service credentials in the iOS app.
- Strip unnecessary image metadata and require confirmation before saving estimated meal macros.
- Never present meal estimates as laboratory-accurate.
- Keep analytics, logs, crash reports, and issue comments free of raw health data and user meal images.
- Support user data deletion and document retention behavior before collecting Production data.

## Production invariants

- Never bypass required tests, branch protections, signed-build verification, or independent QA.
- Never auto-merge a commit different from the one QA verified.
- Never merge a user-visible feature before Ben or his designated human tester records UAT PASS against the exact linked build and guide version.
- Require TestFlight smoke testing before App Store Production submission.
- Require monitoring, a recommendation kill switch, and a tested rollback path.
- Prefer phased release and stop rollout automatically on configured health thresholds.
- Report submission, approval, rollout, and healthy deployment as distinct states.

## Current official references

- HealthKit authorization: https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data
- HealthKit privacy: https://developer.apple.com/documentation/healthkit/protecting-user-privacy
- StoreKit testing: https://developer.apple.com/documentation/StoreKit/testing-at-all-stages-of-development-with-xcode-and-the-sandbox
- OpenAI image inputs: https://developers.openai.com/api/docs/guides/images-vision
