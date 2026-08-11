# Interaction and Engineering Handoff v0.5

## Navigation model

Maintain one stable selection plus one `NavigationPath` per root:

`Today / Activity / Goals / Nutrition / Sleep`

Goals is an ordinary navigation destination. It must never trigger goal creation on tab selection. Guidance remains within Today. No sixth Settings tab exists.

Each root installs the same trailing Settings toolbar button. Activating it captures the origin tab identity without mutating selection or clearing any path, then presents one native Settings sheet. Done, swipe dismissal, escape gesture, or VoiceOver dismiss returns to the same tab and preserves scroll/navigation state. A second presentation uses the current origin; it must not reuse a stale origin.

## State sequence

1. User is on any root, possibly scrolled or on a child detail.
2. User activates Settings from that root’s toolbar.
3. Settings presents without selecting another tab.
4. User reviews scaffold-safe Settings content.
5. Dismissal restores the same selected tab and path; focus returns to Settings.

Deep links or system-setting links may temporarily background the app. Returning must leave the originating root and Settings presentation coherent and must not infer a HealthKit permission result from missing read data.

## Settings content boundary

Preserve the existing scaffold-safe groups and authoritative localized resources: Apple Health integration unavailable; local/ephemeral goal data and local goal-history deletion; no account/identity; no network/cloud; fitness-and-lifestyle disclaimer. The visual package deliberately adds no in-app language/appearance selector, account, analytics, notification, cloud, subscription, or real HealthKit control.

Destructive deletion requires a native confirmation that names only local goal history and states that Apple Health data is not changed. The top-level Settings renders show the entry; the prior approved v0.4 destructive confirmation remains the content baseline until a separately scoped redesign.

## Loading and edge behavior

- Empty: explain absence and offer a reversible add action.
- Loading: show text plus native progress; navigation stays usable.
- Error: preserve prior information; offer retry without alarm styling.
- Offline: distinguish saved on-device information from pending new summary.
- Denied/unavailable: say no health data is available; offer system access review and manual tracking. Do not assert that a specific read permission was denied.
- Stale: expose last-update age; do not treat old data as current.
- Conflicting: suppress the score, expose contributing signals, and offer a conservative fitness/lifestyle fallback.

## Motion

Use native sheet and tab transitions. Do not animate numerical health changes as achievement. When Reduce Motion is enabled, remove bespoke movement and use immediate state updates. No essential meaning depends on animation.

## Implementation stop rule

Engineering must reproduce this complete named version with native SwiftUI. Any user-visible deviation—including reordered tabs, different Settings placement/presentation, added/removed Settings rows, alternative symbols, materially different spacing/copy, or changed edge-state semantics—requires high-fidelity v0.6 and renewed Ben Wu visual approval before implementation continues.
