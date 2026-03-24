# Skill Repository

个人 Claude Code / Kimi Code CLI 技能仓库

## 技能列表

| Skill | 描述 | 类型 |
|-------|------|------|
| [gitignore-generator](./skills/gitignore-generator) | 智能生成 .gitignore 文件，支持多种项目类型 | 代码工具 |

## 快速安装

### 方法一：一键安装（推荐）

```bash
# 克隆仓库
git clone https://github.com/your-username/skill-repository.git

# 安装所有 skills
./install.sh
```

### 方法二：手动安装

#### Claude Code 用户
```bash
# 复制到 Claude Code 目录
cp -r skills/gitignore-generator ~/.claude/skills/
```

#### Kimi Code CLI 用户
```bash
# 复制到 Kimi 目录
cp -r skills/gitignore-generator ~/.config/agents/skills/
# 或
cp -r skills/gitignore-generator ~/.kimi/skills/
```

### 方法三：项目级安装（团队协作）

```bash
# 在项目根目录创建 .claude/skills/
mkdir -p .claude/skills

# 复制 skill
cp -r skills/gitignore-generator .claude/skills/

# 提交到 git
git add .claude/skills/
git commit -m "添加 gitignore-generator skill"
```

## 目录结构

```
skill-repository/
├── skills/                    # 所有 skill
│   └── gitignore-generator/
│       ├── SKILL.md          # 技能定义
│       └── references/       # 参考文件
├── install.sh                # 安装脚本
└── README.md                 # 本文件
```

## 添加新 Skill

1. 在 `skills/` 下创建新目录
2. 按照规范创建 `SKILL.md`
3. 更新本 README

## 规范参考

- [Claude Code Skills 文档](https://docs.anthropic.com/en/docs/claude-code/skills)
- [Kimi Code CLI 文档](https://github.com/MoonshotAI/kimi-cli)
