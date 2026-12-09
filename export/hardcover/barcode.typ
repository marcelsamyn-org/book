#import "/export/book-style.typ": sans-font
#set page(width: 349mm, height: 246mm, margin: 0pt, fill: none)
#let paper = cmyk(0%, 0%, 0%, 0%)
#let ink = cmyk(0%, 0%, 0%, 100%)
#let symbol = json(sys.inputs.modules)
#set text(font: sans-font, size: 7pt, fill: ink, number-type: "lining")
#place(top + left, dx: 106mm, dy: 191mm, box(width: 45mm, height: 32mm, fill: paper, {
  place(top + center, dy: 1.5mm, [ISBN #sys.inputs.isbn])
  for bar in symbol.bars {
    place(top + left, dx: 3mm + 39mm * bar.x / symbol.width, dy: 5mm, rect(
      width: 39mm * bar.width / symbol.width,
      height: 22mm * bar.height / symbol.height,
      fill: ink,
      stroke: none,
    ))
  }
  place(top + center, dy: 27.5mm, text(tracking: 0.15em, sys.inputs.digits))
}))
