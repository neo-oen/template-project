---
name: template-project-workflow
description: GitHub 模板仓库创建新项目的完整流程和知识点
type: reference
---

# GitHub 模板创建项目工作流

## 相关 Skill
- `.claude/skills/create-from-template.md` — 从 GitHub 模板仓库创建新项目的完整流程

## GitHub 模板仓库
- **template-project**: https://github.com/neo-oen/template-project (公开)
- **custom_project**: https://github.com/neo-oen/custom_project (从模板创建的第一个项目)

## gh CLI 安装与认证
- Linux 下载地址: https://github.com/cli/cli/releases/download/v2.65.0/gh_2.65.0_linux_amd64.tar.gz
- Token 存储位置: `/home/neo/.config/gh/hosts.yml`
- 认证命令: `echo '{token}' | gh auth login --hostname github.com --with-token`

## 关键知识点
- gh repo create 的 --template 参数只对已标记为 template 的仓库有效
- 未标记的仓库必须用 clone + rm .git 方式
- 项目级 skill 放在 `.claude/skills/` 目录
- slash command 放在 `.claude/commands/` 目录
