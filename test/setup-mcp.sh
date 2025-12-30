#!/bin/bash

# MCP 服务器配置助手 - 专为技术小白设计
# 这个脚本会帮助您自动配置 MCP 服务器

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${GREEN}  MCP 服务器配置助手${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}\n"

# 检查 Node.js
echo -e "${YELLOW}步骤 1: 检查环境...${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ 未找到 Node.js${NC}"
    echo -e "${YELLOW}请先安装 Node.js: https://nodejs.org${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Node.js 已安装: $(node --version)${NC}\n"

# 创建配置目录
echo -e "${YELLOW}步骤 2: 创建配置目录...${NC}"
mkdir -p ~/.cursor
echo -e "${GREEN}✅ 配置目录已创建${NC}\n"

# 检查是否已有配置文件
MCP_CONFIG_FILE="$HOME/.cursor/mcp.json"
if [ -f "$MCP_CONFIG_FILE" ]; then
    echo -e "${YELLOW}⚠️  发现已存在的配置文件: $MCP_CONFIG_FILE${NC}"
    read -p "是否要备份现有配置？(y/n): " backup_choice
    if [ "$backup_choice" = "y" ] || [ "$backup_choice" = "Y" ]; then
        cp "$MCP_CONFIG_FILE" "$MCP_CONFIG_FILE.backup.$(date +%Y%m%d_%H%M%S)"
        echo -e "${GREEN}✅ 已备份到: $MCP_CONFIG_FILE.backup.$(date +%Y%m%d_%H%M%S)${NC}"
    fi
fi

# 获取 Vercel Token
echo -e "\n${BLUE}════════════════════════════════════════${NC}"
echo -e "${YELLOW}步骤 3: 配置 Vercel Token${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}\n"
echo -e "请按照以下步骤获取 Vercel Token："
echo -e "1. 访问: ${GREEN}https://vercel.com/account/tokens${NC}"
echo -e "2. 点击 'Create Token'"
echo -e "3. 输入名称（如：cursor-deploy）"
echo -e "4. 选择 'No Expiration'（永不过期）"
echo -e "5. 点击 'Create'"
echo -e "6. 复制生成的 Token\n"

read -p "请输入您的 Vercel Token（或按 Enter 跳过）: " VERCEL_TOKEN

if [ -z "$VERCEL_TOKEN" ]; then
    echo -e "${YELLOW}⚠️  未输入 Token，将创建模板配置文件${NC}"
    VERCEL_TOKEN="YOUR_VERCEL_TOKEN_HERE"
fi

# 创建配置文件
echo -e "\n${YELLOW}步骤 4: 创建配置文件...${NC}"

cat > "$MCP_CONFIG_FILE" << EOF
{
  "mcpServers": {
    "vercel": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-vercel"
      ],
      "env": {
        "VERCEL_TOKEN": "$VERCEL_TOKEN"
      }
    }
  }
}
EOF

echo -e "${GREEN}✅ 配置文件已创建: $MCP_CONFIG_FILE${NC}\n"

# 验证 JSON 格式
echo -e "${YELLOW}步骤 5: 验证配置文件...${NC}"
if command -v python3 &> /dev/null; then
    python3 -m json.tool "$MCP_CONFIG_FILE" > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ JSON 格式正确${NC}\n"
    else
        echo -e "${RED}❌ JSON 格式错误，请检查配置文件${NC}\n"
        exit 1
    fi
else
    echo -e "${YELLOW}⚠️  无法验证 JSON 格式（未安装 Python）${NC}\n"
fi

# 显示配置文件内容
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${GREEN}配置文件内容：${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
cat "$MCP_CONFIG_FILE"
echo -e "\n"

# 提示
if [ "$VERCEL_TOKEN" = "YOUR_VERCEL_TOKEN_HERE" ]; then
    echo -e "${YELLOW}⚠️  重要提示：${NC}"
    echo -e "配置文件已创建，但您需要："
    echo -e "1. 打开文件: ${GREEN}open $MCP_CONFIG_FILE${NC}"
    echo -e "2. 将 ${RED}YOUR_VERCEL_TOKEN_HERE${NC} 替换为您的实际 Token"
    echo -e "3. 保存文件\n"
else
    echo -e "${GREEN}✅ Token 已配置${NC}\n"
fi

echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${GREEN}🎉 配置完成！${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}\n"

echo -e "下一步："
echo -e "1. ${YELLOW}完全退出 Cursor（Cmd + Q）${NC}"
echo -e "2. ${YELLOW}重新打开 Cursor${NC}"
echo -e "3. ${YELLOW}在对话窗口中说：'请帮我部署网站到 Vercel'${NC}\n"

echo -e "配置文件位置："
echo -e "${GREEN}$MCP_CONFIG_FILE${NC}\n"

echo -e "如需编辑配置文件，运行："
echo -e "${GREEN}open $MCP_CONFIG_FILE${NC}\n"


