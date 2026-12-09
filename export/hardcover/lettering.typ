#import "/export/book-style.typ": balance, cream, cream-dim, gold, display-font, sans-font
#let meta = yaml("/export/metadata.yaml")
#let copy = yaml("/work/publishing/paperback-v1.0.0.yaml").back
#set page(width: 349mm, height: 246mm, margin: 0pt, fill: none)
#set text(font: display-font, fill: cream, hyphenate: false, number-type: "lining")
#set par(justify: false, first-line-indent: 0em)
#let area(x, y, w, content) = place(top + left, dx: x * 1mm, dy: y * 1mm, block(width: w * 1mm, content))
#area(191, 41, 142, { set align(center); set par(leading: 0.3em); text(size: 38.8pt, weight: 600, tracking: 0.005em, meta.title.split(" ").join(linebreak())) })
#area(197, 76, 130, { set align(center); set par(leading: 0.64em); text(size: 11.2pt, style: "italic", fill: cream-dim, balance(meta.subtitle)) })
#area(191, 219, 142, { set align(center); text(font: sans-font, size: 7.6pt, weight: 500, fill: gold, tracking: 0.22em, upper(meta.author)) })
#area(30, 39, 114, { set par(leading: 0.34em); text(size: 20.3pt, weight: 600, copy.headline) })
#area(30, 83, 114, { set text(size: 10.2pt, fill: cream-dim); set par(leading: 0.62em, spacing: 1.05em); for p in copy.paragraphs { par(p) } })
#area(30, 159, 114, { set par(leading: 0.45em); text(size: 13.2pt, style: "italic", copy.closing) })
#area(30, 207, 63, { set text(font: sans-font, size: 6.3pt, fill: cream-dim); set par(leading: 0.6em); text(tracking: 0.12em, upper(meta.publisher)); par(meta.website) })
#place(top + left, dx: 167mm, dy: 15mm, box(width: 15mm, height: 216mm, {
  place(top + center, dy: 28mm, rotate(90deg, reflow: true, text(size: 13.5pt, weight: 600, meta.title)))
  place(bottom + center, dy: -28mm, rotate(90deg, reflow: true, text(font: sans-font, size: 7pt, fill: gold, tracking: 0.12em, upper(meta.author))))
}))
