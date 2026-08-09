---
artifact_id: AHC-7-design-research-v0.2
issue: AHC-7
artifact_type: ui-ux-design-research
owner_role: ui-ux-designer
status: pending-ben-wu-review
version: v0.2
created_at: 2026-08-09
updated_at: 2026-08-09
design_version: v0.2
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
---

# AHC-7 Visual Design Research v0.2

## Status

**PENDING BEN WU REVIEW.** This document and its renders are review drafts. They do not inherit the approval of v0.1.

## Research goal

Upgrade the approved low-fidelity information architecture into a coherent, premium native iOS wellness experience without copying a competitor's trade dress or introducing capabilities outside AHC-7.

Research reviewed on 2026-08-09. Apple sources are primary because the target is a native iOS product.

## Sources and applied findings

| Source | Applied finding |
|---|---|
| [Apple HIG — Designing for iOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-ios/) | Prioritize glanceable hierarchy, familiar navigation, readable portrait layouts, and touch-friendly controls. |
| [Apple HIG — Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility/) | Support larger text, sufficient contrast, simple interactions, VoiceOver semantics, and status cues that do not rely on color alone. |
| [Apple HIG — Privacy](https://developer.apple.com/design/human-interface-guidelines/privacy/) | State data behavior plainly and process on device where possible; make privacy understandable at the point of relevance. |
| [Apple HIG — HealthKit](https://developer.apple.com/design/human-interface-guidelines/healthkit/) | Do not request health access before a relevant user action; do not imitate Apple Health marks or confuse custom score rings with Activity Rings. AHC-7 requests no permission. |
| [Apple HIG — Charts](https://developer.apple.com/design/human-interface-guidelines/charts/) | Charts need clear context, labels, and accessible descriptions. AHC-7 avoids decorative charts because its fixture data cannot support a meaningful trend. |
| [Apple Design Awards 2025](https://developer.apple.com/design/awards/2025/) | Current recognized apps emphasize approachable interaction, reduced cognitive load, inclusive language, Dynamic Type, VoiceOver, and focused visual storytelling. |
| [Apple — Health and fitness apps](https://developer.apple.com/health-fitness/) | Health experiences should minimize collection, preserve privacy, and communicate their data practices clearly. |

## Trend synthesis

The v0.2 direction uses current native-iOS patterns without mimicking a specific product:

- one dominant message per screen, followed by structured supporting cards;
- oversized editorial navigation titles and generous vertical rhythm;
- warm neutral surfaces rather than clinical white-and-blue dashboards;
- small semantic color roles: teal for wellness signal, blue for action/navigation, amber for disclosure or limited confidence;
- original, friendly editorial illustrations only where they improve comprehension;
- soft tonal depth and fine separators instead of heavy borders or excessive glass effects;
- persistent plain-language synthetic-data and non-medical boundaries;
- text and icons alongside color for every meaningful state.

## Deliberate non-adoption

- No competitor screenshots, copied layouts, logos, color systems, or proprietary visual motifs.
- No Apple Health icon, imitation Apple Health artwork, or Apple Activity Rings.
- No speculative biometric charts, fake trends, medical crosses, diagnosis language, or clinical dashboard styling.
- No camera, AI chat, account, cloud, billing, premium, notification, or permission UI.
- No exterior phone mockup or presentation canvas in review exports; each PNG is the screen itself.
