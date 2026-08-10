---
artifact_id: AHC-7-PERSONAL-GOALS-AC-v0.1
issue: AHC-7
artifact_type: acceptance-criteria
owner_role: product-manager
status: DRAFT / PENDING BEN WU WIREFRAME REVIEW
version: v0.1
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: personal-goals-wireframe-v0.1
approver: null
approved_at: null
---

# Personal Goals Acceptance Criteria v0.1

> **DRAFT / PENDING BEN WU WIREFRAME REVIEW.** “Verified by” describes future evidence only.

| ID | Testable acceptance criterion | Future evidence |
|---|---|---|
| PG-AC-01 | Goals is reachable as a clearly labeled primary destination using the Product Owner-approved five-tab IA; no sixth compact tab is introduced unless separately approved. | Wireframe review; UI test |
| PG-AC-02 | A user can choose Activity, Nutrition, Sleep, any combination, “Not sure yet,” or no goal. | UAT PG-01 |
| PG-AC-03 | Each domain offers at least three plain-language lifestyle intents in complete English and Traditional Chinese. | Localization test; UAT PG-02 |
| PG-AC-04 | Every setup flow offers “Track without a number”; suggested numeric targets are optional, editable, and labeled as starting points rather than prescriptions. | UI test; UAT PG-03 |
| PG-AC-05 | No calorie deficit, weight-loss rate, fasting, medication, supplement, diagnostic, or disease-treatment target appears. | Content/scope review |
| PG-AC-06 | Goal selection and saving can complete without granting HealthKit access; denied, revoked, missing, stale, or unsupported data produces a neutral fallback. | UI test; UAT PG-04 |
| PG-AC-07 | Any HealthKit request occurs in context after goal selection, names the purpose, requests only approved types, and provides manual/skip alternatives. | Privacy inspection; UAT PG-05 |
| PG-AC-08 | Active Goals communicates intent, optional target, period, source, freshness/data sufficiency, and status without relying on color alone. | Accessibility review |
| PG-AC-09 | A user can edit, pause with optional resume date, resume, and remove a goal; pausing suppresses negative progress language and removal explains Apple Health data is unaffected. | UI test; UAT PG-06 |
| PG-AC-10 | Today may summarize selected goals but does not shame, penalize missing data, or escalate targets automatically. | Content review; UAT PG-07 |
| PG-AC-11 | The flow remains operable with VoiceOver, Reduce Motion, Dark Mode, and the largest supported Accessibility Dynamic Type size. | Accessibility test; UAT PG-08 |
| PG-AC-12 | Goal preferences, health values, sleep values, and meal data do not appear in analytics, logs, repository artifacts, or issue comments. | Privacy/code review |
| PG-AC-13 | Settings provides understandable goal-history deletion and distinguishes app data from Apple Health data. | UAT PG-09 |
| PG-AC-14 | Persistent sleep difficulty, pain/severe fatigue, and eating-related safety copy remains non-diagnostic and directs users to qualified help without generating a treatment plan. | Safety review |
| PG-AC-15 | No Engineering handoff occurs until Ben explicitly approves this exact wireframe version and a later complete high-fidelity visual version. | Approval records |

## Proposed UAT scenarios

- **PG-01:** Create an Activity goal without a number and without permissions.
- **PG-02:** Create Nutrition and Sleep goals in English, switch to Traditional Chinese, and verify meaning and layout.
- **PG-03:** Inspect an optional official-guidance preset, customize it downward, and remove the number entirely.
- **PG-04:** Deny/revoke HealthKit access and continue with manual tracking.
- **PG-05:** Confirm each contextual permission explanation names the selected purpose and data type.
- **PG-06:** Edit, pause, resume, then remove a goal; verify Apple Health data warning.
- **PG-07:** Create missing/stale data and confirm neutral Today language.
- **PG-08:** Complete setup with VoiceOver and largest Dynamic Type in Light and Dark appearance.
- **PG-09:** Delete local goal history and verify the distinction from Apple Health.

## Gate status

No approval gate is granted. The next valid gate is Ben Wu's explicit review of `personal-goals-wireframe-v0.1`.
