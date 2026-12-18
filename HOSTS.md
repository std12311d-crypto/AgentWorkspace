# Host integration status

Updated: 2026-12-18

| Host | Global instruction bridge | Core Skills | Status |
| --- | --- | --- | --- |
| Codex | `C:/Users/Administrator/.codex/AGENTS.md` | discovered through `~/.agents/skills` | Official global instruction location; local bridge installed and checked |
| Gemini CLI | `C:/Users/Administrator/.gemini/GEMINI.md` | `~/.gemini/config/skills` | Official global context location; local bridge installed and checked |
| Claude Code | `C:/Users/Administrator/.claude/CLAUDE.md` | `~/.claude/skills` | Bridge installed; automatic global loading not verified in this run |
| WorkBuddy | global `SOUL.md`, `USER.md`, `IDENTITY.md`, `BOOTSTRAP.md` in both detected roots | each root's `skills` | Profiles and Skills bridged; next-session readback not yet verified |
| CodeBuddy | no verified always-on global instruction file | `~/.codebuddy/skills` | Skill bridge installed; always-on loading unverified |
| Grok | no verified always-on global instruction file | `~/.grok/skills` | Skill bridge installed; always-on loading unverified |
| GitHub / web Agents | repository root and `AGENT_ENTRY.md` | repository `skills/` | Available only when the repository is attached; local project paths remain inaccessible |

“已安装”只表示本机入口存在并指向当前真源；“已验证”需要官方加载规则或真实 Host 读回。Skill 桥、Git 连接和文档都不会转移账号会话、凭据、外部权限或本地文件可见性。
