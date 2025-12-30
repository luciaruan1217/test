# MCP 服务器快速配置指南

## 🎯 什么是 MCP？

Model Context Protocol (MCP) 是一个标准协议，允许 AI 助手（如 Cursor）通过服务器与外部工具和服务集成。配置 MCP 服务器后，您可以直接在 Cursor 中通过对话命令一键部署网站。

## ⚡ 快速开始

### 步骤 1: 获取部署平台 Token

#### Vercel（推荐）
1. 访问 https://vercel.com/account/tokens
2. 点击 "Create Token"
3. 复制生成的 Token

#### Netlify
1. 访问 https://app.netlify.com/user/applications
2. 点击 "New access token"
3. 复制生成的 Token
4. 在 Netlify 控制台创建站点，获取 Site ID

#### GitHub
1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 选择 `repo` 权限
4. 复制生成的 Token

### 步骤 2: 配置 Cursor MCP 服务器

#### 方法一：通过 Cursor 设置界面

1. 打开 Cursor
2. 按 `Cmd + ,` (macOS) 或 `Ctrl + ,` (Windows/Linux) 打开设置
3. 搜索 "MCP" 或 "Model Context Protocol"
4. 添加新的 MCP 服务器配置

#### 方法二：直接编辑配置文件

**macOS/Linux:**
```bash
# 编辑 Cursor MCP 配置文件
nano ~/.cursor/mcp.json
```

**Windows:**
```
%APPDATA%\Cursor\mcp.json
```

**配置内容：**

```json
{
  "mcpServers": {
    "vercel": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-vercel"],
      "env": {
        "VERCEL_TOKEN": "your_vercel_token_here"
      }
    },
    "netlify": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-netlify"],
      "env": {
        "NETLIFY_AUTH_TOKEN": "your_netlify_token_here",
        "NETLIFY_SITE_ID": "your_site_id_here"
      }
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "your_github_token_here"
      }
    }
  }
}
```

**⚠️ 重要：** 将 `csCoBUMUCihorGAyuBVxWfbL` 替换为实际的 Token。

### 步骤 3: 重启 Cursor

配置完成后，重启 Cursor 使配置生效。

### 步骤 4: 使用 MCP 部署

在 Cursor 的对话窗口中，您可以直接说：

```
请帮我部署网站到 Vercel
```

或

```
一键发布网站到线上
```

Cursor 会通过 MCP 服务器自动完成部署！

## 🔒 安全提示

1. **不要提交 Token 到 Git**
   - Token 应该保存在本地配置文件中
   - 已添加 `.gitignore` 防止误提交

2. **使用环境变量**
   - 在配置文件中使用环境变量引用
   - 例如：`"VERCEL_TOKEN": "${VERCEL_TOKEN}"`

3. **定期轮换 Token**
   - 定期更新 Token 以提高安全性

## 🐛 故障排除

### 问题：MCP 服务器无法连接

**解决方案：**
1. 检查 Node.js 版本（需要 >= 18）
   ```bash
   node --version
   ```
2. 检查网络连接
3. 验证 Token 是否有效

### 问题：部署命令不识别

**解决方案：**
1. 确认 MCP 服务器已正确配置
2. 重启 Cursor
3. 检查 Cursor 版本是否支持 MCP

### 问题：Token 无效

**解决方案：**
1. 重新生成 Token
2. 检查 Token 权限是否足够
3. 确认 Token 未过期

## 📚 更多资源

- [MCP 官方文档](https://modelcontextprotocol.io)
- [Cursor MCP 文档](https://docs.cursor.com)
- [Vercel MCP Server](https://github.com/modelcontextprotocol/servers)
- [Netlify MCP Server](https://github.com/modelcontextprotocol/servers)

## 💡 提示

- 建议先配置 Vercel（最简单，免费额度充足）
- 可以同时配置多个平台，根据需要选择
- 使用环境变量管理 Token 更安全
- 定期检查 MCP 服务器更新

---

配置完成后，您就可以在 Cursor 中通过自然语言命令一键部署网站了！🎉



