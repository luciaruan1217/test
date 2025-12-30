# 网站一键部署指南

本指南将帮助您配置 MCP 服务器并一键部署数智服务港网站到线上。

## 📋 目录

1. [MCP 服务器配置](#mcp-服务器配置)
2. [平台选择](#平台选择)
3. [快速部署](#快速部署)
4. [详细配置](#详细配置)

## 🔧 MCP 服务器配置

### 在 Cursor 中配置 MCP 服务器

1. **打开 Cursor 设置**
   - macOS: `Cmd + ,` 或 `Cursor > Settings`
   - Windows/Linux: `Ctrl + ,`

2. **找到 MCP 设置**
   - 搜索 "MCP" 或 "Model Context Protocol"
   - 或者直接编辑配置文件

3. **添加 MCP 服务器配置**

   在 Cursor 的配置文件中添加以下内容（通常位于 `~/.cursor/mcp.json` 或项目根目录）：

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
           "NETLIFY_AUTH_TOKEN": "your_netlify_token_here"
         }
       }
     }
   }
   ```

## 🚀 平台选择

### 1. Vercel（推荐）

**优点：**
- ✅ 免费额度充足
- ✅ 自动 HTTPS
- ✅ 全球 CDN
- ✅ 零配置部署

**配置步骤：**

1. 注册/登录 [Vercel](https://vercel.com)
2. 获取 API Token：
   - 访问 https://vercel.com/account/tokens
   - 创建新 Token
3. 设置环境变量：
   ```bash
   export VERCEL_TOKEN=your_token_here
   ```
4. 部署：
   ```bash
   npm run deploy:vercel
   ```

### 2. Netlify

**优点：**
- ✅ 免费额度充足
- ✅ 自动 HTTPS
- ✅ 表单处理
- ✅ 分支预览

**配置步骤：**

1. 注册/登录 [Netlify](https://netlify.com)
2. 获取 Auth Token：
   - 访问 https://app.netlify.com/user/applications
   - 创建新 Token
3. 创建站点并获取 Site ID
4. 设置环境变量：
   ```bash
   export NETLIFY_AUTH_TOKEN=your_token_here
   export NETLIFY_SITE_ID=your_site_id_here
   ```
5. 部署：
   ```bash
   npm run deploy:netlify
   ```

### 3. GitHub Pages

**优点：**
- ✅ 完全免费
- ✅ 与 GitHub 集成
- ✅ 版本控制

**配置步骤：**

1. 在 GitHub 创建仓库
2. 获取 Personal Access Token：
   - 访问 https://github.com/settings/tokens
   - 创建新 Token（需要 `repo` 权限）
3. 设置环境变量：
   ```bash
   export GITHUB_TOKEN=your_token_here
   ```
4. 部署：
   ```bash
   npm run deploy:github
   ```

## ⚡ 快速部署

### 方法一：使用部署脚本（推荐）

```bash
# 1. 给脚本添加执行权限
chmod +x deploy.sh

# 2. 运行部署脚本
./deploy.sh
```

脚本会引导您选择部署平台并自动完成部署。

### 方法二：使用 npm 脚本

```bash
# 安装依赖
npm install

# 部署到 Vercel
npm run deploy:vercel

# 部署到 Netlify
npm run deploy:netlify

# 部署到 GitHub Pages
npm run deploy:github
```

### 方法三：使用 MCP 服务器（在 Cursor 中）

配置好 MCP 服务器后，您可以直接在 Cursor 中通过对话命令部署：

```
请帮我部署网站到 Vercel
```

或

```
一键发布网站到线上
```

## 📝 详细配置

### 环境变量设置

创建 `.env` 文件（不要提交到 Git）：

```bash
# Vercel
VERCEL_TOKEN=your_vercel_token
VERCEL_ORG_ID=your_org_id
VERCEL_PROJECT_ID=your_project_id

# Netlify
NETLIFY_AUTH_TOKEN=your_netlify_token
NETLIFY_SITE_ID=your_site_id

# GitHub
GITHUB_TOKEN=your_github_token
```

### 自定义域名

#### Vercel
1. 在 Vercel 项目设置中添加域名
2. 按照提示配置 DNS

#### Netlify
1. 在 Netlify 站点设置中添加自定义域名
2. 按照提示配置 DNS

#### GitHub Pages
1. 在仓库设置中启用 GitHub Pages
2. 添加自定义域名到 `CNAME` 文件

## 🔍 故障排除

### 问题：部署失败

1. **检查环境变量**
   ```bash
   echo $VERCEL_TOKEN
   echo $NETLIFY_AUTH_TOKEN
   ```

2. **检查文件权限**
   ```bash
   chmod +x deploy.sh
   ```

3. **查看日志**
   - Vercel: 在 Vercel 控制台查看部署日志
   - Netlify: 在 Netlify 控制台查看部署日志

### 问题：MCP 服务器无法连接

1. 检查 Node.js 版本（需要 >= 18）
2. 确保网络连接正常
3. 检查 Token 是否有效

## 📚 更多资源

- [Vercel 文档](https://vercel.com/docs)
- [Netlify 文档](https://docs.netlify.com)
- [GitHub Pages 文档](https://docs.github.com/pages)
- [MCP 协议文档](https://modelcontextprotocol.io)

## 💡 提示

- 建议使用 Vercel 作为主要部署平台（最简单）
- 可以同时部署到多个平台作为备份
- 使用环境变量管理敏感信息
- 定期更新部署工具版本

---

如有问题，请查看各平台的官方文档或提交 Issue。



