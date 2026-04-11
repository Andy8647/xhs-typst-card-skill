// ─── Catppuccin Mocha Palette (Dark Theme) ───
#let base = rgb("#1e1e2e")
#let mantle = rgb("#181825")
#let crust = rgb("#11111b")
#let surface0 = rgb("#313244")
#let surface1 = rgb("#45475a")
#let surface2 = rgb("#585b70")
#let overlay0 = rgb("#6c7086")
#let overlay1 = rgb("#7f849c")
#let subtext0 = rgb("#a6adc8")
#let subtext1 = rgb("#bac2de")
#let text-color = rgb("#cdd6f4")
#let lavender = rgb("#b4befe")
#let blue = rgb("#89b4fa")
#let sapphire = rgb("#74c7ec")
#let sky = rgb("#89dceb")
#let teal = rgb("#94e2d5")
#let green = rgb("#a6e3a1")
#let yellow = rgb("#f9e2af")
#let peach = rgb("#fab387")
#let maroon = rgb("#eba0ac")
#let red = rgb("#f38ba8")
#let mauve = rgb("#cba6f7")
#let pink = rgb("#f5c2e7")
#let flamingo = rgb("#f2cdcd")
#let rosewater = rgb("#f5e0dc")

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

