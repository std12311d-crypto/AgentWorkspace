# Host integration status

Updated: 2026-12-04 Asia/Shanghai

| Host | Current state | Intended source |
| --- | --- | --- |
| Codex | Existing dbskill copy is separate and older | Future bridge to this workspace or public `~/.agents/skills` entry |
| Claude Code | Existing dbskill entries point to `~/.agents/skills` | Future bridge to the same canonical sources |
| Gemini CLI | No dedicated local Skill directory configured | Can use the common `~/.agents/skills` entry when enabled |

No host bridge was changed during foundation creation. This avoids replacing active installations before reconciliation.
