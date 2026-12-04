# AgentWorkspace collaboration rules

This directory is the user-level coordination workspace for multiple projects and Agent hosts.

## Entry order

1. Read `SOURCE_OF_TRUTH.md`.
2. Read only the relevant files under `state/`.
3. Resolve the target project through `state/PROJECT_REGISTRY.md`.
4. Read that project's own Agent rules and current-state files before acting.

## Invariants

- Project-local truth owns project facts. This workspace stores navigation, cross-project state, ownership, and durable user-level decisions.
- Do not copy full project status into this workspace.
- One writable scope has one active owner. Hand off with a checkpoint before changing ownership.
- Preserve explicit authorization boundaries across conversations and hosts. Past access does not create new authority.
- Never store secrets, credentials, customer data, or raw private conversations here.
- Confirmed facts, plans, inferences, and unknowns must remain distinguishable.
- Use Asia/Shanghai time.

## Capability sources

- First-party secretary capability: `skills/secretary-core/`.
- External vendor capability: `vendors/dbskill/`.
- Project-specific Skills stay inside their projects and are referenced rather than copied.

Host installation directories are bridges only. Long-term logic must be maintained in this workspace or the owning project.
