# AI Health Coach iOS project instructions

## Product

Build a native iOS fitness and lifestyle coach that translates Apple Health signals into understandable daily recovery, training, and nutrition guidance. Use SwiftUI, SwiftData, and HealthKit. Treat Android as out of scope for the MVP.

The Linear project `AI Health Coach iOS` in team `AI Health Coach` (`AHC`) is the source of truth for product scope and workflow state.

## Delivery workflow

Use `$software-delivery-dispatcher` for backlog, feature, bug, QA, release, and scheduled-delivery work.

The parent Desktop Codex Project task is the Primary Software Delivery Orchestrator and the only agent that reports consolidated status or requests decisions from Ben Wu. It routes the project-scoped agents in `.codex/agents/`, keeps dependent delivery phases sequential, and follows [`docs/workflow/LOCAL_FIRST_DELIVERY.md`](docs/workflow/LOCAL_FIRST_DELIVERY.md). Agents return results to the Orchestrator; Ben must never be asked to relay messages between agents.

Read [`docs/handoffs/CURRENT.md`](docs/handoffs/CURRENT.md) before delivery work. It is the sole current-status entry point and must be updated on every phase, exact-candidate, evidence, blocker, action-owner, or authorization change. Owner-specific folders hold historical evidence; a conversation or label is never gate evidence.

Route new feature work sequentially:

1. `product_manager` defines scope, non-goals, metrics, risks, acceptance criteria, a versioned feature-specific User Testing Guide, user flows, information architecture, and annotated low-fidelity wireframes.
2. Product Owner Ben Wu reviews the named low-fidelity wireframe version. Only Ben's explicit approval may add `gate:wireframe-approved`.
3. `ui_ux_designer` researches current native-platform design conventions, defines the design system and interaction details, and produces a separate high-fidelity render for every in-scope screen and required state. Research sources, design tokens, assets, accessibility decisions, and handoff specifications must be archived with the versioned design package.
4. Product Owner Ben Wu reviews the complete named high-fidelity design version. Only Ben's explicit approval may add `gate:visual-approved`; silence, general encouragement, partial-screen approval, or an agent decision is never approval.
5. `coding_engineer` implements only the explicitly approved high-fidelity design version in an isolated local development branch, records automated-test evidence, and announces `gate:ready-for-local-testing` with a versioned testing guide.
6. Ben, or a human tester explicitly designated by Ben, manually executes the guide using local Xcode and the appropriate iOS, watchOS, or other Apple-platform simulator/device. Local UAT PASS or FAIL must reference the exact candidate.
7. Only after local UAT approval may the candidate be pushed as a GitHub integration candidate. CI and `qa_engineer` then independently verify the exact pushed commit.
8. Release automation acts only after every required gate passes on the exact release candidate.

Build or automated-test failure automatically routes to `coding_engineer` for first-real-failure diagnosis, the smallest defensible repair, and the complete required rerun. Human UAT failure also returns to Engineering. QA failure may make two unattended Engineering-to-QA repair loops; the third QA failure requires Ben's decision.

The local-first phase order, evidence gates, invalidation rules, environment boundaries, and required user-facing status banners are defined in `docs/workflow/LOCAL_FIRST_DELIVERY.md`. GitHub integration begins only after exact-candidate Local UAT approval. Before that approval, push is not authorized. Merge and Production remain unauthorized until exact-candidate QA and Release gates pass.

Use Linear labels:

- `role:product`, `role:design`, `role:engineering`, `role:qa`
- `gate:product-specified`, `gate:wireframe-approved`, `gate:visual-design-ready-for-review`, `gate:visual-approved`, `gate:ready-for-dev`
- `gate:ready-for-local-testing`, `gate:uat-approved`, `gate:ready-for-qa`, `gate:qa-passed`, `gate:release-approved`
- `risk:health-safety`

For human-readable ticket titles and comments, use `[Product Manager]`, `[UI/UX Designer]`, `[Coding Engineer]`, or `[QA Engineer]` as a prefix that matches the role label. Treat the `role:*` label—not the title prefix—as the machine-routing source of truth. Linear issue keys such as `AHC-5` are team-generated identifiers, not role names.

Do not infer readiness from a label alone. Verify the linked specification, commit, checks, QA evidence, and provider state.

Before Engineering starts, every user-visible feature must link a versioned low-fidelity wireframe package, a complete high-fidelity visual package under `docs/design/AHC-<id>/`, and a feature-specific guide under `docs/user-testing/`. Show the wireframes first and the later high-fidelity screen renders to Ben in the conversation as separate review gates. Every in-scope screen must have an approved high-fidelity render; one representative screen cannot approve the remaining screens. If implementation must deviate from the approved design, stop and return to UI/UX Design review.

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
