# Accessibility and Localization Specification v0.5

## Dynamic Type

- Support every iOS content-size category through AX5.
- Cards and list rows grow vertically; no fixed text frames, truncation, overlap, or horizontal content scrolling.
- At accessibility sizes, icon, title, supporting copy, status, and trailing action stack in that order.
- Keep every interactive target at least 44×44 pt. The tab bar must remain system-managed; verify all five localized labels in compact width.
- The two AX5 renders are reflow references, not proof of implementation.

## VoiceOver contract

Root order: large title → Settings → state/summary → content cards in visual order → disclaimer → tab bar.

- Settings button label: `Settings` / `設定`; hint: `Opens app settings` / `開啟 App 設定`.
- Tab labels: localized visible label, `.isSelected` for the selected destination, and normal tab semantics. Goals has no create/add hint.
- Settings Done label: `Done` / `完成`; hint identifies the origin only if needed: `Returns to Today without changing your place` / `返回今日，並保留目前位置`.
- Status cards combine icon, heading, freshness/sufficiency, and synthetic-example status into one concise element where separate swipes add no value.
- Decorative surfaces and repeated icons are hidden. Never read raw symbol names.
- Post-dismissal focus returns to the Settings toolbar button on the origin root.
- Announce completed refresh/error recovery once; do not repeatedly announce passive freshness changes.

## Reduce Motion and other accommodations

- With Reduce Motion: no card scaling, parallax, bouncing, or tab-content slide choreography. Use an immediate swap or a brief system dissolve with no essential meaning.
- Loading uses a native progress indicator, but its motion is nonessential and paired with text.
- Support Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control, Full Keyboard Access, and Switch Control.
- Selection/state uses text + icon + system selected trait + shape; warning uses icon + heading + explanation, never hue alone.

## English and Traditional Chinese

- Normal selection follows iOS App Language. No in-app language selector.
- Use `.strings`/String Catalog keys and localized formatters. Generated raster copy is not Production copy.
- `Apple Health` remains an Apple product name. Traditional Chinese uses Taiwan terminology and punctuation; do not translate synthetic data as real user data.
- Dates, times, durations, number grouping, and AM/PM use locale-aware formatters; never concatenate localized units.
- Keep semantic parity: disclaimers, privacy boundaries, conservative fallbacks, and deletion consequences must not weaken in either locale.
- Pseudolocalize and test 30–40% expansion. Do not reduce type size to force fit.

## Verification checklist

Test on the exact Engineering candidate in both locales and appearances: AX5, VoiceOver reading/focus order, Reduce Motion, Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control names, hardware keyboard/Switch Control, landscape where supported, and right-to-left layout safety. Static approval does not waive any check.
