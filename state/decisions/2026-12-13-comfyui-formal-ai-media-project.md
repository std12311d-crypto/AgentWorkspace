# ComfyUI 作为正式 AI 生成媒体项目

- Date: 2026-12-13
- Decision: `D:/ComfyUI` 是正式项目，也是 AI 生图、AI 视频及相关生成式媒体工作的默认入口；除非用户明确指定其他项目，后续此类工作从这里开始。
- Scope: 全局项目路由、AgentWorkspace 项目发现和 ComfyUI 本地项目身份。
- Reason: ComfyUI 的便携安装、模型、节点、工作流、提示词、素材、输出和运行结果都集中在这个现有根目录，迁移或复制只会制造重复真源。
- Root exception: 该项目由用户明确确认为正式项目，并因安装与硬件环境绑定继续以 `D:/ComfyUI` 为真源；不移动到 `E:/Projects`，也不在 AgentWorkspace 复制详细项目状态。
- Boundary: AgentWorkspace 只保存导航、范围、调度流水和跨项目决策。具体模型、工作流、提示词、素材、输出及实测结果继续留在 `D:/ComfyUI`。
- Rejected alternative: 不创建第二套 `E:/Projects/ComfyUI` 副本，也不通过复制文件伪造新的项目真源。
- Review trigger: 用户明确更换默认 AI 媒体项目，或 ComfyUI 安装和项目真源被正式迁移到新的持久根目录。
- Project truth references: `D:/ComfyUI/AGENTS.md`, `D:/ComfyUI/PROJECT_PLAYBOOK.md`.
