---
artifact_id: AHC-12-GITHUB-INTEGRATION-b4d1aee-v0.9
issue: AHC-12
artifact_type: github-integration-evidence
owner_role: primary-orchestrator
status: pushed-and-verified
version: v0.9
created_at: 2026-08-28
updated_at: 2026-08-28
candidate_commit: 2bca17fe8da77e1a20743d63bc66a0bdbb568ed9
integration_commit: b4d1aee21406320cd0c91dd150aed34bf5148e2b
branch: codex/ahc-12-today-dashboard-v0.6
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 GitHub Integration Evidence v0.9

## Publication

- Remote: `https://github.com/benwu860222/ai-health-coach-ios.git`
- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Initial advertised integration commit: `b4d1aee21406320cd0c91dd150aed34bf5148e2b`
- Exact UAT-approved executable candidate: `2bca17fe8da77e1a20743d63bc66a0bdbb568ed9`
- Ben Wu explicitly authorized the external export in the Primary Orchestrator approval context on 2026-08-28.
- Root-orchestrator push completed successfully; Git reported a new remote branch and configured its upstream.
- A subsequent `git ls-remote --heads origin refs/heads/codex/ahc-12-today-dashboard-v0.6` advertised exactly `b4d1aee21406320cd0c91dd150aed34bf5148e2b` before this additive evidence record.

## Identity and ancestry

- Candidate `2bca17f` is an ancestor of integration `b4d1aee`.
- App, test, Xcode project, configuration, and script content is identical between the UAT-approved candidate and integration commit.
- Integration descendants after `2bca17f` contain documentation only: complete AHC-12 Product/Design/Engineering/User-testing lineage and handoff status.
- Pre-existing AHC-7 manifest changes and `docs/qa` artifacts were excluded.

## Gates

- Local UAT: PASS / approved by Ben Wu for exact candidate `2bca17f`.
- GitHub publication: PASS / remote branch advertised and verified.
- Independent QA: required against the exact pushed integration commit and embedded executable candidate.
- Merge, Release, and deployment remain unauthorized.

This evidence file is an additive documentation-only descendant and does not change the verified executable candidate.
