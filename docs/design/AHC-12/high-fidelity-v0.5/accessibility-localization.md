# Accessibility and localization — v0.5

## VoiceOver

Each Observation is one element. Strip slots and diamonds are hidden from separate accessibility traversal. Suggested current summaries:

- EN Sleep: “Sleep. Usual range compared with your personal pattern. Fresh at 7:10 AM. Three equal categories; no numeric distance. Opens Sleep. Synthetic preview.”
- zh-Hant Sleep: “睡眠。與你的個人模式相比為平常範圍。上午 7:10 為最新資料。三個等距類別，不代表數值距離。開啟睡眠。模擬預覽。”
- Missing: “Sleep. Missing; no recent value. No category marker shown. Opens Sleep.”
- Stale/excluded: “Activity and load. Stale and excluded. Last current two days ago. No category marker shown. Opens Activity.”
- Unavailable: “Sleep. Unavailable; reason unknown. No category marker shown. Opens Sleep.”
- Overnight: “Overnight signals. Mixed. Fresh at 6:55 AM. Opens Activity.”

Routing failure posts a concise announcement and retains focus on the row. Return restores a logical focus target near the originating row where supported.

## Dynamic Type and reflow

- Normal measured-fit: three equal horizontal slots.
- AX5, long locale, or insufficient width: three full-width stacked slots in semantic order Below → Usual → Above.
- Preserve category label, source/value/freshness, destination, and chevron. Never reduce below supported Dynamic Type, clip, truncate semantic words, overlap, horizontally scroll, or change VO order.
- The strip remains noninteractive in both layouts. Full row target remains ≥44 × 44 pt.

## Contrast and color settings

Increase Contrast adds stronger row and selected-slot boundaries. Differentiate Without Color retains the diamond, selected outline/container, explicit category, caution icon, and explicit state copy. Smart Invert/high-contrast resolved colors require native-build verification. Color is supplementary.

## Localization authority

Authoritative visible categories:

| English | Traditional Chinese |
|---|---|
| Below usual | 低於平常 |
| Usual range | 平常範圍 |
| Above usual | 高於平常 |
| Missing | 缺少 |
| Stale · excluded | 已過期・已排除 |
| Unavailable · reason unknown | 無法使用・原因不明 |

Use String Catalogs, locale-aware time formatting, and approved Product wording. Raster text is not Production copy. No visible localization keys or permission-cause inference.

## Other settings

Reduce Motion removes nonessential transitions and all marker movement (none is specified). Bold Text, Button Shapes, Voice Control, Switch Control, Full Keyboard Access, and RTL pseudo-localization require native verification during Engineering; this design package specifies preserved labels, shapes, order, and hit targets.
