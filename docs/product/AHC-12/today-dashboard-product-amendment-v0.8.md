---
artifact_id: AHC-12-TODAY-DASHBOARD-PRODUCT-AMENDMENT-v0.8
issue: AHC-12
artifact_type: product-amendment
owner_role: product-manager
status: complete-awaiting-wireframe-approval
version: v0.8
created_at: 2026-08-20
updated_at: 2026-08-20
candidate_commit: null
design_version: today-dashboard-wireframe-v0.8
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.7.md
  - docs/user-testing/AHC-12/results/local-uat-v0.7-8e9e03f-ben-wu-2026-08-20.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.8.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.8.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.8/README.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.8.md
---

# AHC-12 Today Dashboard — Product Amendment v0.8

> **PRODUCT AMENDMENT COMPLETE / COMPLETE WIREFRAME APPROVAL REQUIRED / NOT READY FOR UI/UX OR ENGINEERING.** This narrow amendment responds only to Ben Wu's direct Local UAT feedback against local candidate `8e9e03f`. Unchanged v0.6 and v0.7 requirements remain authoritative. The new visible behavior is not covered by prior high-fidelity approval.

## Problem and outcome

The current plan actions consume too much vertical space, their roles are not differentiated clearly, and “Update today's context” sounds like a data-editing task. Observation cards conceal their destination, while Goals are presented as sentence fragments instead of individually actionable objects. The v0.8 outcome is faster scanning and navigation without changing any plan logic, safety boundary, data source, or underlying feature scope.

Target users remain adults using a synthetic fitness/lifestyle Today preview, including people using large text, VoiceOver, increased contrast, dark appearance, and Traditional Chinese. Success in moderated UAT means: all three plan actions are identified without coaching; the tester predicts the conservative effect of `Adapt plan`; every Observation destination and Goal target is understood before tapping; and the tasks complete without truncation, wrong-tab routing, color-only meaning, or invented progress.

## Scope

### 1. One compact plan-action row

At standard content sizes, Today’s One Plan shows three equal-width controls in one horizontal row, in visual and accessibility order:

| Role | English | Traditional Chinese | Non-color cue |
|---|---|---|---|
| Primary completion | `Done` (`Undo` after completion) | `完成` (`復原`) | checkmark-circle (return-arrow after completion), filled shape |
| Secondary context | `Adapt plan` | `調整計畫` | adaptation arrows, bordered/tinted shape |
| Secondary explanation | `Why` | `原因` | information-circle, bordered neutral shape |

Each target is at least 44×44 pt; recommended row height is 48 pt with at least 8 pt spacing. Labels do not shrink or truncate. When the localized content cannot fit—required at Accessibility Dynamic Type sizes—the group reflows vertically to three full-width controls in the same order. It does not horizontally scroll. VoiceOver traverses `Done/Undo`, `Adapt plan`, then `Why`; the concise visible `Why` exposes the accessibility label “Why this plan.”

Completion is the sole primary action before completion: adaptive app-accent fill plus icon and text. `Adapt plan` uses a restrained adaptive secondary tint; `Why` is neutral. Both secondary actions use borders. After completion, `Undo` becomes neutral/bordered rather than suggesting another achievement. Color never communicates status, safety, readiness, or destination alone; icon, label, fill/border shape, selected state, and accessibility text duplicate every distinction. Increased Contrast, Differentiate Without Color, Button Shapes, and dark appearance preserve hierarchy.

