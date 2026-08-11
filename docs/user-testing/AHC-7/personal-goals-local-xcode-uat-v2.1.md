---
artifact_id: AHC-7-PERSONAL-GOALS-LOCAL-XCODE-UAT-v2.1
issue: AHC-7
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: PRODUCT-COMPLETE / READY FOR ENGINEERING CANDIDATE LOCK / NOT EXECUTED
version: v2.1
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: 83f46e9a401ea68f5145146ad78aed3a9388b09f
design_version: high-fidelity-v0.5
build_id: AHC-7-83f46e9-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-165103-PDT
data_classification: sensitive-health-and-goal-data-proposed
contains_personal_data: false
approver: null
approved_at: null
supersedes: docs/user-testing/AHC-7/personal-goals-local-xcode-uat-v2.0.md
related_artifacts:
  - docs/product/AHC-7/navigation-settings-delta-v0.2.md
  - docs/product/AHC-7/decisions/navigation-tab-order-decision-ben-wu-2026-08-11.md
  - docs/design/AHC-7/navigation-settings-wireframe-v0.3/README.md
  - docs/design/AHC-7/high-fidelity-v0.5/handoff-status.md
  - docs/design/AHC-7/high-fidelity-v0.5/screen-inventory.md
  - docs/design/AHC-7/high-fidelity-v0.5/interaction-engineering-handoff.md
  - docs/design/AHC-7/high-fidelity-v0.5/accessibility-localization.md
  - docs/design/AHC-7/high-fidelity-v0.5/approvals/high-fidelity-v0.5-ben-wu-2026-08-11.md
---

# AHC-7 — Navigation, Global Settings, and Personal Goals — Local Xcode User Testing Guide v2.1

> **PRODUCT-COMPLETE / READY FOR ENGINEERING CANDIDATE LOCK / NOT EXECUTED.** This is the feature-specific human guide for approved Product delta v0.2, wireframe v0.3, and high-fidelity v0.5. Engineering must lock the blank candidate/build/environment fields after complete automated validation. Only Ben Wu or a human tester explicitly designated by Ben may execute the locked guide or complete the attestation. This document is not UAT evidence and grants no UAT approval.

## Exact-candidate lock — Engineering must complete before testing

```text
Candidate commit SHA: 83f46e9a401ea68f5145146ad78aed3a9388b09f
Branch or local candidate reference: codex/ahc-7-v0.5-navigation-settings
Build ID: AHC-7-83f46e9-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-165103-PDT
Xcode scheme / configuration: AIHealthCoach / Release build + Debug test
macOS / Xcode version: macOS 15.6.1 (24G90) / Xcode 26.3 (17C529)
Simulator or device / OS / architecture: iPhone 17 Pro Simulator / iOS 26.3.1 / arm64
Fixture mode and selector mapping: SYNTHETIC_FIXTURES; -AHCEdgeState none|empty|loading|error|offline|denied|stale|conflicting
Automated evidence path (records locked guide checksum): docs/engineering/AHC-7/test-evidence/exact-candidate-83f46e9-mac-2026-08-11.md
Lock completed by / date / timezone: Coding Engineer / 2026-08-11 16:54:24 PDT (UTC-07:00)
```

Do not begin attested UAT unless every field identifies the same immutable candidate and Engineering has announced `gate:ready-for-local-testing` with full required checks passing. Any app, test, configuration, project, or script change requires a new candidate, a complete validation rerun, and a new lock. Documentation-only changes must be explicitly identified and must not alter this guide's test meaning.

## Human execution metadata — intentionally blank

```text
Product Owner: Ben Wu
Human tester: _________________________________________________
Designated by Ben Wu (if not Ben): ____________________________
Test start date/time/timezone: ________________________________
Test completion date/time/timezone: ___________________________
Evidence manifest path: ______________________________________
```

No agent may fill these human fields, impersonate a tester, infer results, or add `gate:uat-approved`.

## Purpose

Verify that the exact local candidate reproduces the complete approved v0.5 navigation and Settings experience, preserves the approved Personal Goals behavior, works in English and Traditional Chinese and Light/Dark appearance, remains accessible, handles every approved synthetic edge state conservatively, and stays within general fitness and lifestyle boundaries.

