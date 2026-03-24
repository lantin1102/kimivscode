# Claude Code Skills Marketplace

个人 Claude Code Skills 仓库，可通过 `/plugin` 命令安装。

## 安装方法

### 1. 添加 Marketplace

在 Claude Code 中执行：

```bash
/plugin marketplace add github:your-username/claude-skills
```

或本地路径：

```bash
/plugin marketplace add /path/to/claude-skills
```

### 2. 查看可用 Skills

```bash
/plugin list
```

### 3. 安装 Skill

```bash
/plugin install gitignore-generator
```

## 手动安装

如果不使用 marketplace，也可以手动复制：

```bash
# 复制到 Claude Code 用户目录
cp -r skills/gitignore-generator ~/.claude/skills/

# 或在项目目录
mkdir -p .claude/skills
cp -r skills/gitignore-generator .claude/skills/
```

## 仓库结构

```
claude-skills/
├── .claude-plugin/
│   └── marketplace.json      # Claude Code  marketplace 配置
├── skills/
│   └── gitignore-generator/
│       ├── SKILL.md          # Skill 定义
│       └── references/       # 参考文件
└── README.md
```

## 添加新 Skill

1. 在 `skills/` 下创建新目录
2. 按照 Claude Code skill 规范创建 `SKILL.md`
3. 在 `.claude-plugin/marketplace.json` 中添加配置
4. 提交并推送

## 参考

- [Claude Code Skills 文档](https://docs.anthropic.com/en/docs/claude-code/skills)
- [Claude Code Marketplace](https://github.com/anthropics/claude-code/discussions/categories/skills-marketplace)
