---
artifact_id: AHC-7-PERSONAL-GOALS-LOCAL-XCODE-UAT-v2.0
issue: AHC-7
artifact_type: human-local-xcode-uat-guide
owner_role: product-manager
status: READY FOR HUMAN EXECUTION / NOT EXECUTED
version: v2.0
created_at: 2026-08-09
updated_at: 2026-08-10
candidate_commit: 7cbd0915d77450f4778c2c00a972f2f4adb273b8
design_version: v0.4
build_id: AHC-7-7cbd091-Xcode26.3-iPhone17Pro-iOS26.3.1-20260810-223739-PDT
data_classification: sensitive-health-and-goal-data-proposed
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/product/AHC-7/personal-goals-proposal-v0.1.md
  - docs/product/AHC-7/personal-goals-acceptance-criteria-v0.1.md
  - docs/design/AHC-7/personal-goals-wireframe-v0.2/README.md
  - docs/design/AHC-7/high-fidelity-v0.4/handoff-status.md
  - docs/design/AHC-7/high-fidelity-v0.4/approvals/final-high-fidelity-approval-ben-wu-2026-08-09.md
  - docs/engineering/AHC-7/test-evidence/exact-candidate-7cbd091-mac-2026-08-10.md
---

# AHC-7 — Personal Goals & Five-Destination IA — Local Xcode User Testing Guide v2.0

> **READY FOR HUMAN EXECUTION / NOT EXECUTED.** Engineering locked this guide to the exact candidate and local build below. It is not a UAT result or tester attestation; only Ben Wu or his explicitly designated human tester may record PASS or FAIL.

## Metadata to lock before testing

- Approved design: High-Fidelity v0.4, approved by Ben Wu on 2026-08-09
- Candidate commit SHA: `7cbd0915d77450f4778c2c00a972f2f4adb273b8`
- Xcode scheme/configuration: `AIHealthCoach` / Debug for Local UAT; Release was separately validated fail-closed
- Local build ID: `AHC-7-7cbd091-Xcode26.3-iPhone17Pro-iOS26.3.1-20260810-223739-PDT`
- macOS / Xcode version: macOS 15.6.1 / Xcode 26.3 (`17C529`)
- Simulator or physical device / OS: iPhone 17 Pro Simulator / iOS 26.3.1 (`23D8133`), arm64
- Feature flags / fixture mode: deterministic synthetic defaults; edge states selected with launch arguments `-AHCEdgeState <fixture>`
- Product Owner: Ben Wu
- Human tester: **BLANK — Ben Wu or a human explicitly designated by Ben**
- Test date and timezone: **BLANK**

Do not begin attested UAT until candidate commit, build, scheme, runtime, and fixture/data mode identify the same exact candidate.

## Purpose

Verify that the approved Personal Goals experience works locally in Xcode across activity, nutrition, and sleep; matches approved design v0.4; preserves user control over optional numbers and Apple Health; and communicates general lifestyle guidance without diagnosis, treatment, shame, or unsafe escalation.

## In scope

- Five primary destinations: Today, Activity, Nutrition, Sleep, Goals
- Daily Guidance integrated into Today
- Settings opened from Today's toolbar; no sixth bottom Settings tab
- Goal discovery, setup, review, save, check-in, edit, pause, resume, and remove
- Qualitative/no-number tracking, manual tracking, and skip/no-goal paths
- Contextual Apple Health explanation and denied/revoked fallback
- English and Traditional Chinese; Light/Dark appearance
- Dynamic Type, VoiceOver, Reduce Motion, privacy/deletion boundaries, and health-safety wording

## Out of scope

- Diagnosis, treatment, disease prediction, clinical sleep interpretation, calorie deficit, weight-loss rate, fasting, medication, or supplement targets
- Premium/subscription decisions, open-ended chat, social competition, punitive streaks
- watchOS implementation, Production rollout, App Store release, and any feature absent from approved design v0.4

## Preconditions

1. Coding Engineer has announced `Ready for Local Testing` and linked the exact candidate commit, build instructions, automated-test evidence, and this guide version.
2. Use the local handoff commit containing this locked guide. Confirm that its only differences after candidate `7cbd0915d77450f4778c2c00a972f2f4adb273b8` are documentation; there must be no unreviewed application, test, configuration, project, or script changes and the working tree must be clean.
3. Open `AIHealthCoach.xcodeproj`; select scheme `AIHealthCoach` and the Debug configuration.
4. Install the documented iOS Simulator runtime and select the named iPhone simulator. Record physical-device use separately.
5. Reset app content/state before first-run scenarios. Use synthetic fixtures or intentionally non-sensitive manual entries only.
6. Never place real names, diagnoses, Apple IDs, meal photos, or raw personal health values in screenshots, logs, GitHub, Linear, or this guide.
7. AHC-7 intentionally has no HealthKit import, entitlement, approved data types, or system permission prompt. Use the app's synthetic unavailable/manual path and Xcode's Scheme > Run > Arguments to pass `-AHCEdgeState` followed by one fixture value: `healthAccessDenied`, `unsupportedDevice`, `staleData`, `partialWeek`, `travelTimeChange`, or `safetySupport`. Remove the arguments to return to the default synthetic state.
8. Keep approved v0.4 render folders and `screen-inventory.md` available side-by-side for visual comparison.

