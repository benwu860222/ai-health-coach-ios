# AHC-12 Today Dashboard low-fidelity wireframe v0.9

Status: Product review candidate; not approved
Owner: Product Manager
Date: 2026-08-23
Selected direction: Concept A only

## Package

- `today-dashboard-wireframe-v0.9.svg` — editable, repo-native annotated source, 3000 × 3000
- `today-dashboard-wireframe-v0.9.png` — rendered review artifact, 3000 × 3000
- `approval-request.md` — exact Product Owner gate request

Artifact SHA-256:

- SVG: `ab7901c1b1a91e4e7986c351d753345f859089c5f93f8192863fe210749c879d`
- PNG: `a618852121fd5c6a122afe04a08f6b0ed7ea01f49725f18d0361ca1cf4f26ea6`

## Complete named version

`today-dashboard-wireframe-v0.9` consists of all eight annotated frames:

1. Default: Sleep and Activity & load at Usual range.
2. Relation variants: Sleep Below usual and Activity & load Above usual.
3. Overnight Mixed: explicit text and split symbol outside the strips.
4. Missing/stale/excluded: no marker, explicit state, reason, and freshness.
5. Destination and return: Sleep → Sleep; Activity & load → Activity; Overnight → Activity; state-preserving return.
6. Dark mode, Increased Contrast, and Differentiate Without Color.
7. Traditional Chinese parity.
8. AX5 and long-localization reflow.

## Product interaction contract

- Sleep and Activity & load may show only one already-declared categorical relation: Below usual, Usual range, or Above usual.
- The three positions are equal categories. Position and spacing do not encode numeric distance, magnitude, probability, trend, or score.
- A shaped diamond marker, selected outline/fill, explicit text, and freshness redundantly communicate selection. Color is never the only carrier of meaning.
- There are no ticks, numbers, gradients, or animations.
- The strip is a noninteractive summary inside one Observation row whose complete target is at least 44 × 44 pt.
- Overnight Mixed is not forced onto the three-position strip. It remains an explicit Mixed label and split symbol.
- Missing, stale, excluded, and unavailable states show no marker and explain only the known state/reason/freshness. They never infer an authorization cause.
- VoiceOver presents one concise row summary, the categorical relation, freshness, the equal-category/no-distance qualification, destination, and synthetic-preview status.
- AX5 and long strings reflow vertically without truncating category, state, freshness, or destination meaning.

This package preserves synthetic-only, fail-closed behavior. It does not authorize HealthKit, retained history, contribution weights, a recovery algorithm, real-user analytics, UI implementation, or release activity.

## Gate and next step

Product and wireframe approval remain pending. Product Manager authorship is not approval. If Ben approves this complete named low-fidelity version, the only authorized next phase is a separate UI/UX high-fidelity v0.9 package covering every required state. That future package requires its own explicit visual approval before Engineering.

## Exact approval request

Ben Wu: please review the complete named low-fidelity package `today-dashboard-wireframe-v0.9`, including all eight frames, category wording/equal-position/no-distance contract, selected and no-marker states, Overnight Mixed treatment, Observation navigation/return behavior, English/Traditional Chinese parity, dark/non-color behavior, and AX5 reflow. Please reply with either `I approve the complete today-dashboard-wireframe-v0.9` or specific revisions. Approval authorizes UI/UX to create a new complete high-fidelity version only; not high-fidelity approval, Engineering, Local UAT, QA, push, merge, or release.
