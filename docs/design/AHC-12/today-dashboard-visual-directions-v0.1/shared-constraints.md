# Shared Constraints and Invariants

Both directions implement the exact same contract:

- Inherited shell: Today / Activity / Goals / Nutrition / Sleep, with top-right Settings.
- Today order: greeting/freshness → qualitative status → optional check-in → exactly one plan → observations → priorities → optional nutrition → fitness/lifestyle boundary.
- Check-in can only maintain or lower plan intensity. Skip/Edit are first-class.
- Completion never creates a harder replacement that day.
- Confidence means coverage + freshness + agreement, not accuracy.
- Freshness, contributors, and missing/excluded inputs remain explicit.
- Missing/stale/conflicting/anomalous/unavailable input suppresses numerical/escalatory output and produces a conservative action.
- No diagnosis, treatment, illness prediction, causal claim, symptom triage, or medical styling.
- No new HealthKit request/type, entitlement, remote processor, analytics, logging, or persistence is authorized.
- No status uses color alone. Every status uses text and an SF Symbol/shape.
- English and Traditional Chinese retain semantic parity; all time/number/date text is formatter-driven in Production.
- System Light/Dark, AX5, VoiceOver, Reduce Motion, Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control, Switch Control, and Full Keyboard Access remain required.

The comparison renders intentionally hold IA and copy constant so the choice is about visual character, not product scope.

