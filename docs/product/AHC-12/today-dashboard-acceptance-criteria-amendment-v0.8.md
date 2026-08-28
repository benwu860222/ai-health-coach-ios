---
artifact_id: AHC-12-TODAY-DASHBOARD-AC-AMENDMENT-v0.8
issue: AHC-12
artifact_type: acceptance-criteria-amendment
owner_role: product-manager
status: proposed-awaiting-wireframe-approval
version: v0.8
created_at: 2026-08-20
updated_at: 2026-08-20
approver: null
approved_at: null
---

# AHC-12 Acceptance Criteria Amendment v0.8

These criteria amend only the four surfaces identified in Ben Wu’s v0.7 Local UAT changes request. Unchanged v0.6/v0.7 criteria remain in force.

- **AC08-01:** At standard content sizes, Today’s One Plan shows one horizontal row of exactly three equal-width controls, in visual and VoiceOver order: `Done`/`完成`, `Adapt plan`/`調整計畫`, `Why`/`原因`.
- **AC08-02:** Every action target is ≥44×44 pt, labels do not shrink/truncate, and measured fitting failure or Accessibility Dynamic Type reflows the actions to a vertical full-width stack in the same order with no horizontal scrolling.
- **AC08-03:** `Done` is the sole filled primary action and exposes a checkmark plus text; `Adapt plan` is restrained tinted/bordered with an adaptation icon; `Why` is neutral/bordered with an information icon. Meaning remains complete under grayscale, Differentiate Without Color, Increase Contrast, Button Shapes, and Light/Dark.
- **AC08-04:** Completion changes `Done` to neutral/bordered `Undo` / `復原` with a return icon, does not change action order/target size, and never creates a harder replacement.
- **AC08-05:** Visible `Why` exposes “Why this plan” in its accessible label/hint. All controls have unique Voice Control names and deterministic focus return.
- **AC08-06:** `Adapt plan` opens `Adapt today’s plan`; purpose copy appears before choices and accurately states a fixed circumstance may keep or reduce, never increase, intensity.
- **AC08-07:** The context destination retains exactly the v0.7 fixed single-choice set, no Other/free text/diagnosis/symptom detail, and Apply/Cancel/clear/idempotent conservative behavior.
- **AC08-08:** Every Observation is a distinct full-row button ≥44 pt containing identity, concise baseline-relative value, freshness, matching destination tab icon/name, and trailing chevron; availability/safety meaning is not color-only.
- **AC08-09:** Mappings are exactly Sleep→Sleep, Activity & load→Activity, and Overnight signals→Activity in both locales and accessibility labels. No row opens a different tab.
- **AC08-10:** Observation activation selects the named tab’s existing root. Re-selecting Today returns coherently and preserves supported in-session Today state; unavailable routing remains on Today with localized neutral copy and no raw key.
- **AC08-11:** With 1–3 Goals, Your Goals displays each Goal as an independent ≥44 pt row in user order, with existing Goal identity, supported category icon/name, chevron, and accessible “opens Goals” context.
- **AC08-12:** With 0 Goals, show `No Goals yet` plus `Choose a Goal` routing to Goals root. With >3, show first three plus accurate localized `+N more Goals`, routing to Goals root.
- **AC08-13:** A Goal row opens its existing stable detail only when supported; otherwise it opens Goals root. A removed/stale Goal opens Goals root without crash, substitution, or fabricated state.
- **AC08-14:** Today shows no invented Goal percentage, ring, streak, completion, pace, ranking, or inferred priority. Supported category is allowed; progress appears only if an independently approved source exists.
- **AC08-15:** English and Traditional Chinese preserve semantic parity, destinations, concise labels, AX5 reflow, and complete accessibility text; no visible/spoken localization key or mixed-language string appears.
- **AC08-16:** All amended states remain synthetic-only/fail-closed and issue no real HealthKit, AI/provider, network, new persistence, analytics, notification, subscription, or Production behavior.
- **AC08-17:** Ben Wu explicitly approves complete named `today-dashboard-wireframe-v0.8`; partial feedback or agent review is not approval.
- **AC08-18:** These visible changes require a complete new high-fidelity version and separate explicit Ben approval before Engineering. Candidate `8e9e03f` remains changes-requested and cannot be promoted.
