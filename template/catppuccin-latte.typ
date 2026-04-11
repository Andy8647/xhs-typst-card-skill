// ─── Catppuccin Latte Palette (Light Theme) ───
#let base = rgb("#eff1f5")
#let mantle = rgb("#e6e9ef")
#let crust = rgb("#dce0e8")
#let surface0 = rgb("#ccd0da")
#let surface1 = rgb("#bcc0cc")
#let surface2 = rgb("#acb0be")
#let overlay0 = rgb("#9ca0b0")
#let overlay1 = rgb("#8c8fa1")
#let subtext0 = rgb("#6c6f85")
#let subtext1 = rgb("#5c5f77")
#let text-color = rgb("#4c4f69")
#let lavender = rgb("#7287fd")
#let blue = rgb("#1e66f5")
#let sapphire = rgb("#209fb5")
#let sky = rgb("#04a5e5")
#let teal = rgb("#179299")
#let green = rgb("#40a02b")
#let yellow = rgb("#df8e1d")
#let peach = rgb("#fe640b")
#let maroon = rgb("#e64553")
#let red = rgb("#d20f39")
#let mauve = rgb("#8839ef")
#let pink = rgb("#ea76cb")
#let flamingo = rgb("#dd7878")
#let rosewater = rgb("#dc8a78")

// ─── Page Setup (3:4 ratio for XHS) ───
#set page(
  width: 540pt,
  height: 720pt,
  margin: (x: 32pt, top: 36pt, bottom: 36pt),
  fill: base,
)

// Font fallback: macOS → Windows → Linux
#set text(
  font: ("PingFang SC", "Microsoft YaHei", "Noto Sans CJK SC", "Noto Sans SC"),
  size: 13pt,
  fill: text-color,
  lang: "zh",
)

#set par(leading: 1em, justify: true)

// ─── Reusable Components ───

#let mono-fonts = ("Maple Mono NF", "Cascadia Code", "JetBrains Mono", "Fira Code", "Menlo", "Consolas")
#let mono(body) = text(font: mono-fonts, body)

#let section(title) = {
  v(6pt)
  block(inset: (left: 10pt, y: 4pt), stroke: (left: 3.5pt + mauve))[
    #text(size: 17pt, weight: "bold", fill: mauve)[#title]
  ]
  v(6pt)
}

#let hl(body) = box(fill: yellow.transparentize(75%), inset: (x: 4pt, y: 2pt), radius: 3pt, baseline: 2pt)[#text(fill: yellow, weight: "bold")[#body]]

#let tag(body) = box(fill: mauve.transparentize(80%), inset: (x: 8pt, y: 4pt), radius: 12pt)[#text(fill: mauve, size: 10pt, weight: "bold")[#body]]

#let code-block(body) = block(width: 100%, fill: mantle, stroke: 1pt + surface1, inset: 14pt, radius: 8pt)[#text(font: mono-fonts, size: 11pt, fill: green)[#body]]

#let bullet(body) = grid(columns: (16pt, 1fr), text(fill: mauve, weight: "bold")[•], body)

#let stat-card(number, label) = block(fill: surface0, inset: (x: 12pt, y: 10pt), radius: 8pt, width: 100%)[#align(center)[#text(size: 24pt, weight: "bold", fill: red)[#number]#v(-6pt)#text(size: 10pt, fill: subtext0)[#label]]]

#let info-card(body) = block(fill: surface0, inset: (x: 12pt, y: 8pt), radius: 8pt, width: 100%)[#body]

#let success-block(body) = block(fill: green.transparentize(90%), stroke: 1pt + green.transparentize(70%), inset: 12pt, radius: 8pt, width: 100%)[#body]

#let error-block(body) = block(fill: red.transparentize(90%), stroke: 1pt + red.transparentize(70%), inset: 12pt, radius: 8pt, width: 100%)[#body]

#let callout-block(body) = block(fill: yellow.transparentize(85%), inset: 12pt, radius: 8pt, width: 100%)[#text(size: 12pt, fill: yellow)[#body]]

// ─── Your slides below ───

