---
artifact_id: AHC-7-engineering-implementation-plan-v5.0
issue: AHC-7
artifact_type: engineering-implementation-plan
owner_role: coding-engineer
status: implemented-pre-candidate
version: v5.0
created_at: 2026-08-11
updated_at: 2026-08-11
candidate_commit: null
design_version: high-fidelity-v0.5
build_id: AHC-7-v0.5-pre-candidate-Xcode26.3-iPhone17Pro-iOS26.3.1-20260811-160428-PDT
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-7 Navigation and Settings — Engineering Plan v5.0

## Approved inputs

- Product delta v0.2 and Ben Wu's exact `Today / Activity / Goals / Nutrition / Sleep` decision.
- Approved navigation/settings wireframe v0.3.
- Approved high-fidelity v0.5 package, interaction handoff, accessibility/localization contract, and edge-state matrix.
- Product-complete Local Xcode UAT guide v2.1, pending Engineering candidate lock.

## Implementation scope

1. Make the five approved destinations explicit and preserve one `NavigationPath` per root.
2. Keep Goals as an ordinary centered third tab.
3. Present one native Settings sheet from an identical top-right gear button on all five roots.
4. Preserve selected origin and root/navigation/scroll view identity through Done and system sheet dismissal.
5. Preserve the approved Settings hierarchy and add the approved Done, VoiceOver hint, and system language/appearance footer copy. Do not add an in-app language/appearance selector or an unapproved Settings row.
6. Replace historical fixture selectors with deterministic `empty`, `loading`, `error`, `offline`, `denied`, `stale`, and `conflicting` selectors and conservative localized copy.
7. Add unit/UI coverage for order, symbols, all Settings origins and return, Traditional Chinese, Dark Mode, and all seven edge selectors.

## Verification plan

- Validate both `.strings` files and exact locale-key parity.
- Verify all 80 approved render checksums and the complete design-package checksum manifest.
- Run scope, secret-pattern, and `git diff --check` checks.
- Run the complete repository command on iPhone 17 Pro / iOS 26.3.1:

```sh
AHC_SIMULATOR_DESTINATION='platform=iOS Simulator,name=iPhone 17 Pro,OS=26.3.1' bash scripts/check.sh
```

## Candidate boundary

This task explicitly prohibited creating a candidate commit. The validated working tree is therefore pre-candidate evidence only. After an authorized immutable commit exists, Engineering must rerun the complete command and lock UAT guide v2.1 to that exact SHA/build before announcing Local UAT readiness.
