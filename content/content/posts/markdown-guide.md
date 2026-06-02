---
title: "Markdown 写作指南"
date: 2026-05-26
draft: false
tags: [markdown, 写作]
categories: [tech]
description: "Obsidian 中常用的 Markdown 语法速查"
---

## 标题

使用 `#` 号标记标题，从一级到六级：

```markdown
# 一级标题
## 二级标题
### 三级标题
```

## 文本样式

- **粗体** `**粗体**`
- *斜体* `*斜体*`
- ~~删除线~~ `~~删除线~~`
- `行内代码` `` `行内代码` ``

## 链接和图片

```markdown
[链接文字](https://example.com)
```

## 列表

无序列表：

- 项目一
- 项目二
  - 子项目

有序列表：

1. 第一步
2. 第二步
3. 第三步

## 引用

> 这是一段引用文字。
> 可以多行。

## 代码块

````markdown
```python
def hello():
    print("Hello, World!")
```
````

## 表格

| 功能 | 语法 |
|------|------|
| 粗体 | `**text**` |
| 斜体 | `*text*` |
| 代码 | `` `code` `` |

以上就是 Obsidian 中常用的 Markdown 格式，配合 Hugo 可以生成漂亮的网页。

## 提示框

使用短代码可以创建美观的提示框：

{{< tip >}}
这是一个**提示**，用于分享有用的技巧。
{{< /tip >}}

{{< info >}}
这是一个**信息**框，用于补充说明。
{{< /info >}}

{{< warning >}}
这是一个**警告**，提醒需要注意的事项。
{{< /warning >}}

{{< danger >}}
这是一个**危险**警告，表示重要或紧急的信息。
{{< /danger >}}