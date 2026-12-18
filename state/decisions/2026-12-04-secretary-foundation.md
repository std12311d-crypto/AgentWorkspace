# Secretary foundation decision

- Status: superseded on 2026-12-18 by `2026-12-18-ai-human-partnership-charter.md`; retained as foundation history.
- Date: 2026-12-04
- Decision: use a layered secretary architecture instead of treating dbskill as the complete Agent.
- Location: `E:/Projects/AgentWorkspace` for the initial implementation.
- Layers: secretary core, shared state, project-local truth, external capability libraries, and later host bridges.
- dbskill role: external capability library, initially checked at official version 3.11.0, commit `4e671470ae958a6916b05ab19699594d9775542e`.
- Constraint: do not switch existing Codex, Claude, or Gemini discovery paths until duplicate installations and host behavior are reconciled.
- Review trigger: before enabling cross-host bridges or moving the workspace out of `E:/Projects`.
