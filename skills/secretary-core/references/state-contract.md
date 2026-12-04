# Shared state contract

## Truth hierarchy

1. Current live system state when the task requires live verification.
2. The selected project's own current-state files.
3. Shared secretary state in `E:/Projects/AgentWorkspace/state/`.
4. Conversation history and old task logs.

Lower layers cannot override higher layers.

## Record types

### Project registry entry

- Stable project slug and display name
- Absolute root path
- Local entry and current-state files
- Current status label
- Last confirmed time

### Cross-project task

- Stable task ID
- Project or projects in scope
- Objective and completion condition
- Writable scope
- Current owner
- Checkpoint and next action
- Status: active, waiting, complete, cancelled
- Last confirmed time

### Decision

- Date and decision
- Scope
- Reason
- Rejected alternatives when material
- Review trigger
- Project truth references

## Conflict handling

- Never let two Agents own the same writable scope simultaneously.
- When a shared summary disagrees with project truth, correct the summary.
- When project truth disagrees with a live readback, confirm the readback and then correct project truth.
- Unknown is a valid value. Do not invent missing owners, IDs, dates, prices, or completion evidence.

## Update threshold

Write only when one of these changes: confirmed objective, active project, owner, checkpoint, blocker, decision, completion state, or reusable lesson. Ordinary discussion and unchanged monitoring do not require a state write.
