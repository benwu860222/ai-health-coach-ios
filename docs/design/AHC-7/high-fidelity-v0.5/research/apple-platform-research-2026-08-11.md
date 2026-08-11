# Apple Platform Research — 2026-08-11

Accessed 2026-08-11. These are authoritative Apple sources; no competitor screen or trade dress was used.

| Source | Current guidance applied |
|---|---|
| [Apple HIG — Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars) | Tabs represent top-level destinations, not actions; remain visible and preserve per-section navigation state; use concise labels and SF Symbols. The June 8, 2026 guidance describes the floating iOS tab bar over system Liquid Glass. |
| [Apple HIG — Toolbars](https://developer.apple.com/design/human-interface-guidelines/toolbars) | The top toolbar is for essential commands and navigation. Settings remains consistently trailing and does not consume a sixth tab. Large titles provide orientation. |
| [Apple HIG — Settings](https://developer.apple.com/design/human-interface-guidelines/settings) | Respect system appearance, language, and accessibility settings rather than duplicating global controls. Keep infrequently changed app configuration in Settings and link to system-owned settings where appropriate. |
| [Apple HIG — Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility) | Support larger text, sufficiently large targets, color-independent meaning, and system assistive technologies. |
| [Apple HIG — VoiceOver](https://developer.apple.com/design/human-interface-guidelines/voiceover) | Every key control receives an alternative label; reading order follows visible hierarchy; decorative content is hidden. |
| [Apple HIG — Typography](https://developer.apple.com/design/human-interface-guidelines/typography) | Use San Francisco/system text styles and Dynamic Type; preserve hierarchy while permitting reflow. |
| [Apple HIG — SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) | Use scalable symbols matched to system typography. Outline symbols suit toolbars; filled variants communicate selected tab state. |
| [Apple HealthKit — Protecting user privacy](https://developer.apple.com/documentation/healthkit/protecting-user-privacy) | Keep health access contextual and minimized; never imply the app can expose protected permission details. |
| [Apple HealthKit — Authorizing access](https://developer.apple.com/documentation/healthkit/authorizing-access-to-health-data) | System authorization remains user-controlled and granular. This design adds no permission request. |

## Visual-trend interpretation

The current native direction is spatially calm, content-first, and system-material-led. v0.5 uses a floating native tab-bar intent, large navigation titles, restrained translucent surfaces, generous rounding, semantic colors, and SF Symbols. Implementation must let SwiftUI and the OS produce actual Liquid Glass/material behavior; the static raster does not prescribe a custom glass shader, opacity, or blur.

Health/wellness styling stays supportive and nonjudgmental: neutral cards, teal accent, ample white space, explicit freshness/sufficiency language, and no punitive streaks, clinical alarm styling, competitive rings, or fabricated precision.

## Resulting design decisions

1. Exactly five persistent top-level destinations in the approved order.
2. Settings is one repeated trailing toolbar command (`gearshape`), with a 44×44 pt target and localized accessible name.
3. Settings opens as a native sheet with Done/完成; dismissal restores the exact origin and its `NavigationStack` path.
4. Selected tabs use symbol treatment, label, shape, and the selected accessibility trait, not color alone.
5. App Language and Light/Dark follow iOS. No in-app language or appearance selector is introduced.
6. Motion is nonessential. Reduce Motion removes scale/slide choreography and uses immediate state changes.
