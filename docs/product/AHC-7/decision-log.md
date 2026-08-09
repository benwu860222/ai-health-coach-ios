---
artifact_id: AHC-7-decision-log-v1.0
issue: AHC-7
artifact_type: product-decision-log
owner_role: product-manager
status: approved
version: v1.0
created_at: 2026-08-09
updated_at: 2026-08-09
candidate_commit: null
design_version: v0.1
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: Product Manager
approved_at: 2026-08-09
supersedes: null
related_artifacts:
  - docs/design/AHC-7/design-v0.1.md
  - docs/design/AHC-7/approvals/design-v0.1-ben-wu-2026-08-09.md
  - docs/product/AHC-7/specification.md
---

# AHC-7 Product Decision Log

| ID | Date | Decision | Authority/source | Consequence |
|---|---|---|---|---|
| DEC-01 | 2026-08-09 | Use design v0.1 as the visual implementation baseline for the six-screen shell and Today Light/Dark direction. | Ben Wu; immutable design approval record | User-visible deviation requires a new design version and new explicit Product Owner approval. |
| DEC-02 | 2026-08-09 | Limit AHC-7 to synthetic-only scaffold and architecture work. | AHC-7 scope and global Product policy | No real data, permission, backend, AI, image, identity, analytics, billing, or release implementation. |
| DEC-03 | 2026-08-09 | Show deterministic synthetic fixtures only in an explicitly permitted non-Production configuration. | Product safety requirement | Fixtures must be visibly labeled; ambiguous configuration fails closed. |
| DEC-04 | 2026-08-09 | Production configuration shows neutral unavailable states rather than fixture health values. | Product safety requirement | AHC-7 cannot accidentally present fictional values as a user's health state. |
| DEC-05 | 2026-08-09 | English and Traditional Chinese are both required for the scaffold. | Approved MVP launch locales | Missing, mixed, placeholder, or fallback copy fails acceptance. |
| DEC-06 | 2026-08-09 | Accessibility is part of foundation scope rather than deferred polish. | Product delivery policy | VoiceOver, Dynamic Type, Reduce Motion, color independence, and Light/Dark appearance require QA/UAT coverage. |
| DEC-07 | 2026-08-09 | MVP monetization remains deferred and AHC-7 contains no paid-feature affordance. | Global PRD | No StoreKit, trial, subscription, premium, entitlement, purchase, restore, or paywall behavior. |
| DEC-08 | 2026-08-09 | Open-ended chat and detailed meal analysis remain future features. | Global PRD | Guidance and Meals are bounded scaffold destinations only. |
| DEC-09 | 2026-08-09 | Lock the feature-specific UAT guide at planning version v1.0 while leaving candidate build, commit, tester execution, and test date unresolved. | Delivery documentation policy | The guide supports Product/Development readiness but cannot pass `gate:ready-for-uat` or UAT. |
| DEC-10 | 2026-08-09 | Visual approval is not implementation, QA, UAT, merge, or release approval. | Design v0.1 approval scope | Each later gate requires independent exact-candidate evidence. |

## Open delivery evidence

The following are intentionally not Product decisions and remain unresolved until their stage occurs:

- exact candidate commit;
- green macOS/Xcode CI evidence;
- Agent QA result for that exact commit;
- human-testable build identifier;
- tester designation if Ben delegates testing;
- human execution record and attestation;
- merge or release authorization.

No open Product or Design decision blocks Engineering within the bounded AHC-7 scope.
