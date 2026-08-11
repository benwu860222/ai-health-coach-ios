---
artifact_id: AHC-handoffs-readme-v1.0
artifact_type: handoff-index
owner_role: primary-orchestrator
status: draft
version: v1.0
created_at: 2026-08-10
updated_at: 2026-08-10
candidate_commit: null
design_version: null
build_id: null
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
supersedes: null
related_artifacts:
  - docs/handoffs/CURRENT.md
  - docs/workflow/LOCAL_FIRST_DELIVERY.md
---

# Delivery Handoffs

[`CURRENT.md`](CURRENT.md) is the single current-status entry point shared by the ChatGPT Project, Product Manager, UI/UX Designer, Coding Engineer, and QA Engineer for the AI Health Coach iOS repository.

The parent Desktop Codex Project task is the Primary Software Delivery Orchestrator. Role agents return their evidence to it; only the Orchestrator consolidates status, updates `CURRENT.md`, routes the next valid phase, and asks Ben Wu for a human decision.

Use it to answer these questions before starting or handing off work:

- What feature and exact candidate are active?
- Which Product, wireframe, and UI/UX versions are approved?
- Which build, Unit Test, UI Test, UAT, QA, GitHub, and Release gates have evidence?
- Who owns the next action?
- What is blocked or explicitly not authorized?

## Update contract

- Read `CURRENT.md` before acting on delivery work.
- Update it whenever the active phase, exact candidate, evidence, blocker, action owner, or next action changes.
- Record only locally or provider-verifiable evidence. A prior chat statement is not test, QA, UAT, or release evidence.
- Keep candidate commit, branch, working-tree state, commands, runtime, result, and linked versioned artifacts explicit.
- Treat Product specifications, approval records, Design packages, Engineering evidence, QA results, and UAT records as authoritative supporting artifacts. `CURRENT.md` indexes their current applicability; it does not replace or silently revise them.
- If `CURRENT.md` conflicts with exact-candidate evidence or an approval record, stop, preserve the stricter gate, and correct the handoff.
- Never mark Local UAT ready until code is complete, the full build passes, Unit Tests pass, UI Tests pass, the candidate is fixed, and the UAT guide exists and is locked to that candidate.
- Only Ben Wu, or a human tester explicitly designated by Ben, may execute and attest Local UAT. Agents must not infer approval.
- Without explicit UAT approval for the exact candidate, GitHub push, merge, QA promotion, and Production deployment remain unauthorized.

Historical handoffs and detailed evidence belong in their feature-specific versioned folders. Do not create competing "current status" files elsewhere.
