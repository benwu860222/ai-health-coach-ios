---
artifact_id: AHC-7-PERSONAL-GOALS-PROPOSAL-v0.1
issue: AHC-7
artifact_type: product-proposal
owner_role: product-manager
status: approved
version: v0.1
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: personal-goals-wireframe-v0.1
data_classification: proposed-sensitive-health-data
contains_personal_data: false
approver: Ben Wu
approved_at: 2026-08-09
supersedes: null
---

# AHC-7 Personal Goals Product Proposal v0.1

> **APPROVED PRODUCT PROPOSAL.** Ben Wu approved this proposal on 2026-08-09. Wireframes, high-fidelity design, Engineering, QA, UAT, merge, and release remain unapproved.

## Recommendation

Add a first-class **Goals / 目標** destination, but do **not** ship a sixth compact iPhone tab. Use five primary destinations:

1. Today / 今日
2. Activity / 活動
3. Nutrition / 營養
4. Sleep / 睡眠
5. Goals / 目標

Move daily coaching guidance into Today and open Settings from a clearly labeled toolbar control. This makes movement, nutrition, and sleep equally visible, gives Goals a durable home, and removes two weak top-level containers (generic Health and standalone Guidance). Apple describes tab bars as navigation among top-level app sections, recommends concise labels, and says actions belong in toolbars rather than tabs. [Apple HIG — Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars) (accessed 2026-08-09).

If preserving the current five-tab shell is mandatory, the fallback is to replace **Guidance** with **Goals**, keep sleep inside Health, and keep Settings as the fifth tab. A sixth tab is not recommended for the MVP because labels and touch targets become crowded and the information architecture becomes harder to scan.

## Problem and target users

Adults in Taiwan and the United States who want one understandable lifestyle plan across movement, food, and sleep. Today, users see isolated data but cannot express what they want to improve, choose a sustainable target, or pause a goal when life changes.

The experience is for general fitness and lifestyle support, not diagnosis, treatment, weight-loss prescription, eating-disorder care, or sleep-disorder management.

## Desired outcomes and measures

- Users can create, edit, pause, resume, or remove a goal without connecting HealthKit.
- Users can choose at least one goal in each domain: Activity, Nutrition, and Sleep.
- At least 70% of usability-test participants can create a nonnumeric goal without help.
- At least 80% can explain the difference between a selected goal and an observed HealthKit metric.
- At least 90% can find pause/remove and understand that deleting a goal does not delete Apple Health data.
- No participant interprets a suggested target as a medical prescription in moderated testing.

These are proposed usability targets, not Production analytics commitments.

## Evidence-based goal model

Official guidance informs optional presets, but never silently enrolls users or overrides their choice:

