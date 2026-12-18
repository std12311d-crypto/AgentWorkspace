# Project coordination records

Each registered real project may have a folder here using its stable slug.

- `CURRENT.md` is L2 working memory: a brief, current checkpoint and pointer to the project's own truth.
- `ACTIVITY.md` is L2 working memory: an append-only trace of Agent dispatches, not a transcript or project truth.

Before an Agent finishes a handled request, append exactly one line:

```text
- YYYY-MM-DD HH:mm | Agent or host | action | outcome | status
```

Use no timezone label. Record read-only work, failures and interruptions. The dispatcher prevents duplicates.

Project-specific work goes to `state/projects/<slug>/ACTIVITY.md`. Global system, community and cross-project work goes to `state/community/ACTIVITY.md`. AgentWorkspace is not a project folder.
