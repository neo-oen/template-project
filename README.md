# template-project

> Claude Code universal AI project template

## 开始使用

1. 阅读 [CLAUDE.md](./CLAUDE.md) 了解项目配置
2. 根据需要修改 `.claude/settings.json`
3. 在 `src/` 目录下编写代码

## 目录说明

```
.
├── .claude/                    # Claude Code 配置
│   ├── commands/               # 自定义命令
│   ├── hooks/                  # 钩子脚本
│   ├── memory/                 # 项目记忆
│   ├── skills/                 # 项目技能
│   ├── settings.json           # 项目配置
│   └── settings.local.json     # 本地配置
├── src/                        # 源代码
├── docs/                       # 项目文档
├── tests/                      # 测试文件
├── .mcp.json                   # MCP 服务器配置
├── CLAUDE.md                   # Claude Code 项目说明
└── README.md                   # 项目说明
```