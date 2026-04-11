// ─── Pick your flavor ───
// Swap this ONE line to change the entire theme:
#import "catppuccin-mocha.typ": *
// #import "catppuccin-latte.typ": *
// #import "catppuccin-frappe.typ": *
// #import "catppuccin-macchiato.typ": *

#import "xhs-components.typ": *

// ─── Apply page setup ───
#show: xhs-page-setup

// ═══════════════════════════════════════
// Page 1: Cover
// ═══════════════════════════════════════
#align(center + horizon)[
  #text(size: 32pt, weight: "bold", fill: text-color)[Your Title Here]
  #v(-2pt)
  #text(size: 34pt, weight: "bold", fill: red)["Accent Line"]
  #v(20pt)
  #text(size: 13pt, fill: overlay0)[Subtitle]
  #v(28pt)
  #tag[\@yourname]
]

// ═══════════════════════════════════════
// Page 2: Content
// ═══════════════════════════════════════
#pagebreak()

#section[Section Title]

This is body text with a #hl[highlighted] keyword.

#code-block[pip install your-tool]

#bullet[First point]
#v(3pt)
#bullet[Second point with #hl[emphasis]]

#v(8pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  stat-card[42%][some metric],
  stat-card[100][another metric],
)

#v(8pt)
#error-block[
  #text(weight: "bold", fill: red)[❌ Bad approach]
  #v(2pt)
  Explanation here
]

#v(6pt)
#success-block[
  #text(weight: "bold", fill: green)[✅ Good approach]
  #v(2pt)
  Explanation here
]

#v(6pt)
#callout-block[*Note:* This is a callout]
