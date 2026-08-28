---
artifact_id: AHC-12-TODAY-DASHBOARD-PRODUCT-AMENDMENT-v0.7
issue: AHC-12
artifact_type: product-amendment
owner_role: product-manager
status: complete-awaiting-wireframe-approval
version: v0.7
created_at: 2026-08-17
updated_at: 2026-08-17
candidate_commit: null
design_version: today-dashboard-wireframe-v0.7
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/user-testing/AHC-12/results/local-uat-v0.6-0b59d4a-ben-wu-2026-08-17.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.7.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.7.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.7/README.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.7.md
---

# AHC-12 Today Dashboard — Product Amendment v0.7

> **PRODUCT AMENDMENT COMPLETE / COMPLETE WIREFRAME APPROVAL REQUIRED / NOT READY FOR UI/UX OR ENGINEERING.** This narrow amendment responds only to Ben Wu’s direct Local UAT feedback against candidate `0b59d4a`. Unchanged v0.6 Product requirements remain authoritative. Prior `high-fidelity-v0.2` approval does not cover these visible changes.

## Problem statement

The v0.6 candidate makes fixed check-in choices look like sequential prose, gives three plan actions unrelated visual treatments, labels the context flow with the ambiguous verb “Adjust,” leaks internal localization keys in at least one visible menu state, and uses “priorities” where the app’s established destination is Goals. These defects reduce comprehension and make safe context disclosure harder to discover.

## Amendment scope

### 1. Quick check-in uses three consistent native menu rows

Energy, Soreness, and Stress each use one compact native selection row. The row contains a localized label, current localized value, and disclosure indicator. Activating the row opens a native menu containing `Not set` plus the three approved values; the selected value has a native checkmark. Choices are not simultaneously laid out as a sentence, segmented prose, or a horizontal list.

| Row | English choices | Traditional Chinese choices |
|---|---|---|
| Energy / 精神狀態 | Not set / Low / Okay / High | 未設定 / 低 / 尚可 / 高 |
| Soreness / 痠痛程度 | Not set / None / Some / A lot | 未設定 / 無 / 一些 / 很多 |
| Stress / 壓力程度 | Not set / Low / Medium / High | 未設定 / 低 / 中等 / 高 |

Stress adopts the same menu-row control. Rationale: all three inputs are optional, single-select, ordinal, and participate in the same atomic Save action. A different Stress control would create unnecessary interaction inconsistency and VoiceOver complexity without improving safety. High Stress retains the existing conservative effect and can only keep or reduce plan intensity.

The three rows remain optional. `Save` applies all current selections atomically; `Skip` changes nothing; `Edit check-in` restores current values. A menu selection alone does not commit the check-in.

Accessibility contract:

- Minimum row target 44×44 pt; row grows at larger Dynamic Type.
- VoiceOver announces label, current value, optional state, and “button, shows menu.”
- Menu items expose localized value and selected state; focus returns to the originating row.
- Keyboard, Switch Control, Voice Control, Bold Text, Button Shapes, and AX5 remain operable.

### 2. Today’s plan uses a symmetric action group

The three actions appear as a vertical, full-width action group with identical width, minimum height, corner treatment, icon alignment, label alignment, and spacing:

1. **Mark done / 標記完成** — prominent filled primary action.
2. **Update today’s context / 更新今日情境** — bordered secondary action.
3. **Why this plan / 為何這樣安排** — bordered secondary action.

This preserves a deliberate hierarchy without the visually unrelated button/link mixture seen in v0.6. At AX5, the same stack grows vertically; labels never truncate. After completion, the primary row becomes `Undo completion / 取消完成`, with the same geometry. The two secondary actions remain available when relevant.

### 3. Context adjustment purpose and wording

`Adjust` and `Adjust today’s plan` are retired. The single user-facing term is:

- Action and sheet title: **Update today’s context**
- Traditional Chinese: **更新今日情境**

The sheet must explain its purpose before choices:

- English: **“Tell us about circumstances affecting today’s activity. Your selection may keep or reduce today’s plan intensity; it can never increase it.”**
- Traditional Chinese: **「告訴我們今天有哪些情境會影響活動安排。你的選擇只可能維持或降低今日計畫強度，絕不會提高強度。」**