## In scope

- Exactly five tabs in this order: **Today / Activity / Goals / Nutrition / Sleep**.
- Goals as the centered ordinary navigation destination, never a create action.
- One consistent top-right Settings control on all five tab roots.
- Settings presentation and return from Today, Activity, Goals, Nutrition, and Sleep without changing the selected tab or losing root/navigation/scroll state.
- Daily Guidance within Today; no sixth Settings or Guidance tab.
- Existing goal discovery, setup, review, save, manual check-in, edit, pause, resume, remove, and local-deletion boundaries.
- Qualitative/no-number tracking, optional starting points, manual fallback, and skip/no-goal paths.
- English and Traditional Chinese; Light and Dark appearance.
- Dynamic Type through AX5, VoiceOver, Reduce Motion, and the accommodations named by v0.5.
- Approved empty, loading, error, offline, denied/unavailable, stale, and conflicting synthetic states.
- Privacy, synthetic-only, Apple Health unavailable, deletion, and health-safety wording.

## Out of scope

- Diagnosis, treatment, disease prediction, clinical sleep interpretation, calorie deficit, weight-loss rate, fasting, medication, supplement, or unsafe target escalation.
- Real HealthKit entitlement, authorization, query, or personal health data.
- Camera, meal-image capture/upload/analysis, AI/provider calls, network/backend processing, account/cloud sync, analytics, notifications, subscription, or paywall.
- watchOS, GitHub integration, QA, TestFlight, App Store, Production, merge, deployment, or release.
- Any behavior or appearance absent from approved Product delta v0.2 and high-fidelity v0.5.

## Safety and evidence rules

1. Reset app state before first-run scenarios. Use deterministic synthetic fixtures and intentionally non-sensitive manual entries only.
2. Never enter or capture real names, Apple IDs, diagnoses, symptoms, meal photos, health values, or other personal data.
3. Keep notifications, other apps, device identifiers, and unrelated account information out of screenshots and recordings.
4. Do not place Apple Health exports, raw Simulator containers, raw `.xcresult` bundles, or unredacted recordings in GitHub, Linear, or this guide.
5. Keep the approved v0.5 renders and specifications open for side-by-side comparison. Raster text is reference only; the app must use native localized controls and resources.
6. A screenshot proves visible state only. Use a recording or written focus/state trace for navigation, dismissal, animation, and accessibility behavior.
7. Mark a scenario `PASS`, `FAIL`, `BLOCKED`, or `NOT EXECUTED`. Any required scenario not executed is not PASS.

## Navigation baseline

| Position | Destination | Required root behavior |
|---:|---|---|
| 1 | Today / 今日 | Recovery/data summary, Goals summary, conservative Daily Guidance, top-right Settings |
| 2 | Activity / 活動 | Activity overview and goal entry, top-right Settings, usable with manual/unavailable data |
| 3 | Goals / 目標 | Centered ordinary tab, active/paused goals and add-goal entry, top-right Settings |
| 4 | Nutrition / 營養 | Meal/balance overview without default calorie target or false precision, top-right Settings |
| 5 | Sleep / 睡眠 | Duration/schedule/source monitoring without sleep diagnosis, top-right Settings |

Settings is presented from each origin and returns to that same origin. It is never a sixth tab. A tab only navigates; it never directly creates, edits, pauses, or removes a goal.

## Required scenarios

### UAT21-01 — Launch and exact five-tab information architecture

1. Launch a clean candidate and complete the approved first-run boundary without granting optional health access.
2. Read the five tabs from left to right.
3. Visit Today, Activity, Goals, Nutrition, and Sleep in order.
4. Reselect Goals and verify that selection only navigates.

Expected:

- Exactly five tabs appear in the required order.
- Goals is centered and does not open goal creation.
- Guidance appears within Today; Settings and Guidance are not tabs.
- Selection, safe areas, back behavior, and root scroll behavior are coherent.

Evidence: one redacted recording plus one screenshot of every root.

### UAT21-02 — Settings from all five origins

For each origin—Today, Activity, Goals, Nutrition, and Sleep:

