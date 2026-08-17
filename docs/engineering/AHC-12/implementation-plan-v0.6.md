---
artifact_id: AHC-12-ENGINEERING-PLAN-v0.6
issue: AHC-12
artifact_type: engineering-implementation-plan
owner_role: coding-engineer
status: implemented-awaiting-exact-candidate-lock
version: v0.6
created_at: 2026-08-16
updated_at: 2026-08-16
design_version: high-fidelity-v0.2
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Today Dashboard — Engineering plan v0.6

## Approved boundary

Implement only the Ben Wu-approved `high-fidelity-v0.2` Direction C Today surface. Preserve the five-tab shell, Settings-origin behavior, and every non-Today root. Use deterministic synthetic fixtures in Debug and a neutral, conservative fail-closed state in Production/ambiguous configuration. Do not add HealthKit, provider/AI, networking, permissions, analytics, persistence, or clinical claims.

## Implementation

1. Replace the score-forward Today hierarchy with daypart/freshness, qualitative status, optional check-in, exactly one plan, observations, priorities, optional nutrition, and the fitness/lifestyle boundary.
2. Provide all 32 approved deterministic fixture selectors with conservative limited-state behavior and dedicated explanation, check-in, adjustment, override, access-review, and nutrition surfaces.
3. Expose sufficiency, freshness, confidence, contributors, availability, and baseline direction visibly and through explicit VoiceOver labels. Keep state meaning text/icon/shape based.
4. Add complete English and Traditional Chinese copy and adaptive native layouts for Light/Dark, increased contrast, and accessibility Dynamic Type.
5. Add unit and UI automation for fixture completeness, fail-closed classification, check-in choices, hierarchy, explanation, completion, conservative states, locale, dark mode, and AX5 reachability.

## Migration and rollback

No persistence schema, HealthKit authorization, entitlement, permission, account, network, or migration change exists. Check-in/context/nutrition state is intentionally session-only. Rollback is a scoped revert of the AHC-12 candidate commit; the prior AHC-7 five-tab implementation remains the base and no user data transformation is required.

## Known limitations

- All health-like content is deterministic synthetic preview data; Production and ambiguous builds intentionally show no personal-looking values.
- AHC-11 numeric recovery computation is not implemented or simulated.
- Session-only interaction state resets at relaunch because retention/deletion/export policy is not yet approved.
- Human accessibility, localization, visual-comparison, and privacy UAT remains required; automated checks do not constitute human UAT.
