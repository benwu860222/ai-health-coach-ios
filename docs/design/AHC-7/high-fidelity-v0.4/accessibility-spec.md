# Accessibility Specification v0.4

Status: review draft; implementation verification remains required.

## Dynamic Type reflow

```text
Default:  [icon] [title + supporting copy] [value/chevron]
AX sizes: [icon]
          [title]
          [supporting copy]
          [value/action on new line]
```

- Support all iOS content-size categories through AX5 without clipping or horizontal scrolling.
- Cards grow vertically; two-column metrics stack; buttons use multiline labels; bottom bars expose equivalent accessible navigation.
- Minimum 44×44 pt target, 8 pt separation, no fixed text heights.

## VoiceOver

Reading order: navigation/title → state banner → primary summary → goal cards/content → primary action → secondary/destructive actions → safety/privacy footer. Combine decorative icon with adjacent text. Example labels: “Recovery snapshot, 68, steady, synthetic example”; “Activity goal, Move more, active, qualitative tracking”; “Manual check-ins, selected, no permission required”. Announce selected/disabled/destructive traits and changes through an accessibility announcement. Decorative gradients and icons are hidden.

## Motion and semantics

- Reduce Motion: replace rings, card transitions, and progress animation with opacity-free state changes or no animation.
- Differentiate state with icon + text + shape, never hue alone.
- Support Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, and Voice Control names.
- Provide concise accessibility hints only when consequence is not evident.

## Required implementation QA

Test VoiceOver order/labels, AX5 reflow, landscape where supported, Reduce Motion, Increase Contrast, keyboard/switch access, RTL safety, and English/zh-Hant truncation on physical device and simulator. Bitmap review does not prove accessibility compliance.