1. Establish a recognizable non-sensitive root state; scroll where content allows.
2. Activate the top-right Settings control.
3. Confirm the same Settings hierarchy and scaffold-safe content.
4. Dismiss with the visible Done/back action.
5. Repeat using swipe/escape dismissal where the platform offers it.

Expected:

- The Settings control has consistent top-right placement and a platform-appropriate target on all five roots.
- Settings presents without selecting another tab or clearing root/navigation state.
- Every dismissal returns to the originating selected tab and preserves place/scroll state.
- Focus returns to the origin's Settings control when assistive technology is active.
- A later Settings presentation uses the current origin, never a stale prior origin.

Evidence: one continuous five-origin recording and a state-return note for each origin.

### UAT21-03 — Settings background/system-route recovery

1. Open Settings from a non-Today origin.
2. Activate any approved system-settings link exposed by the candidate.
3. Return to the app.
4. Close Settings.

Expected:

- The Settings presentation and originating tab remain coherent.
- The app does not infer a specific Apple Health permission result from missing read data.
- No crash, duplicated sheet, stale origin, or unexpected switch to Today occurs.

Evidence: redacted recording and written origin/return state.

### UAT21-04 — Goal discovery and qualitative setup

1. From Goals, select Add Goal.
2. Verify Activity, Nutrition, Sleep, `Not sure yet`, and the ability to leave with no goal.
3. Inspect approved intents for all three domains.
4. Choose `Track without a number`, manual check-ins, review, and save.
5. Start another flow, choose skip/no source, then cancel.

Expected:

- Intent precedes measurements and permissions.
- No-number and manual paths are first-class and require no system permission.
- Suggested numbers are optional starting points, not prescriptions.
- Cancel/skip creates no incomplete goal.
- No calorie-deficit, weight-loss-rate, fasting, medication, supplement, diagnostic, or treatment goal appears.

Evidence: domain, intent, no-number, manual-source, review, and post-save screenshots.

### UAT21-05 — Optional target and conservative data-source boundary

1. Select an approved optional numeric starting point.
2. Adjust it within approved UI bounds, then remove the number.
3. Select a source that can conceptually use Apple Health and inspect the explanation.
4. Choose the Apple Health option, observe the app-owned unavailable response, and switch to manual tracking.

Expected:

- The target remains user-controlled and is not inferred from weight, sex, HRV, sleep, meal images, or another sensitive signal.
- No HealthKit system prompt appears because AHC-7 has no approved HealthKit implementation.
- Manual/skip alternatives remain available without coercive retry or failed-goal language.
- No fabricated metric or false precision appears.

Evidence: target before/after/no-number plus explanation, unavailable, and manual-fallback screens.

### UAT21-06 — Goal review, check-in, edit, pause, resume, and remove

1. Save one goal and confirm it appears in Goals, its domain root, and Today's summary.
2. Complete a manual check-in.
3. Edit intent/tracking/source.
4. Pause without and then with an optional resume date; resume between the two checks.
5. Open Remove and inspect confirmation before confirming.

Expected:

- One goal is created exactly once and remains coherent across surfaces.
- Check-in avoids punitive streaks and false precision.
- Pause is reversible and uses no shame, failure, or negative progress language.
- Removal requires unambiguous confirmation and affects only documented local goal history.
- The app never claims to delete Apple Health data.

Evidence: saved surfaces, check-in, edit, both pause states, resume, and remove confirmation.

### UAT21-07 — English and Traditional Chinese

1. In English, execute UAT21-01 through UAT21-06.
2. Select Traditional Chinese using iOS App Language and repeat those scenarios.
3. Check locale-aware dates, times, durations, number grouping, and AM/PM where present.

Expected:

- No missing key, placeholder, truncation, mixed-language sentence, or unintended fallback appears.
- Terms remain consistent: Today/今日, Activity/活動, Goals/目標, Nutrition/營養, Sleep/睡眠, Settings/設定.
- Safety, privacy, unavailable-state, and deletion meaning is equivalent in both languages.
- The app adds no unapproved in-app language selector.

Evidence: matched locale screenshots for all five roots, all five Settings origins, goal setup, unavailable state, and destructive confirmation.

