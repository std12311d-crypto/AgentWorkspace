# Publish workspace to a private GitHub repository

- Date: 2026-12-04
- Decision: keep a GitHub copy of this workspace as the shared read surface for web Agents (ChatGPT, Claude, Gemini).
- Repository: `https://github.com/std12311d-crypto/AgentWorkspace` (branch `main`).
- Visibility: public since 2026-12-04, so web Agents can read it from the link without authorizing an account. Originally created private; changed at user request.
- Visibility tradeoff accepted: anyone can read the contents, including project names, local path structure, and the decision history. No credentials, customer data, or project facts are stored here.
- Entry for web Agents: `AGENT_ENTRY.md`, which only fixes the read order.
- Scope kept: navigation, cross-project state, first-party Skill, vendor pointer, and (since 2026-12-19, user decision) the retained redacted SV chat archive `foundations/sv/archive/SV-中文频道发言-删减版.md`; the unredacted original export stays local under `outputs/`.
- Scope excluded: project-local facts, `E:/Projects/Aiayna Luxury` content, credentials, caches, build output and other raw private conversations beyond the redacted SV archive.
- Vendor handling: `vendors/dbskill` is a Git submodule pinned to `4e67147` (v3.11.0), not a flattened copy.
- Constraint: the cloud copy is read-oriented. Local absolute paths (`E:/Projects/...`) stay meaningless to web Agents; they must report the gap instead of inferring project state.
- Review trigger: before any project needs its facts readable from the web, or before the repository visibility changes.
