// ─── Catppuccin Macchiato Palette (Dark Theme) ───
#let base = rgb("#24273a")
#let mantle = rgb("#1e2030")
#let crust = rgb("#181926")
#let surface0 = rgb("#363a4f")
#let surface1 = rgb("#494d64")
#let surface2 = rgb("#5b6078")
#let overlay0 = rgb("#6e738d")
#let overlay1 = rgb("#8087a2")
#let subtext0 = rgb("#a5adcb")
#let subtext1 = rgb("#b8c0e0")
#let text-color = rgb("#cad3f5")
#let lavender = rgb("#b7bdf8")
#let blue = rgb("#8aadf4")
#let sapphire = rgb("#7dc4e4")
#let sky = rgb("#91d7e3")
#let teal = rgb("#8bd5ca")
#let green = rgb("#a6da95")
#let yellow = rgb("#eed49f")
#let peach = rgb("#f5a97f")
#let maroon = rgb("#ee99a0")
#let red = rgb("#ed8796")
#let mauve = rgb("#c6a0f6")
#let pink = rgb("#f5bde6")
#let flamingo = rgb("#f0c6c6")
#let rosewater = rgb("#f4dbd6")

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

