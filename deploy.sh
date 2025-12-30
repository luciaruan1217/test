#!/bin/bash

# 一键部署脚本 - 数智服务港网站
# 支持多个平台：Vercel, Netlify, GitHub Pages

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 开始部署数智服务港网站...${NC}\n"

# 检查必要的工具
check_dependencies() {
    echo -e "${YELLOW}检查依赖...${NC}"
    
    if ! command -v node &> /dev/null; then
        echo -e "${RED}❌ 未找到 Node.js，请先安装 Node.js${NC}"
        exit 1
    fi
    
    if ! command -v npm &> /dev/null; then
        echo -e "${RED}❌ 未找到 npm，请先安装 npm${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✅ 依赖检查通过${NC}\n"
}

# 安装依赖
install_dependencies() {
    echo -e "${YELLOW}安装部署工具...${NC}"
    npm install --save-dev vercel netlify-cli gh-pages 2>/dev/null || true
    echo -e "${GREEN}✅ 依赖安装完成${NC}\n"
}

# 部署到 Vercel
deploy_vercel() {
    if [ -z "$VERCEL_TOKEN" ]; then
        echo -e "${YELLOW}⚠️  VERCEL_TOKEN 未设置，跳过 Vercel 部署${NC}"
        echo -e "${YELLOW}   设置方法: export VERCEL_TOKEN=your_token${NC}\n"
        return
    fi
    
    echo -e "${GREEN}📦 部署到 Vercel...${NC}"
    npx vercel --prod --yes
    echo -e "${GREEN}✅ Vercel 部署完成${NC}\n"
}

# 部署到 Netlify
deploy_netlify() {
    if [ -z "$NETLIFY_AUTH_TOKEN" ]; then
        echo -e "${YELLOW}⚠️  NETLIFY_AUTH_TOKEN 未设置，跳过 Netlify 部署${NC}"
        echo -e "${YELLOW}   设置方法: export NETLIFY_AUTH_TOKEN=your_token${NC}\n"
        return
    fi
    
    if [ -z "$NETLIFY_SITE_ID" ]; then
        echo -e "${YELLOW}⚠️  NETLIFY_SITE_ID 未设置，跳过 Netlify 部署${NC}"
        echo -e "${YELLOW}   设置方法: export NETLIFY_SITE_ID=your_site_id${NC}\n"
        return
    fi
    
    echo -e "${GREEN}📦 部署到 Netlify...${NC}"
    npx netlify deploy --prod --dir=.
    echo -e "${GREEN}✅ Netlify 部署完成${NC}\n"
}

# 部署到 GitHub Pages
deploy_github() {
    if [ -z "$GITHUB_TOKEN" ]; then
        echo -e "${YELLOW}⚠️  GITHUB_TOKEN 未设置，跳过 GitHub Pages 部署${NC}"
        echo -e "${YELLOW}   设置方法: export GITHUB_TOKEN=your_token${NC}\n"
        return
    fi
    
    echo -e "${GREEN}📦 部署到 GitHub Pages...${NC}"
    npx gh-pages -d . -t true
    echo -e "${GREEN}✅ GitHub Pages 部署完成${NC}\n"
}

# 主函数
main() {
    check_dependencies
    install_dependencies
    
    # 显示菜单
    echo -e "${GREEN}请选择部署平台：${NC}"
    echo "1) Vercel"
    echo "2) Netlify"
    echo "3) GitHub Pages"
    echo "4) 全部部署"
    echo "5) 退出"
    echo ""
    read -p "请输入选项 (1-5): " choice
    
    case $choice in
        1)
            deploy_vercel
            ;;
        2)
            deploy_netlify
            ;;
        3)
            deploy_github
            ;;
        4)
            deploy_vercel
            deploy_netlify
            deploy_github
            ;;
        5)
            echo -e "${YELLOW}退出部署${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}无效选项${NC}"
            exit 1
            ;;
    esac
    
    echo -e "${GREEN}🎉 部署流程完成！${NC}"
}

main