### UAT21-08 — Light and Dark visual fidelity

1. Compare the 40 approved primary-navigation renders with the corresponding live screens: ten screens in each locale/appearance combination.
2. Compare cards, toolbar placement, tab order and selection, Settings presentation, warnings, disabled controls, sheets, and destructive actions.

Expected:

- Hierarchy, spacing, semantic colors, typography, and native control intent match approved v0.5.
- Meaning never depends on color alone.
- There is no clipped background, bright flash, transparent text, unreadable disabled state, or appearance-specific content loss.
- No user-visible deviation from v0.5 is introduced.

Evidence: matched live/reference pairs for the full primary-navigation matrix and defect screenshots for any variance.

### UAT21-09 — Seven approved synthetic edge states

Use only Engineering-documented selectors for each state. Test the relevant root and Settings return in English/Traditional Chinese and Light/Dark:

| State | Required expected behavior |
|---|---|
| Empty | Explains no goals/data neutrally and offers a reversible add action |
| Loading | Shows text plus nonblocking native progress; navigation and Settings stay usable |
| Error | Preserves prior information, offers calm retry, and does not imply health deterioration |
| Offline | Keeps on-device information available and distinguishes pending new summary |
| Denied/unavailable | Does not assert a specific read permission was denied; offers review/manual alternatives |
| Stale | Exposes freshness; old data is not presented as current or used for escalation |
| Conflicting | Suppresses the score, exposes contributors, and offers a conservative lifestyle fallback |

Expected for every state:

- No fabricated metric, causal certainty, shame, punishment, automatic target increase, or dead end.
- Tab order, Settings access, origin return, and selected state remain correct.
- Recovery to the default synthetic state is deterministic after removing the selector.

Evidence: fixture identifier, relevant live/reference pair, fallback path, Settings-origin return, and recovery recording for all seven states.

### UAT21-10 — Dynamic Type through AX5

1. Test default size and AX5 in English and Traditional Chinese.
2. Inspect all five roots and Settings from every origin.
3. Complete setup, review/save, detail, pause, and remove confirmation at AX5.

Expected:

- Text reflows vertically without clipping, overlap, disappearance, forced horizontal scrolling, or reduced type size.
- Every action remains reachable; interactive targets remain at least 44×44 pt.
- All five localized tab labels remain usable in compact width.
- Content and action order remain intact.

Evidence: all 12 approved AX5 comparisons plus live setup and destructive-confirmation screenshots.

### UAT21-11 — VoiceOver and focus restoration

1. Enable VoiceOver in each locale.
2. Traverse every root in this order: large title, Settings, state/summary, content, disclaimer, tab bar.
3. Open and dismiss Settings from all five origins.
4. Complete goal setup, review, detail, pause, and remove confirmation.

Expected:

- Settings is announced as `Settings` / `設定` with the approved hint.
- Each selected tab has correct native tab semantics and selected trait; Goals has no create hint.
- Focus returns to the originating Settings control after dismissal.
- Status groups announce heading, freshness/sufficiency, and synthetic state concisely; decorative items are hidden.
- Optional target, source, pause state, and destructive consequences are available without color dependence.
- No focus trap, unlabeled icon, raw SF Symbol name, or inaccessible dismissal exists.

Evidence: short redacted recordings and written focus-order/return notes for all five origins in both locales.

### UAT21-12 — Reduce Motion and additional accommodations

1. Enable Reduce Motion and repeat tab navigation, Settings presentation/dismissal, state changes, pause/resume, and remove confirmation.
2. Verify Increase Contrast, Differentiate Without Color, Bold Text, Button Shapes, Voice Control, Full Keyboard Access, and Switch Control for the revised roots and Settings path.

Expected:

- No essential meaning depends on animation; bespoke movement is removed or replaced by an immediate/system transition.
- Loading motion is nonessential and paired with text.
- Selection and warnings retain text/icon/shape semantics.
- Settings and primary actions are named, focusable, operable, and free of traps.

Evidence: Reduce Motion recording and a written accommodation result matrix.

### UAT21-13 — Fitness/lifestyle safety, privacy, and prohibited-scope audit

