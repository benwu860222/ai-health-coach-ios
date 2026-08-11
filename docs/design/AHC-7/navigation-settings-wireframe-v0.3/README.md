---
artifact_id: AHC-7-navigation-settings-wireframe-v0.3
issue: AHC-7
artifact_type: annotated-low-fidelity-wireframe-package
owner_role: product-manager
status: approved
version: v0.3
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: null
design_version: null
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: Ben Wu
approved_at: 2026-08-11
supersedes: docs/design/AHC-7/personal-goals-wireframe-v0.2/README.md
related_artifacts:
  - docs/product/AHC-7/navigation-settings-delta-v0.2.md
  - docs/product/AHC-7/decisions/navigation-tab-order-decision-ben-wu-2026-08-11.md
  - docs/design/AHC-7/navigation-settings-wireframe-v0.3/approvals/navigation-settings-wireframe-v0.3-ben-wu-2026-08-11.md
---

# AHC-7 Navigation and Settings Low-Fidelity Wireframe v0.3

> **APPROVED BY BEN WU ON 2026-08-11.** This approval authorizes UI/UX Design to create the next complete high-fidelity package. It does not authorize Engineering.

## Package contents

- `01-global-settings-navigation-v0.3.svg` — deterministic annotated source.
- `01-global-settings-navigation-v0.3.png` — rendered review artifact.

## Bottom navigation

```text
┌─────────┬──────────┬─────────┬───────────┬─────────┐
│  Today  │ Activity │  Goals  │ Nutrition │  Sleep  │
│position 1│position 2│position 3│position 4│position 5│
└─────────┴──────────┴─────────┴───────────┴─────────┘
```

## Every primary tab root

```text
┌────────────────────────────────────────┐
│ Root title                  [⚙ Settings]│
│                                        │
│ Existing approved root content         │
│                                        │
├────────────────────────────────────────┤
│ Today | Activity | Goals | Nutrition | Sleep
└────────────────────────────────────────┘
```

## Annotations

- Nutrition, Today, Goals, Activity, and Sleep roots use one consistent native top-right Settings toolbar item.
- The visible icon has localized accessibility label `Settings / 設定`, a minimum platform-appropriate target, and does not rely on icon recognition alone.
- Opening and closing Settings preserves the originating tab and root/navigation state.
- Settings never appears as a bottom destination.
- Goals remains an ordinary selected tab; it does not behave as an add/create control.
- Native selected state, label, and accessibility traits communicate the current tab without color alone.
- Language follows the user's iOS App Language and appearance follows iOS system Light/Dark unless a later separately approved Product delta adds in-app selectors.

## Review status

Approved by Ben Wu on 2026-08-11. The exact approval is archived in [`approvals/navigation-settings-wireframe-v0.3-ben-wu-2026-08-11.md`](approvals/navigation-settings-wireframe-v0.3-ben-wu-2026-08-11.md). UI/UX Design is authorized to begin; Engineering remains blocked until a complete named high-fidelity version receives separate explicit Ben approval.