Supporting line:

- English: **“Optional. Choose one. No symptom details or free text are collected.”**
- Traditional Chinese: **「選填。請選擇一項；不會蒐集症狀細節或自由輸入文字。」**

Fixed localized choices:

- Travel / 旅行中
- Planned rest / 計畫休息
- Feeling unwell / 感到身體不適
- Pain or injury / 疼痛或受傷
- Unusual fatigue / 和平常不同的疲勞
- No additional context / 沒有其他情境

There is no `Other` free-text path. `No additional context` clears a prior context. The selection may preserve the current plan or replace it with a more conservative plan; it never raises duration, intensity, load, or urgency. Feeling unwell, pain/injury, and unusual fatigue continue to suppress escalatory training guidance without diagnosis, symptom assessment, severity/urgency evaluation, or treatment advice.

### 4. No localization-key leakage

Every visible and accessibility-facing string must resolve to user-facing English or Traditional Chinese before rendering. Internal identifiers such as `today.context.travel`, `today.*`, `nav.*`, `fixture.*`, or any dotted key-like token must never appear in labels, values, menus, alerts, sheets, accessibility labels, screenshots, or Production/fail-closed states.

If localization lookup is missing or malformed, the affected optional control fails closed: it does not show the raw key and does not apply a context change. Engineering later must add automated coverage enumerating every Today fixture, menu item, action, and both launch locales and rejecting raw key-pattern output. This amendment authorizes no code or test change yet.

### 5. Goals terminology

Replace the Today section and action vocabulary consistently:

| Former | v0.7 English | v0.7 Traditional Chinese |
|---|---|---|
| Your priorities | Your Goals | 你的目標 |
| Review priorities | Review Goals | 查看目標 |
| Choose a priority | Choose a Goal | 選擇目標 |
| No priorities | No Goals yet | 尚未建立目標 |
| +N more priorities | +N more Goals | 另有 N 個目標 |

The section still shows up to three active user-ordered Goals and preserves the existing route to the Goals tab. Today does not create, infer, reorder, or health-rank Goals.

## Updated flow

```text
Today
├── Quick check-in
│   ├── Energy menu row
│   ├── Soreness menu row
│   ├── Stress menu row
│   ├── Save (atomic)
│   └── Skip
├── Today’s one plan
│   ├── Mark done / Undo completion
│   ├── Update today’s context
│   │   ├── purpose + conservative-effect disclosure
│   │   ├── one fixed localized context
│   │   └── Apply / Cancel
│   └── Why this plan
└── Your Goals
    └── Review Goals → Goals tab
```

## Edge behavior

- Menus remain available in synthetic limited/unavailable states where manual check-in is allowed.
- Selecting conservative context while offline applies only to session-local deterministic behavior and preserves original freshness.
- Missing localized text suppresses the affected optional action rather than exposing a raw key.
- Context selection in low-confidence, stale, contradictory, anomalous, or unavailable states cannot unlock a higher-intensity plan.
- Repeated selection is idempotent; changing or clearing context recalculates only within approved deterministic rules and never exceeds the original safe plan.
- Dismissal without Apply changes nothing and restores focus to `Update today’s context`.

## Unchanged v0.6 scope and non-goals

All v0.6 safety, privacy, confidence, freshness, contributor, daypart, nutrition, synthetic/fail-closed, accessibility, localization, and five-tab requirements remain unchanged. This amendment adds no real HealthKit, AI/provider calls, persistence, analytics, account, notification, subscription, medical interpretation, open text, diagnosis, treatment, disease prediction, or unsafe exercise escalation. AHC-11 remains the dependency for any future computed recovery output.

## Dependencies and gate impact

- Ben’s UAT changes request invalidates prior wireframe/high-fidelity authorization for this revised behavior.
- Ben Wu must explicitly approve complete `today-dashboard-wireframe-v0.7` before UI/UX begins.
- UI/UX must then produce a complete revised high-fidelity package covering all affected locales, appearances, accessibility sizes, check-in menu states, plan action states, context states, Goals variants, and key-leak fallback.
- Engineering remains blocked until the revised high-fidelity package receives separate explicit Ben approval.
- Candidate `0b59d4a` remains historical changes-requested evidence and is not UAT-approved.

