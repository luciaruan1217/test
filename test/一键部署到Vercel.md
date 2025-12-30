# 🚀 一键部署数智服务港到 Vercel

## 方法一：通过网页界面部署（最简单，推荐！）

### 步骤 1: 准备文件

✅ 我已经为您准备好了：
- `index.html` - 主网站文件（已从 v2.0数智服务港.html 复制）
- `vercel.json` - Vercel 配置文件

### 步骤 2: 访问 Vercel

1. 打开浏览器，访问：**https://vercel.com**
2. 如果没有账号，点击 **"Sign Up"** 注册（可以用 GitHub 账号登录）
3. 登录后，点击右上角的 **"Add New..."** → **"Project"**

### 步骤 3: 导入项目

**选项 A：从 GitHub 导入（推荐）**

1. 如果您的项目在 GitHub 上：
   - 点击 **"Import Git Repository"**
   - 选择您的仓库
   - 点击 **"Import"**

2. Vercel 会自动检测配置
   - 项目名称：可以保持默认或修改
   - Framework Preset：选择 **"Other"** 或 **"Static"**
   - Root Directory：保持默认（`./`）

3. 点击 **"Deploy"**

**选项 B：直接拖拽部署（最简单）**

1. 在 Vercel 控制台，点击 **"Add New..."** → **"Project"**
2. 选择 **"Browse"** 或直接拖拽文件夹
3. 选择包含以下文件的文件夹：
   - `index.html`
   - `vercel.json`
4. 点击 **"Deploy"**

### 步骤 4: 等待部署完成

- Vercel 会自动部署您的网站
- 通常需要 1-2 分钟
- 部署完成后会显示网站链接，格式类似：`https://your-project.vercel.app`

### 步骤 5: 访问网站

点击部署完成后的链接，您的网站就上线了！🎉

---

## 方法二：使用 Vercel CLI（需要安装 Node.js）

如果您已经安装了 Node.js，可以使用命令行部署：

### 安装 Vercel CLI

```bash
npm install -g vercel
```

### 部署

```bash
cd ~/cursor/test
vercel
```

按照提示操作：
1. 首次使用需要登录 Vercel
2. 选择项目设置（保持默认即可）
3. 等待部署完成

### 生产环境部署

```bash
vercel --prod
```

---

## 方法三：使用 GitHub Actions 自动部署

如果您使用 GitHub，可以设置自动部署：

1. 将项目推送到 GitHub
2. 在 Vercel 中导入 GitHub 仓库
3. 之后每次推送代码，Vercel 会自动部署

---

## ✅ 部署后

### 查看网站

部署完成后，您会获得：
- **生产环境链接**：`https://your-project.vercel.app`
- **预览链接**：每次部署都有唯一的预览链接

### 自定义域名（可选）

1. 在 Vercel 项目设置中
2. 点击 **"Domains"**
3. 添加您的域名
4. 按照提示配置 DNS

---

## 🎉 完成！

您的数智服务港网站现在已经在线上了！

**推荐使用方法一（网页界面）**，最简单快捷，无需安装任何工具。

---

## ❓ 遇到问题？

### 问题：找不到导入选项？

- 确保您已经登录 Vercel
- 尝试刷新页面
- 使用 **"Add New..."** → **"Project"** → **"Browse"**

### 问题：部署失败？

- 检查 `index.html` 文件是否存在
- 确认 `vercel.json` 格式正确
- 查看 Vercel 的部署日志了解错误信息

### 问题：网站显示空白？

- 检查浏览器控制台是否有错误
- 确认 HTML 文件路径正确
- 尝试清除浏览器缓存

---

**祝您部署顺利！** 🚀

