---
artifact_id: AHC-7-high-fidelity-v0.5
issue: AHC-7
artifact_type: high-fidelity-design-package
owner_role: ui-ux-designer
status: approved
version: v0.5
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: null
design_version: high-fidelity-v0.5
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: Ben Wu
approved_at: 2026-08-11
supersedes: docs/design/AHC-7/high-fidelity-v0.4/
related_artifacts:
  - docs/product/AHC-7/navigation-settings-delta-v0.2.md
  - docs/product/AHC-7/decisions/navigation-tab-order-decision-ben-wu-2026-08-11.md
  - docs/design/AHC-7/navigation-settings-wireframe-v0.3/README.md
  - docs/design/AHC-7/navigation-settings-wireframe-v0.3/approvals/navigation-settings-wireframe-v0.3-ben-wu-2026-08-11.md
  - docs/design/AHC-7/high-fidelity-v0.5/approvals/high-fidelity-v0.5-ben-wu-2026-08-11.md
---

# AHC-7 Navigation and Settings High-Fidelity v0.5

This is the complete named visual-review package for the approved navigation delta. It contains 80 separate 860×1864 PNG review renders and their deterministic Swift/AppKit construction source.

The exact tab order is **Today / Activity / Goals / Nutrition / Sleep**. Goals is the ordinary third destination. Every root has the same top-right `gearshape` Settings control. Settings is presented modally, records its originating root in the review render, and closes with **Done / 完成** to the unchanged originating tab and navigation state.

This package preserves the v0.4 content and safety baseline while changing only the revised shell, global Settings access, return behavior, and explicit coverage of required appearance/language/edge states. It adds no HealthKit type, permission, data flow, diagnosis, treatment, calorie prescription, account, cloud, analytics, notification, billing, image, or release behavior.

## Review set

- `renders/light-en/`: five roots plus five origin-specific Settings states.
- `renders/dark-en/`: five roots plus five origin-specific Settings states.
- `renders/light-zh-Hant/`: five roots plus five origin-specific Settings states.
- `renders/dark-zh-Hant/`: five roots plus five origin-specific Settings states.
- `renders/edge-states/`: empty, loading, error, offline, denied/unavailable, stale, and conflicting in all four appearance/language combinations.
- `renders/accessibility/`: all five roots plus Settings at AX5 in English and Traditional Chinese.

See `screen-inventory.md` for the exact 80-file review contract. `screen-checksums.sha256` is the canonical checksum list for all PNGs. `package-checksums.sha256` covers all durable package files except itself and Finder's volatile `.DS_Store` metadata.

## Authority boundary

Generated raster text and symbols are review references only. Production copy must come from approved localized resources, and Engineering must use native SwiftUI controls, semantic system colors/materials, and SF Symbols.

**Approved by Ben Wu on 2026-08-11.** The exact approval is archived under `approvals/`. Engineering handoff still requires the revised feature-specific UAT guide and readiness record.