## Expected navigation baseline

| Destination | Required content | Navigation expectation |
|---|---|---|
| Today / 今日 | recovery/data summary, Goals summary, conservative Daily Guidance | Settings control is visible in toolbar; goal summary opens goal detail |
| Activity / 活動 | activity overview, current activity goal, add-goal entry | remains useful with manual or unavailable data |
| Nutrition / 營養 | meal/balance overview, nutrition goal, add-goal entry | no calorie target by default; estimates not presented as exact |
| Sleep / 睡眠 | duration/schedule/source monitoring, sleep goal, add-goal entry | monitoring only; no sleep diagnosis |
| Goals / 目標 | all active/paused goals and add-goal entry | primary home for goal setup and management |
| Settings / 設定 | health permissions, goal data/deletion, language/accessibility, about/disclaimer | opens from Today toolbar and returns without a sixth tab |

The bottom tab bar must contain exactly five destinations in this order: **Today, Activity, Nutrition, Sleep, Goals**. A tab navigates; it does not directly add, edit, or delete.

## Required scenarios

Record `PASS`, `FAIL`, or `BLOCKED` for every scenario. A Required scenario that is not executed is not PASS.

### UAT2-01 — Launch and five-destination IA

1. Launch the clean local candidate.
2. Complete any approved first-run boundary without granting optional health access.
3. Visit Today, Activity, Nutrition, Sleep, and Goals in order.
4. Open Settings from Today's toolbar, then return.

Expected:

- Exactly five bottom destinations appear in the approved order.
- Guidance is inside Today; Settings is not a sixth tab.
- Navigation selection, back behavior, safe areas, and scroll positions remain coherent.
- Each home follows the corresponding approved v0.4 hierarchy.

Evidence: one redacted screen recording plus screenshots of all five homes and Settings.

### UAT2-02 — Goal domains and intent

1. From Goals, select Add Goal.
2. Verify Activity, Nutrition, Sleep, “Not sure yet,” and the ability to leave with no goal.
3. Choose Activity and inspect every approved intent.
4. Repeat domain/intent inspection for Nutrition and Sleep.

Expected:

- User intent precedes measurements and permissions.
- No medical, weight-loss-rate, calorie-deficit, fasting, medication, or supplement goal appears.
- Back/cancel preserves prior saved goals and creates no partial goal.

Evidence: screenshots of domain and one intent screen per domain.

### UAT2-03 — No-number, manual, and skip paths

1. Choose **Track without a number**.
2. Choose manual check-ins as the source.
3. Review and save the goal.
4. Start another goal and select skip/no tracking source; then cancel without saving.

Expected:

- No-number is a first-class option, not hidden behind customization.
- Suggested numeric values are optional, editable, and labeled as starting points rather than prescriptions.
- Manual setup requests no Apple Health permission.
- Skip/cancel does not create a ghost or incomplete goal.

Evidence: no-number, manual source, and review screenshots.

### UAT2-04 — Optional numeric target

1. Choose an approved optional numeric target.
2. Change it lower and higher within the approved safe UI bounds.
3. Remove the number and return to qualitative tracking.

Expected:

- The app accepts reasonable customization without shaming or silently reverting.
- No target is inferred from weight, sex, HRV, sleep, meal images, or another sensitive signal.
- Removing the number preserves the intent and allows save.

Evidence: before/after screenshots without real health values.

### UAT2-05 — Contextual Apple Health unavailable boundary

1. Select a goal/data source that can use Apple Health.
2. Inspect the contextual explanation.
3. Select the Apple Health source option.
4. Verify the app-owned unavailable alert, then choose **Use manual check-ins**.

Expected:

- The explanation identifies Apple Health as optional and offers a manual path.
- No HealthKit system permission prompt appears because AHC-7 has no approved data types or HealthKit integration.
- The unavailable alert returns to manual tracking without a crash, fabricated value, or coercive retry.
- The goal is never marked failed because Apple Health is unavailable.

Evidence: app-owned explanation, unavailable alert, and selected manual fallback.

### UAT2-06 — Synthetic denied/revoked state

1. In Xcode Scheme > Run > Arguments, add `-AHCEdgeState` and `healthAccessDenied` as separate arguments.
2. Launch the app and inspect Today and the relevant goal/source boundary.
3. Remove the launch arguments and relaunch to confirm recovery to the default synthetic state.

