// ─── XHS Card Components ───
// Import a palette file before this, e.g.:
//   #import "catppuccin-mocha.typ": *

// ─── Page Setup (3:4 ratio for XHS) ───
#let xhs-page-setup(body) = {
  set page(
    width: 540pt,
    height: 720pt,
    margin: (x: 32pt, top: 36pt, bottom: 36pt),
    fill: base,
  )
  // Font fallback: macOS → Windows → Linux
  set text(
    font: ("PingFang SC", "Microsoft YaHei", "Noto Sans CJK SC", "Noto Sans SC"),
    size: 13pt,
    fill: text-color,
    lang: "zh",
  )
  set par(leading: 1em, justify: true)
  body
}

// ─── Mono font chain ───
#let mono-fonts = ("Maple Mono NF", "Cascadia Code", "JetBrains Mono", "Fira Code", "Menlo", "Consolas")

// Monospace inline text
#let mono(body) = text(font: mono-fonts, body)

// Section header with accent left border
#let section(title) = {
  v(6pt)
  block(
    inset: (left: 10pt, y: 4pt),
    stroke: (left: 3.5pt + mauve),
  )[
    #text(size: 17pt, weight: "bold", fill: mauve)[#title]
  ]
  v(6pt)
}

// Inline highlight
#let hl(body) = {
  box(
    fill: yellow.transparentize(75%),
    inset: (x: 4pt, y: 2pt),
    radius: 3pt,
    baseline: 2pt,
  )[#text(fill: yellow, weight: "bold")[#body]]
}

// Username tag pill
#let tag(body) = {
  box(
    fill: mauve.transparentize(80%),
    inset: (x: 8pt, y: 4pt),
    radius: 12pt,
  )[#text(fill: mauve, size: 10pt, weight: "bold")[#body]]
}

// Code block
#let code-block(body) = {
  block(
    width: 100%,
    fill: mantle,
    stroke: 1pt + surface1,
    inset: 14pt,
    radius: 8pt,
  )[#text(font: mono-fonts, size: 11pt, fill: green)[#body]]
}

// Bullet list item
#let bullet(body) = {
  grid(
    columns: (16pt, 1fr),
    text(fill: mauve, weight: "bold")[•],
    body,
  )
}

// Stat card (big number + label)
#let stat-card(number, label) = {
  block(
    fill: surface0,
    inset: (x: 12pt, y: 10pt),
    radius: 8pt,
    width: 100%,
  )[
    #align(center)[
      #text(size: 24pt, weight: "bold", fill: red)[#number]
      #v(-6pt)
      #text(size: 10pt, fill: subtext0)[#label]
    ]
  ]
}

// Info card
#let info-card(body) = {
  block(fill: surface0, inset: (x: 12pt, y: 8pt), radius: 8pt, width: 100%)[#body]
}

// Success block
#let success-block(body) = {
  block(
    fill: green.transparentize(90%),
    stroke: 1pt + green.transparentize(70%),
    inset: 12pt, radius: 8pt, width: 100%,
  )[#body]
}

// Error/warning block
#let error-block(body) = {
  block(
    fill: red.transparentize(90%),
    stroke: 1pt + red.transparentize(70%),
    inset: 12pt, radius: 8pt, width: 100%,
  )[#body]
}

// Callout block
#let callout-block(body) = {
  block(
    fill: yellow.transparentize(85%),
    inset: 12pt, radius: 8pt, width: 100%,
  )[#text(size: 12pt, fill: yellow)[#body]]
}
