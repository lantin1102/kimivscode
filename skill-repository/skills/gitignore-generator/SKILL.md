---
name: gitignore-generator
description: Generate .gitignore files for various project types. Use when the user needs to create a .gitignore file for their project. The skill intelligently determines the project type from (1) user's explicit request, (2) analyzing project files, or (3) falling back to a universal template. Supports Python, Node.js, Java, Go, Rust, HTML/CSS, and general development scenarios.
---

# Gitignore Generator

Generate `.gitignore` files by detecting project type or using explicit user input.

## Decision Flow

```
用户请求生成 gitignore
     ↓
1. 用户是否指定了项目类型？
     ↓ 是
   加载对应模板 + universal
     ↓
   完成
     ↓ 否
2. 能否从项目文件分析出类型？
     ↓ 能
   加载检测到的模板 + universal
     ↓
   告知用户检测到的类型
     ↓ 不能
3. 使用 universal 通用模板
```

## Step 1: 检测用户明确请求

| 用户表述 | 匹配模板 |
|---------|---------|
| "Python" / "Django" / "Flask" | `python` |
| "Node" / "React" / "Vue" / "前端"（有构建工具） | `node` |
| "Java" / "Spring" / "Maven" | `java` |
| "Go" / "Golang" | `go` |
| "Rust" / "Cargo" | `rust` |
| "HTML" / "CSS" / "静态网站"（无构建工具） | `html` |
| "通用" / 未指定 | `universal` |

## Step 2: 分析项目文件

| 检测文件 | 项目类型 |
|---------|---------|
| `requirements.txt`, `pyproject.toml`, `*.py` | Python |
| `package.json`, `node_modules/` | Node.js |
| `pom.xml`, `build.gradle`, `*.java` | Java |
| `go.mod`, `*.go` | Go |
| `Cargo.toml`, `*.rs` | Rust |
| `composer.json`, `*.php` | PHP |
| `*.html`, `*.css`, `*.scss`（无 package.json） | HTML/CSS |

## Step 3: 通用模板

无法检测时使用 `universal` 模板。

## Reference Files

- [references/python.gitignore](references/python.gitignore) - Python
- [references/node.gitignore](references/node.gitignore) - Node.js
- [references/java.gitignore](references/java.gitignore) - Java
- [references/go.gitignore](references/go.gitignore) - Go
- [references/rust.gitignore](references/rust.gitignore) - Rust
- [references/php.gitignore](references/php.gitignore) - PHP
- [references/html.gitignore](references/html.gitignore) - HTML/CSS/静态网站
- [references/universal.gitignore](references/universal.gitignore) - 通用规则

## Best Practices

1. **始终包含 universal** - 编辑器、OS文件、日志
2. **去重合并** - 删除重复规则
3. **告知用户** - 说明使用的模板
4. **询问确认** - 自动检测时询问用户

## Output Format

```
# <Project Type>
<template content>

# Universal
<universal content>
```
