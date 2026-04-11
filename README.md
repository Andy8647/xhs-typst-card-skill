# xhs-typst-cards

Claude Code skill for generating Xiaohongshu (小红书) carousel image posts using Typst with Catppuccin Mocha theme.

## What it does

Turns any topic into a set of beautifully formatted card images ready for Xiaohongshu:

1. Plans slide content based on your topic
2. Writes casual Chinese body text
3. Generates Typst source with Catppuccin Mocha styling
4. Compiles to high-res PNG images (2160×2880px)

## Preview

Dark theme, clean typography, developer-friendly aesthetic:

- **Background**: Catppuccin Mocha base (`#1e1e2e`)
- **Body font**: PingFang SC / Microsoft YaHei / Noto Sans CJK SC, 13pt
- **Mono font**: Maple Mono NF / Cascadia Code / JetBrains Mono, 11pt
- **Accent colors**: Mauve headers, yellow highlights, green code blocks

## Prerequisites

```bash
# macOS
brew install typst font-maple-mono-nf-cn

# Windows
winget install typst

# Linux
cargo install typst-cli
# Also install CJK fonts: sudo apt install fonts-noto-cjk
```

CJK font fallback: PingFang SC (macOS) → Microsoft YaHei (Windows) → Noto Sans CJK SC (Linux).
Mono font fallback: Maple Mono NF → Cascadia Code → JetBrains Mono → Fira Code → Menlo → Consolas.

## Install as Claude Code Skill

```bash
# Using Skills CLI (recommended)
npx skills add Andy8647/xhs-typst-card-skill

# Or manually
mkdir -p .claude/skills
git clone https://github.com/Andy8647/xhs-typst-card-skill.git .claude/skills/xhs-typst-cards
```

## Usage

In Claude Code:

```
> 帮我做一个关于 Rust vs Go 的小红书帖子
> 写个 XHS 帖子介绍 Docker 入门
> 把这篇文章转成小红书卡片
```

## Template

The Catppuccin Mocha template is in `template/catppuccin-mocha.typ`. Components included:

| Component | Description |
|-----------|-------------|
| `section[title]` | Mauve left-border section header |
| `hl[text]` | Yellow inline highlight |
| `code-block[code]` | Dark code block with green text |
| `stat-card[number][label]` | Big number stat display |
| `bullet[text]` | Mauve bullet point |
| `info-card[content]` | Surface0 background card |
| `success-block[content]` | Green-tinted success box |
| `error-block[content]` | Red-tinted error/warning box |
| `callout-block[content]` | Yellow-tinted callout |
| `tag[name]` | Mauve pill tag |

## Why Typst?

- **Lightweight** — single binary, no LaTeX/browser dependencies
- **Fast** — compiles in milliseconds
- **CLI-native** — `typst compile file.typ "page_{n}.png" --ppi 288`
- **Programmable** — variables, functions, loops for consistent styling
- **CJK support** — first-class Chinese/Japanese/Korean text handling

## License

MIT
