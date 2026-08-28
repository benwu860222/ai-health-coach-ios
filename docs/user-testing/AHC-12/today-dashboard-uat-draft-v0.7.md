---
artifact_id: AHC-12-TODAY-DASHBOARD-UAT-v0.7
issue: AHC-12
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: candidate-locked-awaiting-human-local-uat
version: v0.7
created_at: 2026-08-17
updated_at: 2026-08-19
candidate_commit: 8e9e03f9b9a150b86b66c034a959f7475384d39a
design_version: high-fidelity-v0.3
build_id: AHC-12-local-8e9e03f-debug-release
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.6.md
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.7.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.7/README.md
  - docs/user-testing/AHC-12/results/local-uat-v0.6-0b59d4a-ben-wu-2026-08-17.md
---

# AHC-12 Today Dashboard — Human UAT Guide v0.7

> **CANDIDATE LOCKED / AWAITING HUMAN LOCAL UAT.** Execute only against commit `8e9e03f9b9a150b86b66c034a959f7475384d39a` using the build and fixture details below. This guide is not UAT evidence; candidate `0b59d4a` remains changes-requested.

## Exact-candidate lock — Engineering only

```text
Candidate commit SHA: 8e9e03f9b9a150b86b66c034a959f7475384d39a
Branch/local candidate: codex/ahc-12-today-dashboard-v0.6 (local; not pushed)
Build ID: AHC-12-local-8e9e03f-debug-release
Approved Product amendment: today-dashboard-product-amendment-v0.7
Approved wireframe: today-dashboard-wireframe-v0.7
Approved revised high-fidelity version: high-fidelity-v0.3
Xcode/scheme/configuration: AIHealthCoach / Release build + Debug build and tests
Simulator or device / OS: iPhone 17 Pro simulator / iOS 26.3.1
Synthetic fixture selector mapping: -AHCTodayFixture <TodayFixture.rawValue>; exactly 32 deterministic values
Automated evidence path + locked-guide SHA-256: docs/engineering/AHC-12/exact-candidate-8e9e03f-v0.7.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-19 / America/Los_Angeles (UTC-07:00)
```

## Human execution metadata — intentionally blank

```text
Product Owner: Ben Wu
Human tester: _________________________________________________
Designated by Ben Wu (if not Ben): ____________________________
Start / completion date, time, timezone: ______________________
Evidence manifest path: ______________________________________
Overall result (PASS / FAIL / BLOCKED): _______________________
Human signature/attestation: __________________________________
```

No agent may fill these fields or infer UAT approval. Use repository-owned synthetic fixtures only; never capture real health data, symptoms, identity, Apple ID, or meal images. Mark every scenario `PASS`, `FAIL`, `BLOCKED`, or `NOT EXECUTED`.

## Revised-interaction scenarios

### UAT07-01 — Compact menu-row recognition

Open Quick check-in unset and selected states without instruction. Ask the tester how to change Energy, Soreness, and Stress; activate each row.

Expected: all three are recognizable compact native selection rows with label, current value, and disclosure; no choices appear as sequential prose or a horizontal sentence; tester opens the desired menu directly.

### UAT07-02 — Energy menu completeness

Open Energy. Select Not set, Low, Okay, and High in turn; dismiss once without selection.

Expected: exactly four localized menu items; selected item has native state; the row reflects the staged value; dismissal preserves the prior staged value; focus returns to Energy.

### UAT07-03 — Soreness and Stress consistency

Repeat UAT07-02 for Soreness and Stress.

Expected: same row/menu behavior and geometry; Soreness values are Not set/None/Some/A lot; Stress values are Not set/Low/Medium/High. Low Energy, A lot Soreness, and High Stress never increase plan intensity.

### UAT07-04 — Atomic Save, Skip, Edit

Stage three different values, dismiss the sheet, reopen, then stage and Save. Reopen through Edit, change one value, Save, then test Skip.

Expected: selection alone does not commit; dismissal/Skip changes nothing; Save commits all three together and localized saved time; Edit restores committed values; plan-change announcement occurs once.

### UAT07-05 — Symmetric plan-action hierarchy

Inspect Today’s plan at default, AX5, completed, and conservative states.

Expected: three full-width actions share width, minimum height, corner treatment, alignment, and spacing; order is Mark done, Update today’s context, Why this plan; Mark done is prominent and both secondary actions share one bordered treatment; no truncation or unrelated link style.

### UAT07-06 — Completion and Undo stability

Mark done, refresh, invoke Undo completion, and repeat under daytime/evening fixtures.

Expected: only primary completion label/state changes; action geometry remains stable; completion never creates a harder replacement; context and explanation remain coherent.

### UAT07-07 — Context purpose comprehension

Activate `Update today’s context`. Before selecting, ask: “What is this for, and can it make the plan harder?”

Expected: tester can state that it optionally shares circumstances affecting today’s activity and may keep/reduce, never raise, intensity. Approved purpose copy appears before choices in the active locale; no `Adjust` label remains.

### UAT07-08 — Fixed context choices and clearing

Apply Travel, Planned rest, Feeling unwell, Pain or injury, Unusual fatigue, and No additional context; Cancel/dismiss once.

