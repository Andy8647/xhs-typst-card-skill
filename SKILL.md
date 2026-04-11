---
name: xhs-typst-cards
description: Generate Xiaohongshu (小红书) carousel image posts using Typst with Catppuccin Mocha theme
version: 0.1.0
author: Andy8647
tags: [xiaohongshu, typst, catppuccin, social-media, chinese, content-creation]
---

# XHS Typst Card Generator

Generate professional Xiaohongshu (小红书) carousel image posts using Typst typesetting with the Catppuccin Mocha color scheme.

## When to Use

Activate this skill when the user wants to:
- Create a Xiaohongshu / 小红书 / XHS / RedNote post
- Generate carousel card images for Chinese social media
- Make Catppuccin-themed infographic slides
- Turn an article or idea into visual card images

Trigger phrases: "发小红书", "写个小红书帖子", "XHS post", "小红书卡片", "做几张图"

## Prerequisites

- **Typst** — `brew install typst` (macOS) or see https://github.com/typst/typst
- **CJK Font** — PingFang SC (macOS), Microsoft YaHei (Windows), or Noto Sans CJK SC (Linux: `sudo apt install fonts-noto-cjk`)
- **Mono Font** — Maple Mono NF, Cascadia Code, JetBrains Mono, Fira Code, Menlo, or Consolas (uses first available)

## Workflow

### Step 1: Plan Content

Based on user's topic, plan 6–9 slides:

| Slide | Purpose |
|-------|---------|
| 1 | Cover — catchy title + subtitle + @username |
| 2–N-1 | Core content — cases, data, comparisons, insights |
| N | CTA — tool/link, audience, call to action |

Write all content in Chinese. Style: direct, data-driven, no fluff.

### Step 2: Write Body Text

Write a casual Chinese body text (NOT a repeat of slide content). Include hashtags. Avoid AI-sounding language — write like a real person talking.

Save to `xhs_post.md`.

### Step 2.5: Ask Theme Preference

Ask the user which Catppuccin flavor they prefer (show all four):

| Flavor | Style | Background |
|--------|-------|------------|
| **Mocha** | Dark (default) | `#1e1e2e` |
| **Macchiato** | Dark, slightly lighter | `#24273a` |
| **Frappé** | Dark, muted | `#303446` |
| **Latte** | Light | `#eff1f5` |

Preview: https://catppuccin.com/palette/

If user has no preference, default to **Mocha**.

### Step 3: Generate Typst Cards

Import the chosen palette + shared components:

```typst
#import "catppuccin-mocha.typ": *    // ← swap this line to change theme
#import "xhs-components.typ": *
#show: xhs-page-setup
```

All four palette files are in `template/`. Key specs:

**Page dimensions (3:4 ratio):**
```
width: 1080pt * 0.5 = 540pt
height: 1440pt * 0.5 = 720pt
```

**Compile command:**
```bash
typst compile post.typ "page_{n}.png" --ppi 288
```

This produces 2160×2880px images (4x the logical size), crisp on mobile.

### Step 4: Preview & Iterate

Show generated images to the user. Iterate on content, layout, or styling.

### Step 5: Deliver

Open the output directory for the user. The user publishes manually on the XHS app.

**Do NOT use xhs-cli or any API to publish.** API-posted content gets shadow-banned by XHS risk control.

## Template Reference

### Catppuccin Mocha Palette

```
base: #1e1e2e     mantle: #181825    surface0: #313244
surface1: #45475a  surface2: #585b70  overlay0: #6c7086
subtext0: #a6adc8  subtext1: #bac2de  text: #cdd6f4
lavender: #b4befe  blue: #89b4fa      sapphire: #74c7ec
teal: #94e2d5      green: #a6e3a1     yellow: #f9e2af
peach: #fab387     red: #f38ba8       mauve: #cba6f7
pink: #f5c2e7      flamingo: #f2cdcd  rosewater: #f5e0dc
```

### Typography

- Body: PingFang SC / Microsoft YaHei / Noto Sans CJK SC (fallback chain), 13pt
- Mono/code: Maple Mono NF / Cascadia Code / JetBrains Mono / Fira Code (fallback chain), 11pt
- Section headers: 17pt bold, fill: mauve
- Minimum readable size: 11pt (for mobile viewing)

### Component Patterns

**Section header** (mauve left border):
```typst
#block(inset: (left: 10pt, y: 4pt), stroke: (left: 3.5pt + mauve))[
  #text(size: 17pt, weight: "bold", fill: mauve)[Title Here]
]
```

**Highlighted inline text** (yellow):
```typst
#box(fill: yellow.transparentize(75%), inset: (x: 4pt, y: 2pt), radius: 3pt, baseline: 2pt)[
  #text(fill: yellow, weight: "bold")[important text]
]
```

**Code block** (mantle bg, green text):
```typst
#block(width: 100%, fill: mantle, stroke: 1pt + surface1, inset: 14pt, radius: 8pt)[
  #text(font: "Maple Mono NF", size: 11pt, fill: green)[code content]
]
```

**Info card** (surface0 bg):
```typst
#block(fill: surface0, inset: (x: 12pt, y: 8pt), radius: 8pt, width: 100%)[content]
```

**Success block** (green tint):
```typst
#block(fill: green.transparentize(90%), stroke: 1pt + green.transparentize(70%),
  inset: 12pt, radius: 8pt, width: 100%)[content]
```

**Error/warning block** (red tint):
```typst
#block(fill: red.transparentize(90%), stroke: 1pt + red.transparentize(70%),
  inset: 12pt, radius: 8pt, width: 100%)[content]
```

**Stat card** (big number + label):
```typst
#block(fill: surface0, inset: (x: 12pt, y: 10pt), radius: 8pt, width: 100%)[
  #align(center)[
    #text(size: 24pt, weight: "bold", fill: red)[39%]
    #v(-6pt)
    #text(size: 10pt, fill: subtext0)[description]
  ]
]
```

**Username tag** (mauve pill):
```typst
#box(fill: mauve.transparentize(80%), inset: (x: 8pt, y: 4pt), radius: 12pt)[
  #text(fill: mauve, size: 10pt, weight: "bold")[\@username]
]
```

**Cover page** (centered vertically):
```typst
#align(center + horizon)[
  #text(size: 32pt, weight: "bold", fill: text-color)[Title Line 1]
  #v(-2pt)
  #text(size: 34pt, weight: "bold", fill: red)[Accent Line]
  #v(20pt)
  #text(size: 13pt, fill: overlay0)[Subtitle]
]
```

**Bullet list item:**
```typst
#grid(columns: (16pt, 1fr), text(fill: mauve, weight: "bold")[•], [content])
```

### Important Notes

- Use `\@` to escape `@` in Typst (it parses as label reference otherwise)
- Maximum 9 images per XHS post
- Keep text large — 13pt body minimum for mobile readability
- Cover page uses `align(center + horizon)` for vertical centering
- Use `baseline: 2pt` on inline highlight boxes to fix vertical alignment
- Compile at `--ppi 288` for 2x resolution
