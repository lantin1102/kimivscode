#!/bin/bash

# Skill Repository 安装脚本
# 支持 Claude Code 和 Kimi Code CLI

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/skills"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "  Skill Repository 安装器"
echo "========================================"
echo ""

# 检测目标
detect_target() {
    if [ -n "$1" ]; then
        echo "$1"
        return
    fi
    
    # 自动检测
    if command -v claude &> /dev/null; then
        echo "claude"
    elif command -v kimi &> /dev/null; then
        echo "kimi"
    else
        echo ""
    fi
}

# 获取安装路径
get_install_path() {
    local target="$1"
    
    case "$target" in
        claude)
            # Claude Code: ~/.claude/skills/
            if [ -d "$HOME/.claude" ]; then
                echo "$HOME/.claude/skills"
            else
                echo ""
            fi
            ;;
        kimi)
            # Kimi Code CLI: ~/.config/agents/skills/ 或 ~/.kimi/skills/
            if [ -d "$HOME/.config/agents" ]; then
                echo "$HOME/.config/agents/skills"
            elif [ -d "$HOME/.kimi" ]; then
                echo "$HOME/.kimi/skills"
            else
                echo "$HOME/.config/agents/skills"
            fi
            ;;
        *)
            echo ""
            ;;
    esac
}

# 安装单个 skill
install_skill() {
    local skill_name="$1"
    local source_path="$SKILLS_DIR/$skill_name"
    local target_path="$2"
    
    if [ ! -d "$source_path" ]; then
        echo -e "${RED}错误: Skill '$skill_name' 不存在${NC}"
        return 1
    fi
    
    echo "安装: $skill_name"
    
    # 创建目标目录
    mkdir -p "$target_path"
    
    # 复制 skill
    if [ -d "$target_path/$skill_name" ]; then
        echo -e "${YELLOW}  已存在，覆盖中...${NC}"
        rm -rf "$target_path/$skill_name"
    fi
    
    cp -r "$source_path" "$target_path/"
    echo -e "${GREEN}  ✓ 安装完成${NC}"
}

# 主程序
main() {
    # 询问目标
    echo "选择安装目标:"
    echo "  1) Claude Code"
    echo "  2) Kimi Code CLI"
    echo "  3) 项目级安装 (./.claude/skills/)"
    echo ""
    read -p "请输入选项 [1-3]: " choice
    
    case "$choice" in
        1)
            TARGET="claude"
            ;;
        2)
            TARGET="kimi"
            ;;
        3)
            TARGET="project"
            ;;
        *)
            echo -e "${RED}无效选项${NC}"
            exit 1
            ;;
    esac
    
    # 确定安装路径
    if [ "$TARGET" = "project" ]; then
        INSTALL_PATH="./.claude/skills"
        mkdir -p "$INSTALL_PATH"
    else
        INSTALL_PATH=$(get_install_path "$TARGET")
        if [ -z "$INSTALL_PATH" ]; then
            read -p "请输入安装路径: " INSTALL_PATH
        fi
    fi
    
    echo ""
    echo "安装路径: $INSTALL_PATH"
    echo ""
    
    # 安装所有 skills
    echo "发现以下 skills:"
    for skill in "$SKILLS_DIR"/*/; do
        if [ -d "$skill" ]; then
            skill_name=$(basename "$skill")
            install_skill "$skill_name" "$INSTALL_PATH"
        fi
    done
    
    echo ""
    echo "========================================"
    echo -e "${GREEN}安装完成！${NC}"
    echo "========================================"
    echo ""
    
    if [ "$TARGET" = "project" ]; then
        echo "提示: 记得将 .claude/skills/ 提交到 git:"
        echo "  git add .claude/skills/"
        echo "  git commit -m '添加 skills'"
    fi
}

# 运行
main
