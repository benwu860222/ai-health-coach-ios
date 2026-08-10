# AHC-7 High-Fidelity Design System v0.4

Status: **PENDING BEN WU FINAL HIGH-FIDELITY v0.4 REVIEW**
Engineering ready: **false**

## Direction

Premium native iOS wellness UI: calm, supportive, private, nonjudgmental. Use system navigation, lists, sheets, toggles, radio selection, destructive confirmation, SF Symbol intent, and semantic Dynamic Type styles. Do not copy competitor trade dress.

## Tokens

- Background: warm off-white in Light; near-black navy in Dark.
- Surface: white/charcoal elevated cards; 16–24 pt radius; hairline semantic borders.
- Text: navy/near-white primary; slate/soft-gray secondary.
- Accent: wellness teal; iOS blue for actions and links.
- Caution: amber for neutral review or uncertainty, never failure.
- Destructive: red only for remove actions.
- Spacing: 4 pt base grid; 16 pt screen gutter; 12–16 pt card inset; 44 pt minimum controls.
- Typography: SF Pro / system text styles; Large Title, Title 1–3, Headline, Body, Callout, Footnote.

## Product boundaries

All metrics are synthetic/example content. This package excludes diagnosis, treatment, calorie/weight-loss/fasting flows, chat, camera, account/cloud, billing, and notifications. HealthKit access is contextual, optional, revocable, and always has a manual fallback. Safety footer remains visible: “Fitness & lifestyle information only. Not medical advice.” / 「僅供健身與生活風格參考・不構成醫療建議」。

## Component rules

- State must never rely on color alone; pair color with icon and label.
- “No data”, partial periods, revoked access, and travel are neutral states—not failure.
- Destructive confirmation names local data removed and Apple Health data not removed.
- Goal tracking favors qualitative check-ins; no punitive streaks or shame language.
- Generated bitmaps are review references. Implementation must recreate every label and control as native SwiftUI, not bake text into images.
