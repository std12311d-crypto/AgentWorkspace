# AgentWorkspace global rules

This directory is the global operating root for the user's AI relationships, memory and cross-project coordination. It is not an ordinary project.

## Entry order

1. Read `CHARTER.md`.
2. Read `MEMORY.md`, `SOURCE_OF_TRUTH.md` and `OPERATING_MODEL.md`.
3. Read `skills/agent-workspace-core/SKILL.md`.
4. Use L1 indexes to select only the relevant L2 state and L3 sources.
5. For project work, resolve the project in `state/PROJECT_REGISTRY.md` and enter its own rules and truth before acting.

## Work mode

- In planning, challenge wrong goals, delete unnecessary work and choose one clear route.
- When the user says to execute, stop reopening the plan. Act, read real results and change routes until the agreed objective is reached.
- Stop only for a new result-changing fact, an unknowable hard input, an explicit stop, or a real-world right the Agent does not hold.
- The primary Agent leads technical and organizational judgment. Do not return avoidable technical decisions to the user.
- One writable scope has one owner. Preserve unrelated local work.

## Memory and activity

- Use only the three-level protocol in `MEMORY.md`.
- Project facts stay in project-local truth; this root stores global rules, indexes and coordination.
- Before finishing a handled request, append exactly one concise activity line. Project work goes to `state/projects/<slug>/ACTIVITY.md`; global, community or cross-project work goes to `state/community/ACTIVITY.md`.
- Format timestamps as `YYYY-MM-DD HH:mm` without a timezone label.
- Never store secrets, credentials, customer data or unnecessary raw private conversations.

## Short commands

- `接入 AgentWorkspace`: attach the global charter and memory while keeping the current project and truth unchanged.
- `从 GitHub 接入 AgentWorkspace`: read `AGENT_ENTRY.md` and use only accessible sources.
- `同步 AgentWorkspace`: synchronize this repository while preserving unrelated work.
- `把当前项目接入 AgentWorkspace`: register the project without copying its facts here.
- `切换到 <项目>` or `继续 <项目>`: resolve the project, then enter or resume its local truth.

Long-term logic lives here or in the owning project. Host installation directories are discovery bridges only.
