# Screen Inventory v0.5

Total accepted review renders: **80 PNGs**, each 860×1864 px.

## Primary navigation matrix — 40 renders

Each directory `light-en`, `dark-en`, `light-zh-Hant`, and `dark-zh-Hant` contains ten files:

1. Today root
2. Activity root
3. Goals root
4. Nutrition root
5. Sleep root
6. Settings opened from Today
7. Settings opened from Activity
8. Settings opened from Goals
9. Settings opened from Nutrition
10. Settings opened from Sleep

This makes every root, Settings entry origin, appearance, and launch locale separately reviewable. Root renders show the identical toolbar Settings placement and exact tab order. Settings renders name the origin so the return contract can be reviewed; origin text is construction annotation for this package and need not appear in Production if automated and human tests prove equivalent state restoration.

## Edge-state matrix — 28 renders

`renders/edge-states/` contains each state in Light English, Dark English, Light Traditional Chinese, and Dark Traditional Chinese:

1. empty — no goals, neutral add action
2. loading — nonblocking update
3. error — summary unavailable, prior data unchanged
4. offline — local information remains available
5. denied/unavailable — does not claim a particular HealthKit read permission was denied
6. stale — freshness exposed; old data not treated as current
7. conflicting — no score; contributing-signal review and conservative fallback

## Accessibility reflow — 12 renders

- Settings AX5 in English and Traditional Chinese.
- Today, Activity, Goals, Nutrition, and Sleep root AX5 in English and Traditional Chinese.

These separately demonstrate every revised root and Settings with vertical growth, multiline copy, scrolling intent, and non-overlapping 44 pt controls. Dark Mode shares the same geometry and semantic styles and remains an implementation verification requirement.

## Static-render boundaries

VoiceOver, Reduce Motion, focus, keyboard/switch control, live materials, scrolling, loading animation, sheet dismissal, and state restoration cannot be proven by PNGs. Their exact contracts are in `accessibility-localization.md` and `interaction-engineering-handoff.md`.
