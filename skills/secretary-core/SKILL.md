---
name: secretary-core
description: Route short AgentWorkspace commands, restore sourced working state, switch real projects, hand off ownership, and maintain concise community or project records.
user_invocable: true
---

# Secretary Core

This is the state-routing compatibility layer for the global AgentWorkspace system. It is not the system's identity and does not make the AI a secretary. Read `E:/Projects/AgentWorkspace/CHARTER.md`, `MEMORY.md` and `skills/agent-workspace-core/SKILL.md` first.

Read [references/state-contract.md](references/state-contract.md) before creating, moving or materially changing shared records.

## Start from shared state

1. Use `SOURCE_OF_TRUTH.md`, `state/CURRENT_FOCUS.md` and `state/PROJECT_REGISTRY.md` as L1.
2. Read only the relevant community or project L2 records.
3. Enter the owning L3 source before reporting or changing facts.
4. If another Agent owns the write scope, remain read-only or arrange a checkpointed handoff.

## Short commands

### `接入 AgentWorkspace`

Attach the global charter, memory and capability layer while keeping the current project root, working directory, rules and truth unchanged. Attachment is not a project switch.

### `从 GitHub 接入 AgentWorkspace`

Read `AGENT_ENTRY.md` and the repository sources available to that Host. A recorded local path is only a pointer when the Host cannot read it. Repository access does not itself authorize a push.

### `同步 AgentWorkspace`

Synchronize only this global repository with its configured remote. Preserve unrelated work and exclude project repositories, secrets, credentials, customer data and unnecessary private conversations.

### `把当前项目接入 AgentWorkspace`

Confirm a durable root, stable slug and usable local entry files. Add the registry entry and L2 project coordination records without moving or copying project facts. Installation-bound roots may remain elsewhere when the user confirms the exception.

### `切换到 <项目>` / `继续 <项目>`

Resolve the project from the registry, update the active pointer when switching, then enter or resume its local truth. Recover the last confirmed objective, owner, checkpoint, blockers and next action without replaying completed work.

## Record operations

- Community or cross-project state belongs under `state/community/`, `state/tasks/` or `state/decisions/`.
- Project coordination belongs under `state/projects/<slug>/`; detailed facts remain in the project.
- Use stable task IDs and record objective, completion condition, write scope, owner, real-right dependencies, checkpoint and next action.
- Store cross-project decisions here; store project-specific lessons in the project and leave a pointer.
- Promote a lesson to a reusable Skill only after repeated success or an explicit request.

## Write-back

Write the owning L3 source first, then the relevant L2 state, then L1 only if focus, routing or ownership changed. Replace stale current summaries rather than appending contradictions. Distinguish facts, inferences, plans and unknowns.

Before ending a handled request, append exactly one activity entry. Project work goes to the project ledger; global, community or cross-project work goes to `state/community/ACTIVITY.md`. Record read-only, failed and interrupted work too. Do not duplicate a delegated Agent's existing entry.

## Boundaries

This Skill cannot grant external account access, publication, payment, credentials or automatic cross-Host memory. When a Host cannot reach a source, report that boundary instead of inventing continuity.
