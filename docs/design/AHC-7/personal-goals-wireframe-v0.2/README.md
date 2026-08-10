---
artifact_id: AHC-7-PERSONAL-GOALS-WIREFRAME-v0.2
issue: AHC-7
artifact_type: annotated-low-fidelity-wireframe-package
owner_role: product-manager
status: approved
version: v0.2
created_at: 2026-08-09
updated_at: 2026-08-09
approver: Ben Wu
approved_at: 2026-08-09
based_on: docs/product/AHC-7/personal-goals-proposal-v0.1.md
---

# Personal Goals Low-Fidelity Wireframe v0.2

> **APPROVED LOW-FIDELITY WIREFRAME.** Ben Wu approved this complete v0.2 package on 2026-08-09 for handoff to UI/UX Designer. High-fidelity UI and Engineering remain unapproved.

## Approved product foundation

The Product Proposal v0.1 is approved. This wireframe applies its recommended information architecture:

`Today / Activity / Nutrition / Sleep / Goals`

Guidance is part of Today. Settings is opened from the Today toolbar and is not a sixth bottom tab.

## Boards

1. `01-primary-navigation-v0.2.svg`
   - Revised Today with Goals summary, daily Guidance, and Settings toolbar entry
   - Activity home
   - Nutrition home
   - Sleep monitoring home
   - Goals home
   - Settings route
   - Rendered review artifact: `01-primary-navigation-v0.2.png`
2. `02-goal-setup-flow-v0.2.svg`
   - Choose domains
   - Choose intent
   - Qualitative versus optional numeric tracking
   - Contextual HealthKit explanation and manual fallback
   - Review and save
   - Rendered review artifact: `02-goal-setup-flow-v0.2.png`
3. `03-goal-management-flow-v0.2.svg`
   - Active-goal detail
   - Edit
   - Pause with optional resume date
   - Paused/resume state
   - Remove confirmation and Apple Health boundary
   - Rendered review artifact: `03-goal-management-flow-v0.2.png`

## Screen-to-screen flow

```text
Today ── Settings toolbar ──> Settings
  │
  └── Goal summary ─────────> Active Goal Detail

Activity / Nutrition / Sleep ── Add goal ──> Choose Intent

Goals Home ── Add goal
  └──> Choose Domains ──> Choose Intent
       ──> Tracking Mode ──> Data Source
       ──> Review & Save ──> Active Goal Detail

Active Goal Detail ──> Edit
                   ├──> Pause ──> Paused ──> Resume
                   └──> Remove confirmation
```

## Product annotations

- The tab bar contains five navigation destinations only; it never performs an action.
- Each domain is useful without a goal and without HealthKit permission.
- Goal setup begins with user intent, not a numeric target or system permission.
- “Track without a number” is a first-class choice.
- HealthKit is explained only when the chosen goal can use a named data source; manual tracking and skip remain available.
- Missing/stale/denied data uses neutral language and never counts as failure.
- Pause suppresses reminders and negative progress language.
- Removing a local goal never claims to remove Apple Health data.

## Approval and next review

Ben Wu approved this complete package as the structural baseline for UI/UX Designer high-fidelity work on 2026-08-09. See `approvals/personal-goals-wireframe-v0.2-ben-wu-2026-08-09.md`.

The next blocking review is Ben Wu's explicit approval of a complete, separately versioned high-fidelity design package. This wireframe approval does not grant visual-design or Engineering approval.
