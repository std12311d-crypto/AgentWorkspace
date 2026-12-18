# Token Relay Agent activity

Project truth: `E:/Projects/Token 中转站`

- 2026-12-12 01:22 | Codex desktop | Moved project truth into `E:/Projects`, registered the project, installed Docker Desktop, created the pinned Compose deployment, and started New API/PostgreSQL/Redis | All three containers healthy; setup page open; waiting for user-created administrator credentials | active
- 2026-12-12 01:38 | Codex desktop | Connected Pollinations Classic through an Advanced Custom no-auth route, enabled local self-use mode, created a private local smoke-test token, and called `openai-fast` through New API | Channel test succeeded; client response returned `NEW_API_POLLINATIONS_OK`; usage logged locally | active
- 2026-12-19 01:37 | Codex desktop | Assessed the proposed Claude Opus 5.5 upstream against the pinned New API build and commercial frontend | Native Anthropic and OpenAI-compatible routes are supported; waiting for the upstream Base URL, auth method, exact model ID, and pricing before configuration or testing | active
- 2026-12-19 01:39 | Codex desktop | Received an upstream credential for Claude Opus 5.5 testing and kept it out of commands, files, logs, and shared records | Live testing is waiting for the supplier Base URL; a credential alone cannot identify the destination or protocol | blocked-input
- 2026-12-19 01:48 | Codex desktop | Audited the pinned New API token model and commercial API-key page for per-key controls | Backend supports independent key quota, expiry, model and IP limits, but the current commercial frontend creates unlimited-quota keys backed only by the shared account wallet | active
- 2026-12-19 01:49 | Codex desktop | Verified tenant routing for the commercial API endpoint | Every account shares the same public Base URL; each API key resolves to its owning user and applies that user's wallet, permissions, limits, and logs | active
- 2026-12-19 01:52 | Codex desktop | Verified per-key model restrictions in the pinned New API backend | Each key can carry an exact model allowlist, but the commercial frontend currently creates keys with model restrictions disabled and exposes no editor | active