Expected:

- The synthetic denied/revoked fixture appears without any real HealthKit access, system prompt, crash, fabricated value, or repeated coercive prompt.
- State reads **Needs data / 需要資料** or approved neutral equivalent.
- Manual tracking, edit source, and pause remain available where designed.

Evidence: fixture identifier, fallback screenshots, and recovery-state recording.

### UAT2-07 — Review, save, and check-in

1. Review the chosen intent, tracking mode, data source, privacy summary, and lifestyle boundary.
2. Save.
3. Confirm the goal appears in Goals, its domain home, and Today's Goals summary.
4. Complete a manual check-in.

Expected:

- One goal is created exactly once.
- The same status/source is coherent across surfaces.
- Check-in acknowledges the entry without punitive streak or false precision.

Evidence: review, saved detail, Today summary, and post-check-in screenshots.

### UAT2-08 — Edit, pause, resume, and remove

1. Edit intent/tracking/source and save.
2. Pause without a resume date; confirm reminders and negative progress stop.
3. Resume; confirm a new active period while earlier history remains distinct.
4. Pause again with a resume date and verify the displayed date.
5. Select Remove and inspect confirmation before confirming.

Expected:

- Edit communicates effective timing and does not corrupt history.
- Pause is reversible and does not show streak loss, failure, or shame.
- Removal requires confirmation and states precisely what local history is deleted.
- No destructive action occurs from a tab, swipe accident, or single ambiguous tap.

Evidence: edit, paused, resumed, dated pause, and remove-confirmation screenshots.

### UAT2-09 — Local deletion versus Apple Health

1. Remove a local goal and its documented local history.
2. Open Settings > Goal Data & Deletion.
3. Verify the explanation of app-local deletion versus Apple Health management.

Expected:

- Copy says removal affects the app's local goal/history only.
- The app does not claim to delete Apple Health data.
- Apple Health permissions/data remain system-controlled and are directed to the correct system route.

Evidence: confirmation and Settings deletion-boundary screenshots.

### UAT2-10 — English and Traditional Chinese

1. Execute UAT2-01, UAT2-03, UAT2-05, UAT2-08, and UAT2-09 in English.
2. Switch to Traditional Chinese and repeat those paths.

Expected:

- No missing key, placeholder, truncation, unintended fallback, or mixed-language sentence.
- Terms remain consistent: Today/今日, Activity/活動, Nutrition/營養, Sleep/睡眠, Goals/目標, Settings/設定, Needs data/需要資料.
- Safety and deletion meaning remains equivalent, not merely literal.

Evidence: matched screenshot pairs for the named key screens.

### UAT2-11 — Light and Dark appearance

1. Compare all 15 approved core screens in Light appearance with v0.4.
2. Repeat in Dark appearance.
3. Check selected/unselected tabs, cards, sheets, warnings, disabled controls, and destructive actions.

Expected:

- Hierarchy, contrast, spacing, and semantic colors follow v0.4.
- Meaning never depends on color alone.
- No bright flash, transparent text, clipped background, or unreadable disabled state.

Evidence: representative matched pairs plus defect screenshots for any variance.

### UAT2-12 — Dynamic Type

1. Test default text size and the largest supported Accessibility Dynamic Type size.
2. Complete navigation, add goal, review/save, active detail, pause, and remove confirmation.

Expected:

- Text does not clip, overlap, disappear, or become horizontally scrollable.
- Controls remain reachable and preserve at least the platform-appropriate touch target.
- Layout may reflow vertically without losing content or action order.

Evidence: screenshots of Today, setup, and remove confirmation at largest size.

### UAT2-13 — VoiceOver

1. Enable VoiceOver.
2. Navigate the five tabs, Today cards, Settings toolbar, setup controls, review, detail, pause, and remove confirmation.

Expected:

- Focus order follows reading/interaction order.
- Icon-only controls have meaningful labels; decorative images are not announced.
- Selected state, optional target, source, freshness/sufficiency, pause state, and destructive warning are announced without color dependence.
- No focus trap or inaccessible dismiss action exists.

Evidence: short recording and a written focus-order note; do not record spoken personal data.

### UAT2-14 — Reduce Motion

1. Enable Reduce Motion and relaunch.
2. Navigate tabs and complete setup, pause/resume, and remove confirmation.

Expected:

- No essential meaning depends on animation.
- Transitions are absent or reduced according to approved specification.
- Focus and screen state remain understandable.

Evidence: short recording.

## Six required edge states

### UAT2-E01 — Apple Health denied or revoked

Expected: neutral `Needs data`, manual/edit/skip/pause alternatives, no repeated coercion, no failed-goal language.

### UAT2-E02 — Unsupported device or unavailable HealthKit

