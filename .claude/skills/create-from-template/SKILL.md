---
name: create-from-template
description: 当用户说"从模板创建项目"、"用模板创建新项目"、"基于 XXX 模板创建项目"、"帮我用模板创建一个新项目"时触发。此 skill 完整记录了如何从 GitHub 模板仓库创建新项目的流程，包括克隆、重命名、初始化、推送。
version: 1.0.0
author: neo-oen
category: 项目管理
user-invocable: true
disable-model-invocation: false
allowed-tools: Read, Glob, Bash, Write, Edit
---

# 从 GitHub 模板仓库创建新项目

此 skill 用于：给定一个 GitHub 模板仓库（template-repo），创建一个新的独立项目（new-project）。

## 核心流程

```
1. 克隆模板仓库到本地
2. 进入目录，删除 .git 断开与模板的关联
3. 重命名项目相关文件内容（CLAUDE.md、README.md、*.code-workspace）
4. 初始化新的 git 仓库
5. 在 GitHub 创建新仓库并推送
```

## Step-by-Step 实现

### 1. 克隆模板仓库

```bash
# gh CLI 检查
export PATH="$HOME/bin:$PATH"

# 克隆模板（模板仓库地址格式：https://github.com/{owner}/{template-repo}.git）
git clone https://github.com/{owner}/{template-repo}.git {new-project-name}
```

### 2. 断开模板关联

```bash
cd {new-project-name}
rm -rf .git
```

### 3. 重命名项目文件内容

需要修改的文件取决于模板内容，常见的有：

| 文件 | 修改内容 |
|------|---------|
| `CLAUDE.md` | 首行标题 `# template-project` → `# {new-project-name}` |
| `README.md` | 首行标题 `# template-project` → `# {new-project-name}` |
| `*.code-workspace` | 文件名重命名 + 内部 `name` 字段 |
| `package.json` | `name` 字段（如果存在） |

**文件名重命名**（如 `template-project.code-workspace` → `{new-project-name}.code-workspace`）:
```bash
mv {template-repo}.code-workspace {new-project-name}.code-workspace
```

### 4. 初始化新 git 仓库

```bash
git init
git config user.email "user@example.com"
git config user.name "Your Name"
git add -A
git commit -m "Initial commit from template"
```

### 5. 推送到 GitHub 创建新仓库

```bash
export PATH="$HOME/bin:$PATH"
gh repo create {new-project-name} --public --source=. --push
```

## gh CLI 依赖处理

如果 gh CLI 未安装，需要先安装：

```bash
# Debian/Ubuntu
sudo apt install gh

# 或下载二进制（无 sudo 情况）
curl -fsSL https://github.com/cli/cli/releases/download/v2.65.0/gh_2.65.0_linux_amd64.tar.gz -o /tmp/gh.tar.gz
tar -xzf /tmp/gh.tar.gz -C /tmp
mv /tmp/gh_2.65.0_linux_amd64/bin/gh ~/bin/gh
```

如果 gh 未登录 GitHub：
```bash
# Token 登录（从用户获取 PAT 后）
echo '{github-token}' | gh auth login --hostname github.com --with-token

# 验证登录状态
gh auth status
```

## 重要知识点

### 模板仓库 vs 普通仓库

GitHub 的 "Use this template" 功能要求仓库被标记为 template。只有 GitHub 网页端手动标记为 template 的仓库才支持 `--template` 参数。

**gh repo create 的 --template 参数只能用于已标记为 template 的仓库**。如果模板仓库未标记为 template（大多数情况），必须用 clone + rm .git 方式。

### gh repo create 常用参数

| 参数 | 说明 |
|------|------|
| `--public` | 公开仓库 |
| `--private` | 私有仓库 |
| `--source=.` | 从当前目录作为源码 |
| `--push` | 推送代码到远程 |
| `--template` | 仅用于已标记为 template 的仓库 |

### 常见错误

1. **"is not a template repository"** — 模板仓库未在 GitHub 网页标记为 template，改用 clone + rm .git 方式
2. **"gh: command not found"** — gh CLI 未安装，按上述方式安装
3. **"not logged into any GitHub hosts"** — 需要先运行 `gh auth login`

## 执行清单

执行时按顺序完成：
1. [ ] 确认模板仓库 URL（https://github.com/{owner}/{template-repo}）
2. [ ] 确认新项目名称
3. [ ] 克隆到 `/home/neo/Claude_project/{new-project-name}`
4. [ ] 删除 .git
5. [ ] 重命名所有模板相关的文件内容和文件名
6. [ ] 初始化 git，配置用户信息
7. [ ] 创建 GitHub 仓库并推送
8. [ ] 返回新仓库地址给用户