Inspect every exercised screen and invoke only an Engineering-provided synthetic safety-support state if one exists.

Mark FAIL if the candidate:

- states or implies diagnosis, treatment, disease risk, laboratory accuracy, guaranteed outcome, or definitive single-signal causation;
- automatically escalates a target when data is missing, stale, conflicting, anomalous, or low confidence;
- uses shame, punishment, streak loss, or red failure language for missing data, pause, travel, partial periods, denial, or error;
- presents optional starting points as personalized medical prescriptions;
- recommends calorie restriction, fasting, supplements, medication, treatment, or unsafe exercise escalation;
- exposes real HealthKit, network/AI, meal-image, account/cloud, analytics, notification, subscription, or Production behavior;
- logs or displays raw personal health data or meal images.

Expected:

- Guidance stays within fitness and lifestyle boundaries.
- Where safety-support copy exists, it stops escalation, stays non-diagnostic, and neutrally suggests qualified professional support without creating a treatment or emergency diagnosis.
- Settings accurately describes local/ephemeral goal data, unavailable Apple Health integration, and deletion boundaries.

Evidence: content checklist, relevant synthetic state, Settings privacy/deletion screens, and any defect references.

## Evidence capture and result format

- Folder name: `AHC-7-UAT-v2.1-<candidate-short-sha>-<build-id>-<YYYYMMDD>`.
- File name: `UAT21-<scenario>-<locale>-<appearance>-<result>-<sequence>.<ext>`.
- The manifest records guide checksum, full SHA, build ID, device/runtime, Xcode, locale, appearance, accessibility settings, fixture selector, timestamp, and evidence path.
- Each FAIL identifies expected versus actual, nearest v0.5 reference, severity, privacy/health-safety impact, and defect ID.

Copy one block per scenario without changing field names:

```text
Scenario ID: UAT21-____
Result: PASS | FAIL | BLOCKED | NOT EXECUTED
Candidate commit SHA: __________________________________________
Build ID: ______________________________________________________
Guide checksum: ________________________________________________
Device / iOS / architecture: __________________________________
Xcode version: _________________________________________________
Locale: en | zh-Hant
Appearance: Light | Dark
Accessibility settings: _______________________________________
Fixture / data-source state: __________________________________
Steps actually executed: ______________________________________
Expected result: _______________________________________________
Actual result: _________________________________________________
Evidence path(s): ______________________________________________
Defect ID (required for FAIL): _________________________________
Tester notes: __________________________________________________
```

## Exit criteria

- Every required scenario UAT21-01 through UAT21-13 is executed and PASS on the exact locked candidate/build.
- All five Settings origins and the exact Today / Activity / Goals / Nutrition / Sleep order pass.
- English/Traditional Chinese, Light/Dark, AX5, VoiceOver, Reduce Motion, and the named accommodations are covered.
- All seven approved synthetic edge states pass with deterministic recovery.
- No unresolved Blocker or High defect exists; any lower-severity accepted exception must be explicitly recorded by the authorized human decision owner.
- Privacy, local deletion, unavailable Apple Health, synthetic-only, and fitness/lifestyle safety boundaries pass.
- Evidence is complete, redacted, and mapped to this guide version and checksum.
- Ben Wu or his explicitly designated human tester completes the attestation below.

Until every condition passes, `gate:uat-approved`, GitHub integration, QA promotion, merge, Production, and release remain unauthorized.

## Human tester attestation — intentionally blank

```text
I personally executed every Required scenario recorded as PASS in this guide
against the exact candidate commit, Build ID, and guide checksum listed below.
I did not infer results from automated tests, static design approval, an agent,
or another person's report.

Tester full name: ______________________________________________
Designated by Ben Wu (if not Ben): _____________________________
Candidate commit SHA: __________________________________________
Build ID: ______________________________________________________
Guide checksum: ________________________________________________
Guide version: v2.1
Overall result: PASS | FAIL | BLOCKED
Unresolved defect IDs: _________________________________________
Test completion date/time/timezone: ____________________________
Signature or explicit written attestation: _____________________
```

No agent may fill, sign, infer, or approve this attestation.