- US HHS guidance says adults can build toward 150–300 minutes of moderate aerobic activity weekly plus muscle strengthening on two days; inactive people should start small. [ODPHP Physical Activity Guidelines Q&A](https://odphp.health.gov/our-work/nutrition-physical-activity/physical-activity-guidelines/about-physical-activity-guidelines/questions-answers) (accessed 2026-08-09).
- Taiwan HPA similarly promotes accumulating 150 minutes of moderate activity weekly, while encouraging gradual, practical daily action. [Taiwan HPA health management guidance](https://www.hpa.gov.tw/5020/19885/n) (accessed 2026-08-09).
- Taiwan HPA's My Plate uses six food groups and emphasizes balanced variety rather than calorie-only behavior. [Taiwan HPA My Plate handbook](https://www.hpa.gov.tw/3821/ebc) (accessed 2026-08-09).
- USDA notes that food amounts depend on age, sex, height, weight, activity, and pregnancy/breastfeeding, supporting customizable rather than universal numerical defaults. [USDA MyPlate — Vegetables](https://www.myplate.gov/web/web/eat-healthy/vegetables) (accessed 2026-08-09).
- CDC says sleep need varies by age; adults 18–60 generally need at least seven hours, while quality also matters. [CDC About Sleep](https://www.cdc.gov/sleep/about/index.html) (accessed 2026-08-09).
- HealthKit is permission-based and users retain control over sharing. Apps must handle permission and data changes made outside the app. [Apple HealthKit overview](https://developer.apple.com/documentation/healthkit) and [Apple HIG — HealthKit](https://developer.apple.com/design/human-interface-guidelines/healthkit) (accessed 2026-08-09).

## Goal taxonomy and selectable examples

Every category begins with intent, then offers an optional measurement. **No numeric target** is always available.

| Domain | Intent choices (EN / zh-Hant) | Optional measurable examples |
|---|---|---|
| Activity / 活動 | Move more / 增加日常活動; Build strength / 增強肌力; Improve consistency / 建立規律; Recover better / 改善恢復 | active minutes/week; strength days/week; stand or move reminders; workout consistency |
| Nutrition / 營養 | Eat more balanced meals / 飲食更均衡; Add vegetables and fruit / 增加蔬果; Eat regularly / 規律用餐; Support training / 支持訓練需求 | balanced-meal days/week; vegetable/fruit meal check-ins; meal-photo or manual check-ins; **no calorie target by default** |
| Sleep / 睡眠 | Keep a consistent schedule / 維持規律作息; Allow more sleep time / 增加睡眠時間; Improve wind-down routine / 建立睡前習慣; Monitor sleep / 追蹤睡眠 | nights/week within chosen schedule; bedtime/wake-time window; optional duration chosen by user; morning rested check-in |

### Defaults

- First screen asks “What would you like to improve?” and allows 1–3 intents or **Not sure yet / 還不確定**.
- Suggested targets are visually labeled **Optional starting point / 可選起點**.
- Users may select qualitative tracking only, skip a domain, or create no goal.
- No target is inferred from body weight, sex, HRV, sleep, meal photos, or other sensitive data.
- Under-18 users remain out of MVP scope.

## User flow

1. Open Goals.
2. Choose one or more domains, or choose “Not sure yet.”
3. Select an intent within a domain.
4. Choose **Track without a number** or customize an optional frequency/duration.
5. Preview what the app will track and which data source is used.
6. If HealthKit data is beneficial, request only the relevant read permission at this contextual step; offer manual tracking if denied.
7. Confirm. Goal appears in Active Goals with status, data sufficiency, and edit/pause menu.
8. Today summarizes progress conservatively; it never penalizes missing or stale data.

## Edit, pause, resume, and remove

- Edit changes intent, target, schedule, or data source and shows when the change takes effect.
- Pause asks for an optional resume date; paused goals do not generate reminders or negative progress language.
- Resume preserves earlier history but starts a new active period.
- Remove requires confirmation and clearly states that Apple Health data is unaffected. Local goal history follows the documented retention/deletion policy.
- A user can disable a HealthKit permission in Settings at any time; the goal changes to **Needs data / 需要資料** and offers manual tracking or pause.

## Edge and safety states

- No HealthKit data, permission denied/revoked, unsupported device, stale data, conflicting sources, partial week, timezone or daylight-saving change, travel, injury/illness self-report, shift work, pregnancy/postpartum, and accessibility text enlargement.
- Missing data is **Not enough data / 資料不足**, never failure.
- Avoid streak loss, shame, red failure states, or “you should” language.
- If the user reports pain, severe fatigue, disordered eating concerns, or persistent sleep difficulty, stop goal escalation and show a neutral suggestion to consult a qualified professional; do not diagnose.
- Calorie, weight-change, macro, or fasting goals are excluded until separate clinical-safety and eating-disorder reviews.

## Permissions, data, privacy, and retention

- Goal selection works before any permission request.
- Ask HealthKit permission only after the user chooses a goal whose progress can use a named data type.
- Explain purpose per type in plain language and allow manual tracking/skip.
- Raw HealthKit data remains on device unless a separately reviewed requirement authorizes minimized transmission.
- Goal preferences and derived summaries are sensitive; no raw values in analytics, logs, screenshots, or issue comments.
- Settings must provide goal-history deletion and explain that Apple Health deletion remains managed by Apple Health.
- Exact HealthKit types, retention periods, backup/sync behavior, and notification policy remain blocking decisions before Engineering.

## Scope

- Revised information architecture and Goals entry point.
- Goal discovery, selection, qualitative or optional numeric setup.
- Activity, Nutrition, and Sleep categories.
- Active-goal overview, edit, pause/resume, and remove states.
- Manual tracking fallback and contextual permission explanation.
- English and Traditional Chinese terminology.

## Explicit non-goals

- Medical diagnosis, treatment, risk prediction, or clinical sleep interpretation.
- Automated prescriptions based on HRV or a single metric.
- Calorie deficit, weight-loss rate, fasting, supplement, medication, or disease-specific targets.
- Social competition, leaderboards, punitive streaks, premium/paywall decisions, open-ended chat, watchOS implementation, notifications, or Production data integration.
- Final high-fidelity UI; that begins only after wireframe approval.

## Success and rollout considerations

- Prototype-test the five-tab IA and setup flow in both languages before visual design.
- Safety review nutrition and sleep copy before implementation.
- Release goal creation without automatic goal recommendations first; consider personalized suggestions only after data-quality and safety evaluation.
- Use an on-device feature flag/kill switch for generated guidance in a later increment.

## Risks and open questions

1. **Blocking Product Owner decision:** approve the recommended five-tab IA (Today, Activity, Nutrition, Sleep, Goals) and move Settings to a toolbar, or choose the fallback (Today, Health, Meals, Goals, Settings).
2. Should users be allowed one active goal per domain or multiple goals? Recommendation: one primary plus one supporting goal per domain for MVP.
3. Which goal progress types are manual-only in the first release? Recommendation: all are manual/synthetic in the design prototype; HealthKit scope is a later approved increment.
4. Should qualitative goals show completion percentages? Recommendation: no; show weekly check-ins and reflections.
5. Retention, iCloud backup/sync, notification timing, and exact HealthKit types need separate decisions.
