# Accessibility and Localization v0.2

## Dynamic Type and controls

- Support every content-size category through AX5; root/sheets scroll vertically and cards grow without clipping.
- At accessibility sizes, trailing metadata moves below labels, check-in segments become vertical/selectable rows, and button groups stack.
- Preserve confidence meaning, freshness, contributors, missing/excluded data, plan bounds/rationale, HealthKit ambiguity, and safety copy without truncation.
- All controls remain at least 44×44 pt. Meaningful SF Symbols scale with text.

## VoiceOver

Root order: title → Settings → freshness/synthetic label → status → check-in → one plan/actions → observations → priorities → nutrition → boundary → tabs.

- Status combines baseline relationship, confidence, freshness, and synthetic status.
- Check-in announces item, current value, optional state, and selected/adjustable traits.
- Plan announces action, duration/intensity, reason, completion, then Adjust/Mark done/Undo.
- Observation announces label, baseline direction, freshness, availability, and destination.
- Why groups confidence definition, each included/excluded contributor, then observation and recommendation separately.
- Plan changes announce once. Sheet dismissal restores focus to the triggering control.
- Never expose raw SF Symbol names.

## Accommodations

Increase Contrast strengthens borders/surfaces. Differentiate Without Color retains text, icon, and shape. Support Bold Text, Button Shapes, Voice Control, Switch Control, Full Keyboard Access, and RTL-safe leading/trailing layout. No core action is gesture-only or timed.

## English / Traditional Chinese

Use String Catalogs and locale-aware formatters for dates, times, durations, time zones, and numbers. Traditional Chinese uses Taiwan terminology/punctuation. Safety, privacy, confidence, unavailable-access, and no-penalty nutrition meaning must remain identical. Pseudolocalize at 30–40% expansion; never shrink type. System App Language only; no in-app selector.