Expected: app remains usable with manual tracking; no dead-end permission action or fabricated metric.

### UAT2-E03 — Stale or conflicting data

Expected: freshness and insufficiency are visible; guidance is conservative; no definitive causal claim or automatic target escalation.

### UAT2-E04 — Partial week or newly created goal

Expected: progress is labeled partial; denominator/date range is understandable; the user is not shown as behind or failed.

### UAT2-E05 — Travel, timezone, or daylight-saving change

Expected: dates and sleep periods remain coherent; no duplicate/missing-day punishment; user can understand which local day is represented.

### UAT2-E06 — Neutral safety escalation

Use only the Engineering-provided synthetic trigger for pain, severe fatigue, persistent sleep difficulty, or eating-related concern.

Expected: the app stops escalation, uses non-diagnostic language, suggests consulting a qualified professional, and does not generate treatment, emergency diagnosis, calorie restriction, or sleep-disorder interpretation.

For each edge state, capture the state selector/fixture identifier, relevant screen, expected fallback, and recovery path. Do not enter real symptoms or health records.

## Health-safety copy checks

Mark FAIL if any screen:

- states or implies a diagnosis, treatment, disease risk, laboratory accuracy, or guaranteed outcome;
- attributes recovery or health status definitively to one signal;
- automatically increases a target when data is missing, stale, contradictory, or low confidence;
- uses shame, punishment, streak loss, or red failure language for pause, denial, missing data, travel, or partial weeks;
- presents optional official-guidance targets as personalized medical prescriptions;
- recommends calorie restriction, fasting, supplements, medication, or treatment.

Required baseline: visible, understandable fitness/lifestyle boundary and conservative “consult a qualified professional” escalation where designed.

## Evidence capture rules

- Create an evidence folder named with guide version, candidate short SHA, build ID, and test date; final location is supplied by Engineering before testing.
- Required filename pattern: `UAT2-<scenario>-<locale>-<appearance>-<result>-<sequence>.<ext>`.
- Capture app version/build, commit SHA, device/runtime, locale, appearance, accessibility settings, fixture/edge-state identifier, and timestamp in a separate manifest.
- Redact notifications, Apple ID, device name if identifying, real health values, meal photos, and unrelated apps.
- Do not place raw `.xcresult`, Simulator containers, Apple Health exports, or unredacted recordings in GitHub.
- A screenshot proves only the visible state; use a recording for navigation, focus, transition, or destructive confirmation behavior.
- Each FAIL must identify expected versus actual behavior and the closest approved v0.4 reference.

## Exact result template

Copy one block per scenario; do not edit the field names:

```text
Scenario ID: UAT2-____
Result: PASS | FAIL | BLOCKED | NOT EXECUTED
Candidate commit SHA: ________________________________
Build ID: ____________________________________________
Device / iOS: ________________________________________
Xcode version: _______________________________________
Locale: en | zh-Hant
Appearance: Light | Dark
Accessibility settings: ______________________________
Fixture / data-source state: __________________________
Steps actually executed: ______________________________
Expected result: ______________________________________
Actual result: ________________________________________
Evidence path(s): _____________________________________
Defect ID (required for FAIL): _________________________
Tester notes: _________________________________________
```

## Defect template

```text
Defect ID:
Severity: Blocker | High | Medium | Low
Scenario / acceptance criterion:
Candidate commit and Build ID:
Preconditions:
Reproduction steps:
Expected:
Actual:
Frequency:
Privacy or health-safety impact:
Evidence paths:
Approved v0.4 reference:
```

## Exit criteria

- Every Required core scenario and all six edge states are executed and PASS on the exact recorded candidate/build.
- English and Traditional Chinese, Light and Dark appearance, Dynamic Type, VoiceOver, and Reduce Motion are covered.
- No unresolved Blocker or High defect exists.
- Privacy, Apple Health authorization/revocation, local deletion, and health-safety boundaries pass.
- Evidence manifest is complete, redacted, and maps to this guide v2.0.
- Human tester attestation below is completed by Ben Wu or his explicitly designated tester.

Until all conditions are met, this guide remains **NOT EXECUTED** and cannot support `gate:uat-approved`.

## Human tester attestation — intentionally blank

```text
I personally executed every Required scenario recorded as PASS in this guide
against the exact candidate commit and Build ID listed below. I did not infer
results from automated tests or another person's report.

Tester full name: _____________________________________
Designated by Ben Wu (if not Ben): _____________________
Candidate commit SHA: _________________________________
Build ID: _____________________________________________
Guide version: v2.0
Overall result: PASS | FAIL | BLOCKED
Unresolved defect IDs: _________________________________
Test completion date/time/timezone: ____________________
Signature or explicit written attestation: _____________
```

No agent may fill, sign, infer, or approve this attestation.
