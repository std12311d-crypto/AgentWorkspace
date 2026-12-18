# Shared state contract

## Truth and authority

For factual state, use this order:

1. verified live state when the task requires live verification;
2. the owning L3 current source, including project-local truth and actual artifacts;
3. sourced L2 working memory;
4. L3 archives and old conversations.

`CHARTER.md` separately governs relationships and decision rights. `MEMORY.md` is the sole memory protocol. A deeper layer is not automatically more authoritative; current status, scope and source ownership decide.

## Three-level records

### L1 index memory

Holds scope, owner, entry and next pointer only: `SOURCE_OF_TRUTH.md`, `state/CURRENT_FOCUS.md`, `state/PROJECT_REGISTRY.md` and domain indexes.

### L2 working memory

Holds current community or project briefs, activity, tasks, checkpoints, decisions and handoffs. Every material summary points to its L3 source.

### L3 source memory

Holds the constitution, current project truth, artifacts, code, Skills, raw sources and archives. Mark or understand each source by status (`current`, `archived`, `candidate`) and authority scope (`community`, `user`, `project`, `workflow`, `host`, `foundation`).

## Record shapes

### Project registry entry

- stable slug and display name
- absolute durable root
- local entry files
- current status label

### Activity entry

- exactly one entry per handled Agent dispatch
- `YYYY-MM-DD HH:mm`, no timezone label
- Agent or Host, concise action, outcome and status
- status: `complete`, `active`, `blocked`, `interrupted`, `paused`, or `cancelled`

Project work uses `state/projects/<slug>/ACTIVITY.md`. Global, community and cross-project work uses `state/community/ACTIVITY.md`. The dispatcher prevents duplicates. Activity is not a task record, project truth, transcript or completion proof.

### Task

- stable ID and scopes
- objective and completion condition
- writable scope and current owner
- decision authority and real-right dependency
- checkpoint, next action, status and last confirmed time

### Decision

- date, scope and decision
- owner or authority
- reason and material rejected alternatives
- review trigger and source references

## Conflict handling

- Never let two Agents own one writable scope simultaneously.
- A workflow owner makes professional decisions inside the assigned scope and carries the result.
- Changes to common mission, resources, authorization or charter must be exposed and renegotiated.
- If L2 disagrees with L3 current truth, correct L2. If L3 disagrees with verified live state, confirm the readback and correct the source.
- Unknown is valid. Do not invent owners, IDs, dates, prices or completion evidence.

## Update threshold

Update shared state when a confirmed objective, active scope, owner, checkpoint, blocker, decision, completion state or reusable lesson changes. Ordinary unchanged discussion does not require a state update. The activity ledger remains mandatory for every handled dispatch.

Never store passwords, tokens, cookies, customer data or unnecessary raw private conversations.
