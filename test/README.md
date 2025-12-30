# 数智服务港 - 产业带企业的一站式数智化出海助手

## 🚀 快速部署

### 一键部署（推荐）

```bash
# 运行部署脚本
./deploy.sh
```

### 使用 npm 脚本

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

## 📖 详细文档

查看 [DEPLOYMENT.md](./DEPLOYMENT.md) 了解完整的部署指南和 MCP 服务器配置说明。

## 🔧 MCP 服务器配置（零基础教程）

**🎯 目标：通过对话一键发布网站到线上**

### 快速配置（推荐）

1. **运行自动配置脚本：**
   ```bash
   ./setup-mcp.sh
   ```
   脚本会引导您完成所有配置步骤！

2. **或者查看详细教程：**
   - 📖 [零基础配置指南](./小白配置指南.md) - **专为技术小白设计，强烈推荐！**
   - 📖 [MCP 配置说明](./MCP_SETUP.md) - 技术文档
   - 📖 [完整部署指南](./DEPLOYMENT.md) - 详细文档

### 配置完成后

在 Cursor 的对话窗口中直接说：
- "请帮我部署网站到 Vercel"
- "一键发布网站到线上"

网站就会自动发布！✨

## 📁 项目结构

```
.
├── v2.0数智服务港.html    # 主网站文件
├── package.json           # 项目配置
├── vercel.json            # Vercel 配置
├── netlify.toml           # Netlify 配置
├── deploy.sh              # 一键部署脚本
├── mcp-config.json        # MCP 服务器配置示例
└── DEPLOYMENT.md          # 详细部署文档
```

## 🌐 支持的部署平台

- ✅ Vercel（推荐）
- ✅ Netlify
- ✅ GitHub Pages

## 📝 许可证

MIT