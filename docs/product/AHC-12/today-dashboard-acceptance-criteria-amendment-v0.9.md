---
artifact_id: AHC-12-TODAY-DASHBOARD-AC-AMENDMENT-v0.9
issue: AHC-12
artifact_type: acceptance-criteria-amendment
owner_role: product-manager
status: proposed-awaiting-wireframe-approval
version: v0.9
created_at: 2026-08-23
updated_at: 2026-08-23
approver: null
approved_at: null
---

# AHC-12 Acceptance Criteria Amendment v0.9

These criteria add Concept A only. Unchanged v0.6–v0.8 criteria remain in force.

- **AC09-01:** Current Sleep and Activity & load Observation rows each display exactly three equal categorical positions labeled `Below usual`, `Usual range`, `Above usual` / `低於平常`, `平常範圍`, `高於平常`.
- **AC09-02:** Exactly one category is selected only when an already-declared current relation exists. Selection uses explicit localized value text, a filled diamond marker, selected fill/outline shape, and accessible selected state; color is redundant.
- **AC09-03:** The strip contains no tick, number, percentage, gradient, axis, score, continuous-distance cue, interpolation, animation, or marker travel. Category spacing never claims physiological magnitude.
- **AC09-04:** Observation identity, explicit relation, freshness, destination tab icon/name, chevron, and full-row button remain present. The strip supplements rather than replaces text or navigation.
- **AC09-05:** Overnight signals `Mixed` / `不一致` displays an explicit split/branch symbol, freshness, and Activity destination outside the strip. It has no baseline strip or selected marker.
- **AC09-06:** Missing, stale, excluded, unavailable, Production-ambiguous, or insufficient states show no selected marker and no substituted/faded/interpolated value. They explicitly name state, reason when known, and freshness/age when available.
- **AC09-07:** No missing-data copy claims authorization denial or infers why Health data is absent. `No recent data available` remains neutral.
- **AC09-08:** Exact routes remain Sleep→Sleep root, Activity & load→Activity root, Overnight→Activity root. Selecting Today returns coherently and preserves supported in-session Today state; unavailable routing stays on Today with localized neutral copy.
- **AC09-09:** Each Observation remains one ≥44×44 pt button. The strip is noninteractive, adds no focus stops, and does not expose its categories as controls.
- **AC09-10:** VoiceOver current-state summary announces identity, selected category relative to the personal pattern, freshness, three equal categories/no numeric distance, destination, and synthetic status.
- **AC09-11:** VoiceOver missing/stale/excluded summary announces state/reason/freshness and `No current marker`; Overnight announces `Mixed; not placed on the baseline strip`. No absent category is announced as selected.
- **AC09-12:** At AX5, long localization, Bold Text, or insufficient width, category labels wrap/stack in Below→Usual→Above order without clipping, shrinking, overlap, body horizontal scroll, or target loss.
- **AC09-13:** Light/Dark, Increased Contrast, Differentiate Without Color, Button Shapes, Reduce Motion, VoiceOver, Voice Control, Switch Control, Full Keyboard Access, RTL safety, and pseudolocalization preserve meaning and hierarchy.
- **AC09-14:** English/Traditional Chinese have semantic parity and locale-aware freshness; no concatenation defect, mixed-language fallback, placeholder, raw localization key, or internal identifier appears visually or accessibly.
- **AC09-15:** Synthetic labeling remains persistent. Production/ambiguous/fail-closed states show no synthetic or personal-looking marker/value and issue no HealthKit, network, provider, or AI request.
- **AC09-16:** Direct-comparison UAT measures category comprehension, rejection of numeric/population/medical interpretation, freshness/missing comprehension, Overnight treatment, destination accuracy, time-to-answer, and perceived density against the v0.8 text-only control.
- **AC09-17:** Concept B dots, Concept C/history, AHC-11/numeric score, HealthKit/retention, contribution weights, and Goal/nutrition visualization remain absent.
- **AC09-18:** Ben Wu explicitly approves complete named `today-dashboard-wireframe-v0.9`; Concept A selection, partial feedback, or agent review is not approval.
- **AC09-19:** A complete new high-fidelity version and separate explicit Ben approval are required before Engineering. Candidate `5749a31` remains historical v0.8 evidence and cannot prove v0.9.
