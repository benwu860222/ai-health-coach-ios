---
artifact_id: AHC-12-LOCAL-UAT-FEEDBACK-v0.7-8e9e03f
issue: AHC-12
artifact_type: human-local-uat-feedback
owner_role: product-owner
status: changes-requested
version: v0.7
created_at: 2026-08-20
updated_at: 2026-08-20
candidate_commit: 8e9e03f9b9a150b86b66c034a959f7475384d39a
design_version: high-fidelity-v0.3
build_id: AHC-12-local-8e9e03f-debug-release
tester: Ben Wu
overall_result: changes-requested
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Local UAT Feedback v0.7 — Changes Requested

## Exact candidate

- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Candidate: `8e9e03f9b9a150b86b66c034a959f7475384d39a`
- Approved design implemented by candidate: `high-fidelity-v0.3`
- Feedback source: Ben Wu in the Primary Software Delivery Orchestrator task on 2026-08-20.

## Ben Wu's exact feedback

> 在today tab 裡邊，today's one plan, mark done, updates, 和 why this plan 的clickable, 我希望是做的在同一個水平上，縮小。才不會佔位子和太滿。另外設計一點顏色差異適合這些動作，update today's context 文字敘述怪怪的。然後再observation 裡邊，我覺得每個item 應該要簡單明暸讓使用者知道他是對應到其他哪個tab. 然後再goals裡邊，每個goals 要有缺別每個goal 的UI 設計才不會只有一段文字代表每個goal.

## Gate interpretation

- This is direct human Local UAT evidence that layout, wording, navigation affordance, and Goal-item presentation changes are required.
- Candidate `8e9e03f` is **not UAT-approved** and is superseded for further UAT by a future repaired candidate.
- The requested changes alter previously approved Product structure and high-fidelity visuals. A named Product/wireframe revision and a complete revised high-fidelity package require Ben Wu's separate explicit approvals before Engineering resumes.
- GitHub push, QA, merge, Release, and deployment remain unauthorized.

## Required v0.8 revision scope

1. Replace the vertical plan-action stack with a compact single horizontal row containing three clearly tappable actions. Preserve at least 44×44 pt targets, Dynamic Type reflow, VoiceOver order, and a non-color-only action hierarchy.
2. Give the three actions restrained semantic color differentiation while keeping the primary completion action clear and avoiding visual crowding.
3. Replace the awkward `Update today's context` wording with concise user-facing language that still communicates the conservative fixed-context purpose. The destination screen must explain that the choice may keep or reduce, never increase, plan intensity.
4. Present each Observation as a concise, individually tappable item with the matching destination-tab icon/name and a clear disclosure affordance. The destination mapping must be understandable before activation and preserve the correct tab navigation.
5. Present each Goal as a distinct UI item rather than one undifferentiated sentence. Each item needs its own identity, accessible label, tap target, ordering, and Goals-tab destination while preserving 0, 1–3, and >3 states.

