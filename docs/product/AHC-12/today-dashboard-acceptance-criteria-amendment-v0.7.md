---
artifact_id: AHC-12-TODAY-DASHBOARD-AC-AMENDMENT-v0.7
issue: AHC-12
artifact_type: acceptance-criteria-amendment
owner_role: product-manager
status: proposed-awaiting-wireframe-approval
version: v0.7
created_at: 2026-08-17
updated_at: 2026-08-17
approver: null
approved_at: null
---

# AHC-12 Acceptance Criteria Amendment v0.7

These criteria amend only the affected v0.6 requirements. Unchanged v0.6 criteria remain in force.

- **AC07-01:** Quick check-in displays exactly three native compact selection rows—Energy, Soreness, Stress—with localized label, current localized value, and menu disclosure; it does not display all values inline as sequential prose or a segmented sentence.
- **AC07-02:** Each row’s native menu contains `Not set` plus exactly its three approved localized choices, visibly identifies the current selection, supports dismissal without change, and returns focus to the source row.
- **AC07-03:** Stress uses the same menu-row pattern as Energy and Soreness. Low Energy, A lot of Soreness, and High Stress can only keep or reduce plan intensity.
- **AC07-04:** Save commits all three current selections atomically; Skip and sheet dismissal commit nothing; Edit restores the committed values.
- **AC07-05:** Each menu row and menu item is operable with VoiceOver, Voice Control, Switch Control, Full Keyboard Access, Button Shapes, and targets ≥44×44 pt; AX5 reflows without truncation or horizontal scrolling.
- **AC07-06:** Today’s plan shows three full-width actions with identical geometry and spacing in this order: prominent `Mark done`, bordered `Update today’s context`, bordered `Why this plan`.
- **AC07-07:** Completion changes only the primary label/state to `Undo completion`; it does not create a harder plan. Secondary action geometry remains stable.
- **AC07-08:** `Update today’s context` / `更新今日情境` is the sole plan-context label; `Adjust` does not remain visible or accessibility-facing.
- **AC07-09:** The context sheet displays the approved purpose and optional/no-free-text disclosure before the fixed choices.
- **AC07-10:** Context offers exactly Travel, Planned rest, Feeling unwell, Pain or injury, Unusual fatigue, and No additional context in both launch locales, with no free-text or `Other` entry.
- **AC07-11:** Applying any context may keep or reduce but never increase duration, intensity, load, urgency, or confidence. Cancel/dismiss changes nothing; No additional context clears a prior selection.
- **AC07-12:** Feeling unwell, Pain or injury, and Unusual fatigue suppress escalatory guidance without symptom collection, diagnosis, severity/urgency assessment, or treatment advice.
- **AC07-13:** Every visible/accessibility Today string resolves to approved user-facing copy. No dotted localization key or internal identifier—including `today.*`, `nav.*`, `fixture.*`, and context keys—appears in any locale, fixture, menu, alert, screenshot, or fail-closed state.
- **AC07-14:** A missing/malformed localization suppresses the affected optional action and applies no context change; it never renders the raw key.
- **AC07-15:** Later automated coverage enumerates every Today fixture/action/menu item in English and Traditional Chinese and fails on unresolved-key patterns or locale parity differences.
- **AC07-16:** Today uses `Your Goals` / `你的目標`, `Review Goals` / `查看目標`, `Choose a Goal` / `選擇目標`, and the approved empty/overflow Goals terms consistently.
- **AC07-17:** Your Goals shows at most three Goals in user order, never health-ranks them, and `Review Goals` preserves navigation to the existing Goals tab.
- **AC07-18:** All amended interactions retain synthetic labeling in permitted fixtures and Production/ambiguous fail-closed behavior with no real HealthKit, AI/provider, network, persistence, analytics, or personal-looking values.
- **AC07-19:** Ben Wu explicitly approves complete named `today-dashboard-wireframe-v0.7`; partial feedback, v0.6 approval, or agent review is not approval.
- **AC07-20:** Visible changes require a complete new high-fidelity version and Ben’s separate explicit approval before Engineering; candidate `0b59d4a` remains changes-requested and cannot be promoted.

