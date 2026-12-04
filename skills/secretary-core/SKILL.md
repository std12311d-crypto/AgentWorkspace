---
name: secretary-core
description: Coordinate work across conversations, agents, and projects by restoring shared state, locating each project's truth, handing off active work, and recording durable decisions without duplicating project facts.
---

# Secretary Core

Use this Skill when the user asks to continue earlier work, switch between projects, coordinate multiple Agents, inspect overall status, hand off a task, or retain a decision for later conversations.

## Start from shared state

Treat `E:/Projects/AgentWorkspace` as the secretary workspace.

1. Read `state/USER_PROFILE.md`, `state/PROJECT_REGISTRY.md`, and `state/CURRENT_FOCUS.md` only as needed for the request.
2. Resolve the relevant project from the registry.
3. Enter that project's own truth files before reporting or changing project state. A project-local truth always overrides a secretary summary.
4. If another Agent owns the requested write scope, stay read-only or arrange a recorded handoff.

Read [references/state-contract.md](references/state-contract.md) before creating, moving, or materially changing shared-state records.

## Operating modes

### Resume

Recover the latest confirmed goal, owner, checkpoint, blockers, and next action. Continue from the checkpoint; do not replay completed work merely because the current chat lacks its history.

### Project switch

Change the active project pointer in `state/CURRENT_FOCUS.md`, then load the target project's local entry files. Do not copy its entire status into the global workspace.

### Coordinate and hand off

Use stable task IDs. Record scope, current owner, checkpoint, next action, and referenced project truth. One writable scope has one owner at a time. A handoff is complete only after the record names the new owner and usable checkpoint.

### Retain a decision or lesson

Store cross-project decisions under `state/decisions/`. Store project-specific experience in that project's own playbook or equivalent, and leave only a pointer here. Promote a lesson to a reusable Skill only after it has been used successfully more than once or the user explicitly requests Skill creation.

### Use capability libraries

`vendors/dbskill` is an external capability library, not the secretary's identity or state store. Use a `dbs-*` Skill only when its domain matches the task. Do not route unrelated project execution through the commercial-content toolbox.

## Write-back rules

- Update shared state after a confirmed decision, project switch, ownership change, meaningful checkpoint, or completed handoff.
- Keep current facts current; replace stale summaries rather than appending contradictions.
- Link to project truth instead of copying detailed project status.
- Never store passwords, tokens, cookies, customer records, or raw private conversations.
- Distinguish confirmed facts, inferences, plans, and unknowns.
- Use Asia/Shanghai dates and times.

## Boundaries

This Skill does not grant access to external accounts, authorize publication or payment, or make cloud models share local files automatically. When a host cannot access this workspace, use an approved shared storage or state service rather than pretending continuity exists.
