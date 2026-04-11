# template-project

This is a universal AI project template based on Claude Code.

## 项目结构

```
.
├── .claude/           # Claude Code 配置
│   ├── commands/      # 自定义命令
│   ├── hooks/         # 钩子脚本
│   ├── memory/        # 项目记忆
│   ├── settings.json  # 项目配置
│   └── mcp.json       # MCP 服务器配置
├── src/               # 源代码
├── docs/              # 文档
├── tests/             # 测试
├── CLAUDE.md          # Claude Code 项目说明（本文件）
└── README.md          # 项目说明
```

## 命令

- `pnpm install` - 安装依赖
- `pnpm dev` - 开发模式
- `pnpm build` - 构建项目

## 注意事项

- 所有重要的项目上下文应记录在 `CLAUDE.md`
- 使用 `.claude/memory/` 存储持久化记忆
- MCP 配置在 `.claude/mcp.json`