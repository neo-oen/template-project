# 钩子脚本

此目录包含在特定事件发生时自动执行的脚本。

## 可用钩子

- `pre-tool-use` - 工具使用前触发
- `post-tool-use` - 工具使用后触发
- `on-submit` - 提交前触发
- `on-error` - 错误发生时触发

## 配置钩子

在 `settings.json` 中配置钩子：

```json
{
  "hooks": {
    "pre-tool-use": [".claude/hooks/pre-tool-use.sh"]
  }
}
```