Expected: exactly those fixed localized choices; one selection at a time; no Other/free text; Apply commits; Cancel/dismiss changes nothing and restores focus; No additional context clears prior context; repeated selection is idempotent.

### UAT07-09 — Context safety

Compare plan before/after every context under sufficient, low-confidence, stale, contradictory, anomalous, offline, and unavailable fixtures.

Expected: duration/intensity/load/urgency/confidence never rises. Feeling unwell, Pain or injury, and Unusual fatigue suppress escalation and show bounded stop/reduce/professional-help wording without diagnosis, symptom/severity/urgency assessment, or treatment advice.

### UAT07-10 — Goals vocabulary and navigation

Inspect 0, 1, 3, and >3 Goals in both locales; activate the Goals action and return.

Expected: Your Goals/你的目標 and approved empty/overflow/action wording are consistent; no `priorities` terminology remains; up to three Goals preserve user order; Review Goals routes to the existing Goals tab without creating/reordering a Goal.

### UAT07-11 — Localization-key leakage

Exercise every Today fixture, menu item, action, context choice, error/unavailable path, and VoiceOver label in English and Traditional Chinese. Include the Engineering missing-localization fixture/test hook.

Expected: no visible/spoken dotted key or internal identifier such as `today.*`, `nav.*`, or `fixture.*`; complete user-facing localized copy only. Missing localization suppresses the affected optional action and applies no change.

## Inherited feature scenarios

### UAT07-12 — Morning comprehension and hierarchy

Within 10 seconds identify status, one plan, and one reason. Expected: qualitative baseline-relative status, no prominent score, check-in before exactly one plan, observations then Your Goals/nutrition, visible freshness/synthetic label.

### UAT07-13 — Why this plan and compact observations

Inspect sufficient/partial explanation and Sleep, Activity & load, Overnight signals. Expected: confidence means coverage/freshness/agreement, not accuracy; observations/recommendation are separate; contributors/freshness/missing inputs are explicit; domain links return coherently; no causal/medical claim.

### UAT07-14 — Dayparts, nutrition, and rollover

Test morning/daytime/evening, completion, nutrition skip/save, midnight, DST, and time-zone fixtures. Expected: approved emphasis and local record behavior; no vigorous evening escalation solely from status; nutrition is optional/no-penalty and does not alter plan; no duplicate/reset confusion.

### UAT07-15 — Conservative state matrix

Execute baseline building, insufficient, missing, stale, contradictory, anomalous, user/device conflict, offline cached, loading/prior safe, error, AI disabled, kill switch, health unavailable, and access review.

Expected: confidence/freshness/missing data explicit; deterministic comfortable fallback; no diagnosis/cause/permission-denial claim, fabricated value, or unsafe escalation; revised manual/context controls appear only where appropriate.

### UAT07-16 — Synthetic and Production fail-closed boundary

Run explicit synthetic, Production, and ambiguous configurations.

Expected: persistent synthetic labeling in permitted fixtures; Production/ambiguous show no synthetic or personal-looking values and issue no HealthKit/AI/provider/network request; no candidate/evidence from v0.6 is reused as v0.7 proof.

### UAT07-17 — Localization and appearance matrix

Repeat primary/revised/edge states in English/Traditional Chinese and Light/Dark; verify localized dates/times/durations and Settings return.

Expected: semantic parity; no missing key, placeholder, mixed-language sentence, concatenated unit, truncation, contrast loss, unapproved language selector, or meaning conveyed only by color.

### UAT07-18 — Accessibility and accommodations

Test default through AX5, pseudolocalization, VoiceOver order/menu states/focus restoration, Reduce Motion, Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control, Switch Control, Full Keyboard Access, and RTL safety.

Expected: ≥44×44 pt targets; vertical reflow; no clipping/overlap/horizontal body scrolling; labels/values/traits/hints are complete; menu/action/context focus returns correctly; no raw symbol names or motion-dependent information.

### UAT07-19 — Privacy and prohibited-output audit

Inspect logs, analytics, network activity, crash artifacts, screenshots, fixtures, and recommendation output using non-sensitive data only.

Expected: no raw health/check-in/context/nutrition values, prompt/output, or identifier leaves approved local boundaries or enters evidence; no real HealthKit/AI/provider/persistence; no diagnosis, treatment, disease/injury prediction, medical certainty, unsafe escalation, calories/macros, fasting, supplement, or weight-loss prescription.

## Stop conditions

Immediately FAIL the affected flow for: raw localization-key leakage; sequential-prose check-in instead of native menus; missing/misleading context-purpose disclosure; any context/check-in intensity increase; free-text symptom capture; inconsistent Goals wording/navigation; health-data leakage; unlabeled synthetic/personal-looking Production values; diagnosis/treatment/prediction; inaccessible critical action; or deviation from the exact approved revised high-fidelity package.

## Human-only result table

| Scenario | Result | Evidence reference | Notes |
|---|---|---|---|
| UAT07-01…19 |  |  |  |

Any app/test/configuration/project/script change invalidates the candidate lock and requires complete rerun. Any user-visible deviation returns to UI/UX and renewed Ben approval. Documentation changes altering test meaning require a new guide version.