This follows Apple guidance to use short verb labels, consistent sizing for related buttons, sparing semantic/adaptive color, and redundant non-color cues ([Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons), [Color](https://developer.apple.com/design/human-interface-guidelines/color), [Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)).

### 2. `Adapt plan` purpose and boundary

`Adapt plan` / `調整計畫` replaces the compact launcher wording only. Its destination title is `Adapt today's plan` / `調整今日計畫` and continues to offer the v0.7 fixed, single-choice circumstances with no Other, free text, diagnosis, or symptom detail.

Purpose copy before the choices:

- English: **“Choose a circumstance affecting today's activity. It may keep or reduce today's plan intensity; it can never increase it.”**
- Traditional Chinese: **「選擇一項會影響今日活動的情境。它只可能維持或降低今日計畫強度，絕不會提高強度。」**
- Supporting line: **“Optional. One fixed choice; no symptom details or free text.”** / **「選填。僅可選擇一項固定情境；不會蒐集症狀細節或自由輸入文字。」**

Apply, Cancel, clearing, idempotence, conservative suppression, and focus restoration remain as specified in v0.7. No choice may raise duration, intensity, load, urgency, or confidence.

### 3. Observations are destination-explicit rows

Each Observation is a separate full-row button with a minimum 44 pt target. It contains: observation identity; one concise baseline-relative value; freshness; the matching destination tab icon and localized tab name; and a trailing chevron. The whole row is tappable. Destination labels use the same visible icon/name as the tab bar, not an invented category.

| Observation | Value/freshness example (synthetic) | Destination |
|---|---|---|
| Sleep | `Near usual · 7:10 AM` | moon/bed icon + `Sleep` / `睡眠` |
| Activity & load | `Usual · Yesterday` | activity icon + `Activity` / `活動` |
| Overnight signals | `Mixed · 6:55 AM` | activity icon + `Activity` / `活動` |

The Overnight mapping intentionally preserves the existing AHC-12 domain route to Activity; v0.8 clarifies it rather than creating a new Health/Recovery destination. Availability, contributor, and conservative status remain in the explanation/fail-closed content and must not be implied solely by tint.

Tapping selects the named tab and its existing root; v0.8 does not invent unsupported deep links. Returning by selecting Today preserves Today’s in-session action state and scroll position where the shell supports it. Repeated taps are idempotent. If a destination is unavailable, remain on Today and show localized neutral failure copy; never route to the wrong tab or expose a key. Disclosure-indicator use follows Apple list/navigation convention ([Lists and tables](https://developer.apple.com/design/human-interface-guidelines/lists-and-tables)).

### 4. Goals are individual objects

`Your Goals` remains the section title. Each displayed Goal is its own full-row button (minimum 44 pt) with the Goal name, its already-supported category icon/name, and a chevron. The accessible label includes Goal name, category, and “opens Goals.” Today must not fabricate percentages, rings, streaks, completion, pace, health ranking, or inferred priority.

- **0 Goals:** one empty-state card, `No Goals yet`, plus `Choose a Goal`, opening the Goals root.
- **1–3 Goals:** one independently tappable row per Goal, preserving user order.
- **>3 Goals:** first three rows in user order plus `+N more Goals` / `另有 N 個目標`, which opens the Goals root.

When an existing stable Goal-detail route is available, a Goal row opens that Goal; otherwise it opens the Goals root without pretending a detail route exists. If a Goal disappears before activation, open Goals root with neutral current state; do not crash or substitute a different Goal. Returning by selecting Today preserves in-session state where supported.

## Information architecture and flows

```text
Today
├── Today's One Plan
│   └── compact row: Done/Undo → Adapt plan → Why
│       ├── Adapt today's plan → fixed circumstance → Apply/Cancel
│       └── Why → existing explanation
├── Observations
│   ├── Sleep → Sleep tab root
│   ├── Activity & load → Activity tab root
│   └── Overnight signals → Activity tab root
└── Your Goals
    ├── 0 → Choose a Goal → Goals root
    ├── 1–3 → individual Goal → supported detail or Goals root
    └── >3 → first three + N more → Goals root
```

## Metrics and validation

- Moderated UAT: 100% of required scenarios pass before promotion; zero wrong-destination taps after the visible destination is read.
- Accessibility: zero target below 44×44 pt; zero truncation/overlap at AX5; VoiceOver order matches visual order; no color-only finding.
- Localization: zero raw/internal keys, mixed-language labels, or missing semantic equivalents in English/Traditional Chinese.
- Safety/privacy: zero increase from context disclosure; zero free text, real HealthKit/AI/provider/network activity, personal data in evidence, or fabricated Goal progress.

No Production analytics are authorized. Future effectiveness instrumentation requires separate privacy review and must avoid raw health, check-in, context, Goal, or recommendation data.

## Risks, assumptions, dependencies, and rollout

- Compact actions can crowd at large text or longer translations; measured-fit vertical reflow is mandatory.
- Color can be read as health status; colors are interaction-role-only and redundant.
- Overnight→Activity may surprise users; explicit destination makes the existing model testable. A new destination is out of scope.
- Per-Goal detail routing may not be supported; Goals-root fallback is truthful and safe.
- AHC-11 still owns recovery calculation/explainability. AHC-12 presents no prominent opaque score and defines no algorithm.
- Current synthetic/fail-closed AHC-7 boundary remains. No real HealthKit, AI, persistence, analytics, notification, subscription, or Production rollout is authorized.
- Candidate `8e9e03f` remains local changes-requested evidence and is not UAT-approved.
- Ben Wu must explicitly approve complete `today-dashboard-wireframe-v0.8`; UI/UX then requires a complete new high-fidelity package and separate approval. Engineering remains blocked until those sequential gates pass.

## Non-goals and open decisions

Non-goals: app code/tests; final colors/tokens; new tab or navigation architecture; real data; computed score; new Goal progress model; Goal editing from Today; free-text context; medical interpretation; analytics; push/merge/release.

Open for Ben review: approve or revise the compact labels, restrained role hierarchy, existing Overnight→Activity mapping, Goal-root fallback, and the complete named wireframe. Product does not self-approve these decisions.
