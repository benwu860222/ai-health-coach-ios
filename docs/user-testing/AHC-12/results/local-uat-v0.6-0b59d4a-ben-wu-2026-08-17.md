---
artifact_id: AHC-12-LOCAL-UAT-FEEDBACK-v0.6-0b59d4a
issue: AHC-12
artifact_type: human-local-uat-feedback
owner_role: product-owner
status: changes-requested
version: v0.6
created_at: 2026-08-17
updated_at: 2026-08-17
candidate_commit: 0b59d4a75c69fe02562678cadfcf6205dd83d07b
design_version: high-fidelity-v0.2
build_id: AHC-12-local-0b59d4a-debug-release
tester: Ben Wu
overall_result: changes-requested
data_classification: synthetic-only
contains_personal_data: false
---

# AHC-12 Local UAT Feedback — Changes Requested

## Exact candidate

- Branch: `codex/ahc-12-today-dashboard-v0.6`
- Candidate: `0b59d4a75c69fe02562678cadfcf6205dd83d07b`
- Approved design implemented by candidate: `high-fidelity-v0.2`
- Feedback source: Ben Wu in the Primary Software Delivery Orchestrator task on 2026-08-17.

## Ben Wu's exact feedback

> 1. quick check in 裡邊的應該要選單話，針對energy and soreness. 目前還是文字敘述一個接一個，不對。要是一個drop down 選單項目。
>
> 2. Todays one plan裡邊的 mark done, adjust, why this plan 應該要醫治對稱性的設計，目前看起來每個button style 不一致。adjust 裡邊的選單的item wording 也是要UI 給使用者看，不應該用today.xx.xx
>
> 3. 接著第二項的adjust, 是要給使用者做什麼的，我不理解
>
> 4. You Priorities, 應該是對應到Your Goals. 用字要一致

## Gate interpretation

- This is direct human Local UAT evidence that visible interaction, wording, and hierarchy changes are required.
- Candidate `0b59d4a` is **not UAT-approved** and is superseded for further UAT by a future repaired candidate.
- Because the requested changes alter approved user-visible controls, button hierarchy, labels, and explanatory behavior, prior `high-fidelity-v0.2` visual approval does not authorize implementation of the revisions.
- Product must define the purpose and user-facing language of the plan-adjustment flow. UI/UX must then produce a complete named visual revision for Ben Wu's explicit approval before Engineering resumes.
- GitHub push, QA, merge, Release, and deployment remain unauthorized.

## Required revision scope

1. Use compact native selection controls for Energy and Soreness in Quick check-in; do not display all choices as a sequential text/button list.
2. Give `Mark done`, the plan-adjustment action, and `Why this plan` a deliberate, consistent, visually balanced action hierarchy.
3. Replace any visible localization keys such as `today.*` with localized user-facing labels, and add automated coverage preventing key leakage.
4. Make the plan-adjustment action's purpose self-explanatory. Its current intended function is to let the user disclose today's context—such as travel, planned rest, feeling unwell, pain/injury, or unusual fatigue—so the app may keep or reduce, never increase, the plan intensity without collecting free text or diagnosing symptoms.
5. Rename `Your priorities` and related actions to `Your Goals` terminology consistently in English and Traditional Chinese.

