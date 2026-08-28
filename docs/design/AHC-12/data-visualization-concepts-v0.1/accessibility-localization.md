# Accessibility and localization concept contract

Visual marks are redundant; complete text remains visible and accessible.

- A VoiceOver: “Sleep, near your usual range, fresh at 7:10 AM. Three-category personal-baseline comparison. Synthetic preview.” Missing/stale announces state/reason and “no current marker.” Overnight announces “Mixed; not placed on the baseline strip.”
- B VoiceOver: “Energy, Okay, selected among Low, Okay, High; saved 7:20 AM; editable.” Repeat separately for Soreness and Stress. Dots themselves are hidden as redundant. `Not set` announces an empty state, not zero.
- C requires a plain-language takeaway, semantic axis/series/marks through `AXChartDescriptor`, Audio Graph support, and accessible missing gaps before any implementation.

AX5 references demonstrate larger type and vertical spacing for A and B. Production would use semantic text styles and allow cards to grow/scroll; never scale a screenshot. English and Traditional Chinese use complete localized phrases, not concatenated fragments. Meaning is duplicated by text, position, shape, fill/border, and symbol; color is never the sole carrier. Increase Contrast strengthens borders. Differentiate Without Color retains marker/ring shapes. Reduce Motion removes marker travel and chart drawing animation.

