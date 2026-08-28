# Dated Research Source Register — 2026-08-14

Research was performed on 2026-08-14. Links are authoritative Apple sources or first-party product/App Store materials. Competitor screenshots were viewed at their source but not copied into this repository; no competitor artwork, mascot, icon, chart, or branded asset is included in the renders.

## Apple platform sources

| Source | Durable observation | Design consequence |
|---|---|---|
| [Apple HIG](https://developer.apple.com/design/human-interface-guidelines) | Current framing emphasizes hierarchy, harmony with device geometry, and platform consistency. | Both directions keep native hierarchy, concentric radii, standard toolbar placement, and stable navigation. |
| [Color](https://developer.apple.com/design/human-interface-guidelines/color) | Prefer semantic/dynamic colors, Light/Dark/Increase Contrast variants, and never rely on color alone. | Text, icons, labels, and shapes duplicate all state meaning; reference colors map to semantic assets. |
| [Typography](https://developer.apple.com/design/human-interface-guidelines/typography) | Use system fonts/text styles, preserve hierarchy at larger sizes, and scale meaningful SF Symbols. | A uses SF Pro; B uses the supported SF Rounded design for expressive headings only. Both require Dynamic Type through AX5. |
| [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility) | Interfaces must be perceivable/adaptable; iOS default target is 44×44 pt; larger text, alternatives to gestures, and reduced cognitive load are important. | 44 pt targets, explicit buttons, vertical AX5 reflow, combined VoiceOver summaries, and no timed UI. |
| [Motion](https://developer.apple.com/design/human-interface-guidelines/motion) | Motion should be purposeful, optional, and not the sole feedback channel. | A uses native transitions; B permits a brief symbol fade/draw only, removed under Reduce Motion. |
| [Materials](https://developer.apple.com/design/human-interface-guidelines/materials) and [Liquid Glass overview](https://developer.apple.com/documentation/TechnologyOverviews/liquid-glass) | Liquid Glass is for controls/navigation without obscuring content; content hierarchy remains primary. | Use system-provided tab/toolbar/sheet materials at runtime. Do not place translucent glass behind dense health explanation text. |
| [Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars) | Tabs represent stable top-level destinations and preserve navigation state. | Preserve Today / Activity / Goals / Nutrition / Sleep. Settings remains a toolbar command, never a sixth tab. |
| [Layout](https://developer.apple.com/design/human-interface-guidelines/layout) | Safe areas and adaptive layouts should be system-managed. | SwiftUI safe areas and adaptive stacks; raster coordinates are non-authoritative. |
| [Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons) | System buttons provide states, adaptation, and accessibility behavior. | Native prominent/bordered/plain button styles; reviewed visual tokens express hierarchy only. |
| [HealthKit HIG](https://developer.apple.com/design/human-interface-guidelines/healthkit) | Health access should be contextual and minimized. | No permission request is added; unavailable copy stays neutral and access review optional. |
| [HealthKit privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) | An app cannot infer denied read access from no data. | “No recent health data available,” never “permission denied.” |

## Current health/wellness visual-pattern sources

| Source | Observed pattern | Market inference (not clinical evidence) |
|---|---|---|
| [Oura App, App Store](https://apps.apple.com/us/app/oura/id1043837948) | Summary-led daily surface, strong hierarchy, contributor detail, calm dark appearance. | People likely value a concise daily interpretation plus drill-down. A adopts restraint but deliberately avoids a dominant opaque score. |
| [Garmin Connect, App Store](https://apps.apple.com/us/app/garmin-connect/id583446403) | Personalized home surface and dense metric/trend access. | Data-rich users value scanability, but AHC-12 should keep the one-plan focus and avoid dashboard overload. |
| [Gentler Streak, App Store](https://apps.apple.com/us/app/gentler-streak-workout-tracker/id1576857102) | Current release materials describe softer Liquid Glass controls, a single Today recommendation, reduced clutter, and friendlier color. | Warmth can make conservative guidance inviting without pushing intensity. This supports B’s softer geometry and supportive visual tone. |
| [Apple: Behind the Design — Gentler Streak](https://developer.apple.com/news/?id=3m0ht22s) | Apple highlights approachable color, explanatory guidance, and a non-punitive “compass” rather than pressure. | B can feel human and encouraging while avoiding reward mechanics and numerical verdicts. |
| [Finch, App Store](https://apps.apple.com/us/app/finch-self-care-pet/id1528595748) | Character-led self-care, rewards, customization, and playful task completion. | This is an intentional upper-bound reference: AHC-12 borrows none of the mascot/reward economy because health-status gamification could pressure or trivialize conservative guidance. |

## Research limitations

- App Store marketing images are curated representations, not complete product audits.
- Popularity/ratings do not establish safety, efficacy, accessibility, or clinical validity.
- “Current visual pattern” conclusions above are explicitly market inferences.
- The package does not reproduce copyrighted competitor artwork or infer private implementation details.

