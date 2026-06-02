---
title: "Obsidian + Git 写作工作流完全指南"
date: 2026-05-27
draft: false
categories: ["tech"]
tags: ["obsidian", "git", "hugo", "教程"]
description: "从零开始掌握 Obsidian 写作、Git 版本控制、Hugo 自动发布的全流程"
---

## 为什么选择这个组合

Obsidian 负责写作体验，Git 负责版本控制，Hugo 负责生成静态站点。三者各司其职，配合起来非常流畅。

整个流程：在 Obsidian 里写 Markdown → Git 提交 → 推送到 GitHub → GitHub Actions 自动构建 → 部署上线。全程不需要离开编辑器。

## Obsidian 写作技巧

### Markdown 基础

Obsidian 原生支持 Markdown，常用的语法：

| 功能 | 语法 | 效果 |
|------|------|------|
| 标题 | `# ## ###` | 一级到六级标题 |
| 粗体 | `**文字**` | **文字** |
| 斜体 | `*文字*` | *文字* |
| 代码 | `` `code` `` | `code` |
| 链接 | `[文字](url)` | 超链接 |

### 代码块

支持语法高亮：

```python
def hello():
    print("Hello from Obsidian!")
```

```bash
git add .
git commit -m "新文章"
git push origin main
```

### 双向链接

Obsidian 的核心功能。用 `[[文章名]]` 可以链接到仓库里的其他笔记，构建知识网络。

比如链接到 `[[hello-world]]` 或 `[[markdown-guide]]`。

> 注意：双向链接在 Obsidian 内有效，但发布到 Hugo 时需要额外配置才能正确渲染，通常建议在博客中使用标准的 Markdown 链接。

## Git 工作流

### 日常提交流程

```bash
# 写完文章
git add content/posts/
git commit -m "feat: 添加新文章"
git push origin main
```

### 提交信息规范

推荐使用 [Conventional Commits](https://www.conventionalcommits.org/) 格式：

- `feat: 新文章标题` – 新增内容
- `fix: 修复错别字` – 修正错误
- `style: 调整排版` – 格式调整
- `chore: 更新配置` – 杂项

### 查看历史

```bash
git log --oneline -10
```

每次提交都是一次快照，可以随时回退到之前的版本。写长文章时这个功能特别有用。

## Hugo 本地预览

在项目根目录运行：

```bash
hugo server -D
```

浏览器打开 `http://localhost:1313` 就能实时看到效果。保存文件后自动刷新。

## 自动化部署

本项目配置了 GitHub Actions，push 到 `main` 分支后自动：

1. 检出代码（含子模块）
2. 安装 Hugo
3. 构建站点
4. 部署到 GitHub Pages

整个过程大约 1-2 分钟，不用手动操作。

## 总结

| 步骤 | 工具 | 耗时 |
|------|------|------|
| 写作 | Obsidian | 随心 |
| 提交 | Git | 10 秒 |
| 构建 | Hugo | 5 秒 |
| 部署 | GitHub Actions | 1-2 分钟 |

写完即发布，这就是这个博客的日常节奏。