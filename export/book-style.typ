// Sacred Struggle, PDF design.
// template.typ (the pandoc template) and cover.typ import this file. The
// exhibit functions at the bottom are called from the raw Typst blocks that
// export/components.ts writes for each manuscript component.

// The print interior (`--input print=true`) is printed black and white, and
// IngramSpark wants every color and image in it converted to grayscale.
#let print = sys.inputs.at("print", default: "false") == "true"
#let hardcover = sys.inputs.at("binding", default: "paperback") == "hardcover"
#let tone(color) = if print { luma(color) } else { color }
#let text-color(color) = if print { black } else { color }

// ── Palette (taken from the cover) and fonts ────────────────
#let ink = text-color(rgb("#2a2520"))
#let muted = text-color(rgb("#776d62"))
#let navy = text-color(rgb("#1c2540"))
#let deep = tone(rgb("#131a2f"))
#let night = tone(rgb("#0a1020"))
#let gold = text-color(rgb("#c9a574"))
#let gold-ink = text-color(rgb("#94744a"))
#let cream = tone(rgb("#f0e6d0"))
#let cream-dim = tone(rgb("#d9c8a3"))
#let wash = tone(rgb("#f8f4ed"))
#let hairline = tone(rgb("#e3d9c9"))

#let text-font = ("Literata 12pt",)
#let display-font = ("Lora",)
#let sans-font = ("IBM Plex Sans",)
#let mono-font = ("IBM Plex Mono",)

#let part-pattern = regex("^Part (\d+):\s*(.+)$")
#let number-words = ("One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine")

// ── Helpers ─────────────────────────────────────────────────

/// Flattens content to a string, for matching heading titles and PDF metadata.
#let plain(it) = {
  if it == none { "" } else if type(it) == str { it } else if it.has("text") { it.text } else if it.has("children") {
    it.children.map(plain).sum(default: "")
  } else if it.has("body") { plain(it.body) } else if it.func() == smartquote {
    if it.double { "”" } else { "’" }
  } else if it == [ ] { " " } else { "" }
}

#let eyebrow(body, fill: gold-ink, size: 6.4pt) = text(
  font: mono-font,
  size: size,
  tracking: 0.14em,
  fill: fill,
  number-type: "lining",
  upper(body),
)

#let rule(length: 2.4em, paint: gold) = line(length: length, stroke: 0.6pt + paint)

#let part-number(heading) = {
  let found = plain(heading.body).match(part-pattern)
  if found == none { none } else { number-words.at(int(found.captures.first()) - 1) }
}

#let part-title(heading) = {
  let title = plain(heading.body)
  let found = title.match(part-pattern)
  if found == none { title } else { found.captures.last() }
}

/// Breaks a phrase into two lines of similar length.
#let balance(phrase) = {
  let words = phrase.split(" ")
  if words.len() < 4 { return phrase }
  let split = range(1, words.len())
    .sorted(key: i => calc.abs(words.slice(0, i).join(" ").len() - words.slice(i).join(" ").len()))
    .first()
  [#words.slice(0, split).join(" ")\ #words.slice(split).join(" ")]
}

// ── Front matter ────────────────────────────────────────────

#let cover(title: "", subtitle: "", author: "") = page(
  width: 6in,
  height: 9in,
  margin: 0pt,
  header: none,
  footer: none,
  background: image(
    "/dist-book/images/sacred-struggle-cover.jpg",
    width: 100%,
    height: 100%,
    fit: "cover",
  ),
  {
    set text(font: display-font, fill: cream, number-type: "lining", hyphenate: false)
    set par(justify: false, first-line-indent: 0em)
    set align(center)
    place(top + center, dy: 1.15in, block(width: 90%, {
      set par(leading: 0.30em)
      text(size: 41pt, weight: 600, tracking: 0.005em, title.split(" ").join(linebreak()))
    }))
    place(top + center, dy: 2.56in, block(width: 84%, {
      set par(leading: 0.64em)
      text(size: 11.8pt, style: "italic", fill: cream-dim, balance(subtitle))
    }))
    place(bottom + center, dy: -0.42in, text(
      font: sans-font,
      size: 8pt,
      weight: 500,
      fill: gold,
      tracking: 0.22em,
      upper(author),
    ))
  },
)

#let title-page(title, subtitle, author, edition) = page(header: none, footer: none, {
  set align(center)
  set par(justify: false, first-line-indent: 0em)
  v(1.5in)
  block(text(font: display-font, weight: 600, size: 30pt, fill: navy, hyphenate: false, title))
  v(10pt)
  rule(length: 3em)
  v(12pt)
  block(width: 80%, text(font: display-font, style: "italic", size: 13pt, fill: muted, balance(plain(subtitle))))
  v(1fr)
  block(eyebrow(author, fill: ink, size: 8pt))
  v(4pt)
  block(eyebrow(edition))
  v(0.3in)
})

#let copyright-page(
  title: none,
  subtitle: none,
  rights: none,
  publisher: none,
  website: none,
  notice: none,
  version: none,
  colophon: none,
  print-isbn: none,
  legal-deposit: none,
) = page(header: none, footer: none)[
  #set text(size: 7.8pt, fill: muted, number-type: "lining")
  #set par(justify: false, first-line-indent: 0em, leading: 0.62em, spacing: 1.2em)
  #v(1fr)
  #emph(title): #subtitle

  #rights

  #notice

  Version #version

  #if print and hardcover and print-isbn == none [Hardcover proof] else if print [
    ISBN #print-isbn (#if hardcover [hardcover] else [paperback]) \
    Legal deposit #legal-deposit
  ]

  #publisher \
  #website

  #colophon
]

#let contents-page() = {
  pagebreak(weak: true)
  v(0.5in)
  align(center, text(font: display-font, weight: 600, size: 17pt, fill: navy)[Contents])
  v(0.28in)
  set par(justify: false, first-line-indent: 0em)
  show outline.entry: it => {
    let target = it.element.location()
    let page-number = text(size: 8.6pt, fill: muted, number-type: "lining", it.page())
    if it.level == 1 {
      block(above: 12pt, below: 0pt, link(
        target,
        text(font: display-font, weight: 600, size: 10.2pt, fill: navy, it.body()) + h(1fr) + page-number,
      ))
    } else {
      block(above: 5pt, below: 0pt, link(target, pad(
        left: 1.1em,
        text(size: 9.3pt, it.body())
          + box(width: 1fr, inset: (x: 4pt), repeat(gap: 2.6pt, text(size: 7pt, fill: gold)[.]))
          + page-number,
      )))
    }
  }
  outline(title: none, depth: 2)
  pagebreak(weak: true)
}

// ── Running heads and openers ───────────────────────────────

#let page-header = context {
  let current = here().page()
  let openers = query(heading.where(level: 1).or(heading.where(level: 2)))
  let before = openers.filter(h => h.location().page() < current)
  if before.len() > 0 and not openers.any(h => h.location().page() == current) {
    align(center, eyebrow(part-title(before.last()), fill: muted, size: if print { 6.5pt } else { 6pt }))
  }
}

#let page-footer = context {
  let current = here().page()
  let on-part-page = query(heading.where(level: 1)).any(h => (
    h.location().page() == current and part-number(h) != none
  ))
  if not on-part-page {
    align(center, text(size: 8.4pt, fill: muted, number-type: "lining", counter(page).display()))
  }
}

#let part-page(it) = {
  if print {
    // Apply this page style to the parity filler only.
    set page(header: none, footer: none)
    pagebreak(weak: true, to: "odd")
  } else {
    pagebreak(weak: true)
  }
  set par(justify: false, first-line-indent: 0em)
  v(0.55in)
  align(center, {
    block(eyebrow("Part " + part-number(it), size: 7.5pt))
    v(12pt)
    rule(length: 3em)
    v(14pt)
    block(text(font: display-font, weight: 600, size: 28pt, fill: navy, part-title(it)))
  })
}

#let part-plate(src: "", alt: "") = {
  v(0.38in)
  align(center, image(if print { src.replace(regex("\.jpg$"), "-gray.jpg") } else { src }, width: 3.8in, alt: alt))
  v(1fr)
  pagebreak()
}

// A photo in the running text, set narrower than the measure so a portrait
// image does not take over the page. The caption matches the figure captions.
#let photo(src: "", alt: "", caption: "") = block(width: 100%, breakable: false, above: 1.8em, below: 1.8em, {
  set par(justify: false, first-line-indent: 0em)
  align(center, block(width: 2.8in, {
    image(if print { src.replace(regex("\.jpg$"), "-gray.jpg") } else { src }, width: 100%, alt: alt)
    block(above: 8pt, below: 0pt, {
      line(length: 100%, stroke: 0.4pt + hairline)
      v(5pt)
      align(left, text(size: 6.6pt, fill: muted, style: "italic", caption))
    })
  }))
})

#let chapter-opener(it) = {
  pagebreak(weak: true)
  set par(justify: false, first-line-indent: 0em)
  v(0.85in)
  align(center, {
    if it.level == 2 {
      context {
        let parts = query(heading.where(level: 1).before(here()))
        if parts.len() > 0 and part-number(parts.last()) != none {
          block(below: 12pt, eyebrow("Part " + part-number(parts.last())))
        }
      }
    }
    rule()
    v(12pt)
    block(width: 86%, text(font: display-font, weight: 600, size: 20pt, fill: navy, it.body))
  })
  v(0.38in)
}

#let horizontalrule = align(center, block(above: 1.6em, below: 1.6em, text(fill: gold)[· · ·]))
#let divider = horizontalrule

// ── The book ────────────────────────────────────────────────

#let book(
  title: none,
  subtitle: none,
  author: none,
  edition: none,
  version: none,
  rights: none,
  publisher: none,
  website: none,
  notice: none,
  colophon: none,
  print-isbn: none,
  legal-deposit: none,
  body,
) = {
  set document(title: plain(title), author: plain(author))
  // Move the print text away from the binding without changing its measure.
  let margins = if hardcover {
    let sides = (inside: 20.66mm, outside: 15.58mm)
    if sys.inputs.at("revised-margins", default: "false") == "true" {
      (..sides, top: 19mm, bottom: 22mm)
    } else {
      (..sides, top: 12.544mm, bottom: 14.068mm)
    }
  } else if print {
    (inside: 0.90in, outside: 0.70in, top: 0.86in, bottom: 0.92in)
  } else {
    (x: 0.80in, top: 0.86in, bottom: 0.92in)
  }
  set page(width: if hardcover { 148mm } else { 6in }, height: if hardcover { 210mm } else { 9in }, margin: margins)
  set text(font: text-font, size: 10.2pt, fill: ink, lang: "en", region: "US", number-type: "old-style")
  set text(costs: (hyphenation: 220%)) if print
  set par(justify: true, leading: 0.72em, spacing: 0.72em, first-line-indent: (amount: 1.3em, all: false))
  show strong: set text(weight: 600)
  show heading: set text(hyphenate: false)

  // In print, a new item needs more space than a wrapped line in the same item.
  let item-spacing = if print { 0.88em } else { 0.55em }
  set list(indent: 0.3em, body-indent: 0.7em, spacing: item-spacing, marker: text(fill: gold-ink)[•])
  set enum(
    indent: 0.1em,
    body-indent: 0.6em,
    spacing: item-spacing,
    numbering: (..numbers) => text(fill: gold-ink, number-type: "lining", numbers.pos().map(str).join(".") + "."),
  )
  show list: set block(above: 1.1em, below: 1.1em)
  show enum: set block(above: 1.1em, below: 1.1em)

  show quote.where(block: true): it => pad(left: 0.3em, block(
    above: 1.3em,
    below: 1.3em,
    inset: (left: 1em, y: 0.15em),
    stroke: (left: 0.6pt + gold),
    {
      set text(size: 0.95em)
      set par(first-line-indent: 0em)
      it.body
    },
  ))

  set footnote.entry(separator: line(length: 2.2em, stroke: 0.5pt + gold), clearance: 1.2em, gap: 0.6em, indent: 0em)
  show footnote.entry: set text(size: if print { 8pt } else { 7.6pt }, number-type: "lining")
  show footnote.entry: set par(justify: false, leading: 0.55em, first-line-indent: 0em)
  show link: it => {
    show regex("[/.]"): separator => [#separator#sym.zws]
    it
  }

  show heading.where(level: 1): it => if part-number(it) != none { part-page(it) } else { chapter-opener(it) }
  show heading.where(level: 2): chapter-opener
  show heading.where(level: 3): it => block(above: 2em, below: 0.85em, sticky: true, text(
    font: display-font,
    weight: 600,
    size: 12.4pt,
    fill: navy,
    it.body,
  ))
  show heading.where(level: 4): set heading(bookmarked: false)
  show heading.where(level: 4): it => block(above: 1.6em, below: 0.7em, sticky: true, text(
    font: display-font,
    style: "italic",
    size: 11pt,
    fill: navy,
    it.body,
  ))

  show <refs>: it => {
    set par(hanging-indent: 1.4em, first-line-indent: 0em, justify: false, spacing: if print { 0.55em } else { 0.8em })
    set text(size: 8.6pt, number-type: "lining")
    it
  }

  // The printer binds the interior into a separate cover file.
  if not print { cover(title: plain(title), subtitle: plain(subtitle), author: plain(author)) }
  title-page(title, subtitle, author, edition)
  copyright-page(
    title: title,
    subtitle: subtitle,
    rights: rights,
    publisher: publisher,
    website: website,
    notice: notice,
    version: version,
    colophon: colophon,
    print-isbn: print-isbn,
    legal-deposit: legal-deposit,
  )
  contents-page()

  set page(header: page-header, footer: page-footer)
  counter(page).update(1)
  body
  // Reserve the printer's final page and finish on an even physical page.
  if print {
    [#metadata(none) <book-end>]
    context {
      page(header: none, footer: none)[]
      if calc.even(locate(<book-end>).page()) { page(header: none, footer: none)[] }
    }
  }
}

// ── Exhibits (manuscript components) ────────────────────────

#let exhibit(body, breakable: false, framed: true) = block(
  width: 100%,
  breakable: breakable,
  above: 1.8em,
  below: 1.8em,
  fill: if framed { wash } else { none },
  radius: 2.5pt,
  inset: (x: 11pt, y: 10pt),
  stroke: if framed { 0.4pt + hairline } else { none },
  {
    set text(font: sans-font, size: 7.8pt, number-type: "lining", hyphenate: false, fill: ink)
    set par(justify: false, first-line-indent: 0em, leading: 0.52em, spacing: 0.75em)
    set list(indent: 0em, body-indent: 0.5em, spacing: if print { 0.66em } else { 0.42em }, marker: text(fill: gold-ink)[–])
    show list: set block(above: 5pt, below: 0pt)
    body
  },
)

#let chip(body) = box(
  fill: white,
  stroke: 0.4pt + hairline,
  radius: 2pt,
  inset: (x: 3.5pt, y: 2pt),
  outset: (y: 0.5pt),
  text(font: mono-font, size: 7.2pt, body),
)

#let chat-exhibit(prompt: "", responses: ()) = exhibit(breakable: true, {
  block(below: 5pt, eyebrow[Prompt])
  block(below: 4pt, inset: (left: 8pt, y: 1pt), stroke: (left: 0.8pt + gold), text(style: "italic", prompt))
  for response in responses {
    block(breakable: false, above: 11pt, below: 0pt, {
      eyebrow(response.model, fill: navy)
      list(..response.items)
    })
  }
})

#let screenplay(heading: "", turns: (), ghost: "") = exhibit({
  align(center, eyebrow[One writer · two characters])
  v(4pt)
  let bubble(tag, body, fill: white, stroke: 0.4pt + hairline, human: false) = align(
    if human { right } else { left },
    block(width: 90%, breakable: false, above: 5pt, below: 0pt, fill: fill, stroke: stroke, radius: 5pt, inset: (
      x: 7pt,
      y: 5.5pt,
    ), align(left)[#eyebrow(tag, fill: muted, size: 5.6pt)\ #body]),
  )
  grid(
    columns: (1fr, 1.12fr),
    column-gutter: 11pt,
    {
      eyebrow[What you see]
      for turn in turns {
        let human = turn.speaker == "human"
        bubble(
          if human { "You" } else { "Assistant" },
          turn.text,
          fill: if human { navy.lighten(92%) } else { white },
          human: human,
        )
      }
      bubble("You", text(fill: muted, style: "italic")[Reply…], fill: none, stroke: (
        paint: hairline.darken(10%),
        thickness: 0.5pt,
        dash: "dashed",
      ), human: true)
    },
    {
      eyebrow[What the model writes]
      block(width: 100%, above: 5pt, fill: white, stroke: 0.4pt + hairline, inset: (x: 9pt, y: 9pt), {
        set text(font: mono-font, size: 6.7pt)
        set par(leading: 0.5em, spacing: 0.5em)
        upper(heading)
        let cue(speaker) = block(above: 7pt, below: 2pt, width: 100%, align(center, upper(speaker)))
        for turn in turns {
          cue(turn.speaker)
          pad(x: 6pt, turn.text)
        }
        cue("human")
        pad(x: 6pt)[#text(fill: muted, ghost)#box(width: 3pt, height: 6.5pt, fill: gold, baseline: 0.5pt)]
        v(6pt)
        line(length: 100%, stroke: (paint: gold, thickness: 0.5pt, dash: "dashed"))
        v(3pt)
        text(
          font: sans-font,
          style: "italic",
          fill: muted,
        )[The model happily writes your next line too — the system stops it here and waits for the real you.]
      })
    },
  )
})

#let eliza(
  input: (:),
  keyword: "",
  pattern: "",
  substitutions: (),
  transformed: "",
  template: (:),
  response: (:),
) = exhibit({
  let keyword-fill = if print { luma(74%) } else { color.mix((gold, 50%), (white, 50%), space: rgb) }
  let mark-keyword(body) = highlight(fill: keyword-fill, extent: 1pt, body)
  let mark-fragment(body) = highlight(fill: color.mix((navy, 13%), (white, 87%), space: rgb), extent: 1pt, body)
  let message(tag, body, reply: false) = block(
    width: 100%,
    above: 8pt,
    below: 8pt,
    inset: (x: 8pt, y: 6pt),
    fill: white,
    radius: 3pt,
    stroke: if reply { (left: 1.2pt + gold, rest: 0.4pt + hairline) } else { 0.4pt + hairline },
  )[#eyebrow(tag, fill: muted, size: 5.6pt)\ #text(size: 8.8pt, body)]
  let row(tag, body) = block(above: 5pt, below: 0pt, grid(
    columns: (4.4em, 1fr),
    align: horizon,
    eyebrow(tag, fill: muted, size: 5.6pt), body,
  ))
  let step(number, title, body) = block(breakable: false, above: 10pt, below: 0pt, {
    block(below: 4pt, eyebrow(number + " · " + title))
    body
  })
  let reassemble = if substitutions.len() > 0 { "04" } else { "03" }

  eyebrow[ELIZA · DOCTOR script · 1966]
  message("User")[#input.head#mark-keyword(input.keyword)#input.middle#mark-fragment(input.fragment)#input.tail]
  step("01", "Detect")[Scan the input against a ranked list of keywords until one hits. First match: #chip(upper(keyword))]
  step("02", "Decompose")[
    Split the input around the keyword using the rule’s pattern. Each #chip[0] is a wildcard that swallows whatever sits beside the keyword.
    #row("Pattern", chip(pattern))
    #row("Captured", chip(mark-fragment(input.fragment)))
  ]
  if substitutions.len() > 0 {
    step("03", "Flip pronouns")[
      Run the captured fragment through a pronoun-flip table so the reply addresses the user instead of echoing them.
      #row("Flips", substitutions.map(sub => [#chip(sub.from) → #chip(sub.to)]).join(h(8pt)))
      #row("Result", chip(mark-fragment(transformed)))
    ]
  }
  step(reassemble, "Reassemble")[
    Slot the fragment into one of the rule’s reassembly templates. ELIZA cycles through them so it doesn’t repeat itself.
    #row("Template", chip[#template.left#box(width: 2.4em, stroke: (bottom: 0.5pt + muted))#template.right])
    #row("Filled", chip[#template.left#mark-fragment(transformed)#template.right])
  ]
  message("ELIZA", reply: true)[#response.head#mark-fragment(response.fragment)#response.tail]
})

#let ptgi(subscales: (), scale: (), bands: ()) = exhibit(breakable: true, {
  let dot(value) = box(width: 10.5pt, height: 10.5pt, stroke: 0.45pt + muted, radius: 50%, align(
    center + horizon,
    text(size: 5.6pt, fill: muted, str(value)),
  ))
  let blank(width) = box(width: width, stroke: (bottom: 0.5pt + muted))
  let max-score = subscales.map(sub => sub.items.len()).sum() * scale.last().value

  eyebrow[Self-assessment]
  block(above: 4pt, below: 6pt, text(font: display-font, weight: 600, size: 12pt, fill: navy)[PTGI‑X‑SF])
  [Bring to mind a difficult event you’ve moved through. For each statement, circle the degree to which you experienced this change #emph[as a result] of that crisis.]
  block(above: 8pt, below: 4pt, grid(
    columns: (1fr,) * scale.len(),
    column-gutter: 5pt,
    ..scale.map(point => grid(
      columns: (auto, 1fr),
      column-gutter: 3pt,
      align: horizon,
      dot(point.value), text(size: 6.2pt, fill: muted, point.label),
    )),
  ))
  for subscale in subscales {
    block(breakable: false, above: 11pt, below: 0pt, {
      grid(
        columns: (1fr, auto),
        align: bottom,
        eyebrow(subscale.label, fill: navy), text(size: 7pt, fill: muted)[#blank(1.8em) / #(subscale.items.len() * scale.last().value)],
      )
      if "note" in subscale { block(above: 3pt, below: 0pt, text(size: 6.6pt, style: "italic", fill: muted, subscale.note)) }
      block(above: 4pt, below: 0pt, line(length: 100%, stroke: 0.4pt + hairline))
      for item in subscale.items {
        block(above: 5pt, below: 0pt, grid(
          columns: (1.3em, 1fr, auto),
          column-gutter: 6pt,
          align: (right + top, left + top, right + horizon),
          text(fill: muted, str(item.n) + "."), item.text, stack(dir: ltr, spacing: 2.5pt, ..scale.map(point => dot(point.value))),
        ))
      }
    })
  }
  block(above: 13pt, below: 0pt, grid(
    columns: (1fr, auto),
    align: bottom,
    text(font: display-font, weight: 600, size: 10pt, fill: navy)[Total], text(size: 8.5pt)[#blank(2.4em) / #max-score],
  ))
  block(above: 12pt, below: 0pt, breakable: false, {
    eyebrow[Reading your score]
    for (index, band) in bands.enumerate() {
      let low = if index == 0 { 0 } else { bands.at(index - 1).max + 1 }
      block(above: 5pt, below: 0pt, grid(
        columns: (3.4em, 1fr),
        text(weight: 600)[#low–#band.max], band.reading,
      ))
    }
  })
})

// ── Data figures ────────────────────────────────────────────

// Draws a line figure from geometry the TypeScript renderer already resolved,
// in the same unit space the SVG uses, so the PDF and the EPUB plot the same
// shape. Coordinates arrive as (x, y) pairs measured from the top left.
#let line-figure(
  eyebrow-text: "",
  units: (640.0, 320.0),
  grid-lines: (),
  rules: (),
  axis: (0.0, 0.0, 0.0),
  xticks: (),
  measured: (),
  projected: (),
  dots: (),
  key: none,
  caption: "",
) = exhibit(breakable: false, framed: not print, {
  block(below: 7pt, eyebrow(eyebrow-text))
  layout(size => {
    let uw = units.at(0)
    let uh = units.at(1)
    let s = size.width / uw
    let X(v) = v * s
    let Y(v) = v * s

    // Centres a label on a point, since Typst places boxes by their left edge.
    let centred(x, y, width, body) = place(dx: X(x - width / 2), dy: Y(y), box(width: X(width), align(center, body)))
    let right-of(x, y, body) = place(dx: 0pt, dy: Y(y), box(width: X(x), align(right, body)))

    box(width: size.width, height: Y(uh), {
      set text(font: sans-font, size: 6.4pt, fill: muted)

      for g in grid-lines {
        place(dx: X(g.at(1)), dy: Y(g.at(0)), line(length: X(g.at(2) - g.at(1)), stroke: 0.35pt + hairline))
        right-of(g.at(1) - 8, g.at(0) - 4, text(font: mono-font, g.at(3)))
      }

      // The rule's label sits at the left end, just above the line: the right
      // end is where the highest point lands.
      // Arrives as (y, left, right, label, right edge).
      for r in rules {
        place(dx: X(r.at(1)), dy: Y(r.at(0)), line(length: X(r.at(2) - r.at(1)), stroke: (paint: muted, thickness: 0.4pt, dash: "dashed")))
        place(dx: X(r.at(1) + 4), dy: Y(r.at(0)) - 7pt, text(font: mono-font, size: 6pt, fill: muted, r.at(3)))
      }

      place(dx: X(axis.at(1)), dy: Y(axis.at(0)), line(length: X(axis.at(2) - axis.at(1)), stroke: 0.4pt + muted))

      for t in xticks {
        centred(t.at(0), t.at(1) + 6, 80, text(font: mono-font, t.at(2)))
      }

      let polyline(pts, dash) = {
        for i in range(pts.len() - 1) {
          let a = pts.at(i)
          let b = pts.at(i + 1)
          place(dx: X(a.at(0)), dy: Y(a.at(1)), line(
            start: (0pt, 0pt),
            end: (X(b.at(0) - a.at(0)), Y(b.at(1) - a.at(1))),
            stroke: (paint: gold, thickness: 1.3pt, cap: "round", dash: dash),
          ))
        }
      }
      polyline(measured, none)
      polyline(projected, "dashed")

      // Points measured on the same date stack on one x, so their names can
      // overprint. A label moves only if it would land on one already placed,
      // and then just far enough to clear it, so two points that are far apart
      // keep their names level with their own dots. The dots never move.
      let row-h = 12
      let placed = (:)
      for d in dots {
        let r = 2.4pt
        place(dx: X(d.at(0)) - r, dy: Y(d.at(1)) - r, circle(
          radius: r,
          fill: if d.at(3) { white } else { gold },
          stroke: if d.at(3) { 0.8pt + gold } else { none },
        ))
        let beside = d.at(5, default: none) == "beside"
        let anchor = d.at(4)
        let near-rule = print and rules.any(r => calc.abs(r.at(0) - d.at(1)) < row-h)
        let offset = if not beside { if print { -42 } else { -17 } } else if near-rule { 5 } else { -4 }
        let wanted = d.at(1) + offset
        let earlier = placed.at(anchor, default: ())
        let ly = wanted
        for _ in range(earlier.len()) {
          let clash = ()
          for other in earlier {
            if calc.abs(other - ly) < row-h { clash.push(other) }
          }
          if clash.len() == 0 { break }
          // The nearest clash decides which way this label steps, and it
          // keeps stepping that way so two neighbours cannot send it back.
          let nearest = clash.at(0)
          for other in clash {
            if calc.abs(other - ly) < calc.abs(nearest - ly) { nearest = other }
          }
          ly = nearest + if nearest >= wanted { row-h } else { -row-h }
        }
        placed.insert(anchor, earlier + (ly,))
        let label = text(font: mono-font, weight: 500, fill: ink, d.at(2))
        // Wide enough that a name prints on one line, as it does in the SVG: a
        // box narrower than the text wraps it, and a wrapped label grows
        // downwards across the rule and the gridlines it is read against.
        let w = 230
        if anchor == "start" {
          let dx = if beside { d.at(0) + 6 } else { d.at(0) }
          place(dx: X(dx), dy: Y(ly), box(width: X(w), align(left, label)))
        } else if anchor == "end" {
          let dx = if beside { d.at(0) - 6 - w } else { d.at(0) - w }
          place(dx: X(dx), dy: Y(ly), box(width: X(w), align(right, label)))
        } else {
          centred(d.at(0), ly, w, label)
        }
      }
    })
  })
  if key != none {
    block(above: 9pt, below: 0pt, {
      box(width: 14pt, baseline: -1.5pt, line(length: 14pt, stroke: (paint: gold, thickness: 1.1pt, dash: "dashed")))
      h(4pt)
      text(font: mono-font, size: 6pt, fill: muted, key)
    })
  }
  block(above: 10pt, below: 0pt, {
    line(length: 100%, stroke: 0.4pt + hairline)
    v(5pt)
    text(size: 6.6pt, fill: muted, style: "italic", caption)
  })
})

// Bars share the line figure's unit space and label conventions; the geometry
// again arrives already resolved so the PDF matches the SVG outputs.
#let bar-figure(
  eyebrow-text: "",
  units: (640.0, 330.0),
  grid-lines: (),
  rules: (),
  axis: (0.0, 0.0, 0.0),
  bars: (),
  caption: "",
) = exhibit(breakable: false, framed: not print, {
  block(below: 7pt, eyebrow(eyebrow-text))
  layout(size => {
    let uw = units.at(0)
    let uh = units.at(1)
    let s = size.width / uw
    let X(v) = v * s
    let Y(v) = v * s
    let centred(x, y, width, body) = place(dx: X(x - width / 2), dy: Y(y), box(width: X(width), align(center, body)))

    box(width: size.width, height: Y(uh), {
      set text(font: sans-font, size: 6.4pt, fill: muted)

      for g in grid-lines {
        place(dx: X(g.at(1)), dy: Y(g.at(0)), line(length: X(g.at(2) - g.at(1)), stroke: 0.35pt + hairline))
        place(dx: 0pt, dy: Y(g.at(0) - 4), box(width: X(g.at(1) - 8), align(right, text(font: mono-font, g.at(3)))))
      }

      // The rule stops short of its own label so the dashes never cross the text.
      for r in rules {
        let label-gutter = if print { 30 } else { 0 }
        place(
          dx: X(r.at(1)),
          dy: Y(r.at(0)),
          line(length: X(r.at(2) - r.at(1) - label-gutter), stroke: (paint: muted, thickness: 0.4pt, dash: "dashed")),
        )
        place(dx: 0pt, dy: Y(r.at(0) - 4), box(width: X(r.at(4)), align(right, text(font: mono-font, r.at(3)))))
      }

      for b in bars {
        // (x, y, width, height, value label, name lines, muted)
        place(dx: X(b.at(0)), dy: Y(b.at(1)), rect(
          width: X(b.at(2)),
          height: Y(b.at(3)),
          fill: if b.at(6) {
            if print { luma(55%) } else { hairline.darken(22%) }
          } else { gold },
          stroke: none,
        ))
        centred(b.at(0) + b.at(2) / 2, b.at(1) - 15, 110, text(
          font: mono-font,
          weight: 500,
          fill: ink,
          b.at(4),
        ))
        for (row, name) in b.at(5).enumerate() {
          centred(b.at(0) + b.at(2) / 2, axis.at(0) + 6 + row * 12, 120, text(font: mono-font, name))
        }
      }

      place(dx: X(axis.at(1)), dy: Y(axis.at(0)), line(length: X(axis.at(2) - axis.at(1)), stroke: 0.4pt + muted))
    })
  })
  block(above: 10pt, below: 0pt, {
    line(length: 100%, stroke: 0.4pt + hairline)
    v(5pt)
    text(size: 6.6pt, fill: muted, style: "italic", caption)
  })
})

// A schematic curve: named, directed axes and marked positions, but no scale.
// Used where the book cites the shape of a finding rather than its numbers.
#let curve-figure(
  eyebrow-text: "",
  units: (640.0, 320.0),
  frame: (0.0, 0.0, 0.0, 0.0),
  grid-lines: (),
  drops: (),
  xticks: (),
  series: (),
  x-axis: "",
  y-axis: "",
  caption: "",
) = exhibit(breakable: false, framed: not print, {
  let label-ink = if print { ink } else { muted }
  let other-curves = if print { gold } else { hairline.darken(28%) }
  block(below: 7pt, eyebrow(eyebrow-text, fill: if print { ink } else { gold-ink }))
  layout(size => {
    let s = size.width / units.at(0)
    let X(v) = v * s
    let Y(v) = v * s
    let (fr-top, fr-right, fr-bottom, fr-left) = frame
    let centred(x, y, width, body) = place(dx: X(x - width / 2), dy: Y(y), box(width: X(width), align(center, body)))

    box(width: size.width, height: Y(units.at(1)), {
      set text(font: sans-font, size: 6.4pt, fill: label-ink)

      for g in grid-lines {
        place(dx: X(fr-left), dy: Y(g.at(0)), line(length: X(fr-right - fr-left), stroke: 0.35pt + hairline))
        place(dx: 0pt, dy: Y(g.at(0) - 4), box(width: X(fr-left - 8), align(right, text(font: mono-font, g.at(1)))))
      }

      for t in xticks {
        place(dx: X(t.at(0)), dy: Y(fr-top), line(
          length: Y(fr-bottom - fr-top),
          angle: 90deg,
          stroke: (paint: hairline.darken(12%), thickness: 0.35pt, dash: "dotted"),
        ))
        centred(t.at(0), fr-bottom + if print { 10 } else { 6 }, 80, text(font: mono-font, t.at(1)))
      }

      place(dx: X(fr-left), dy: Y(fr-bottom), line(length: X(fr-right - fr-left), stroke: 0.4pt + muted))

      let secondary-dashes = ("dashed", "dotted", (4pt, 2pt, 1pt, 2pt))
      for (index, sr) in series.enumerate() {
        // (points, label, emphasis)
        let pts = sr.at(0)
        let lead = sr.at(2)
        let dash = if print and not lead { secondary-dashes.at(index, default: "dashed") }
        let position(p) = (X(p.at(0)), Y(p.at(1)))
        place(curve(
          stroke: (
            paint: if lead { gold } else { other-curves },
            thickness: if lead { 1.4pt } else { 0.5pt },
            cap: if print { "round" } else { "butt" },
            dash: dash,
          ),
          curve.move(position(pts.first())),
          ..pts.slice(1).map(p => curve.line(position(p))),
        ))
        let last = pts.at(pts.len() - 1)
        place(dx: X(last.at(0) + 7), dy: Y(last.at(1) - 4), text(
          font: mono-font,
          size: if print { 6.1pt } else { 5.8pt },
          fill: if print { ink } else if lead { gold-ink } else { muted },
          weight: if lead { 500 } else { "regular" },
          sr.at(1),
        ))
      }

      place(dx: X(fr-right - 300), dy: Y(fr-bottom + 26), box(width: X(300), align(right, text(font: mono-font, x-axis))))
      let axis-label-offset = if print { 60 } else { 46 }
      place(dx: X(fr-left - axis-label-offset), dy: Y(fr-bottom), rotate(-90deg, origin: top + left, box(
        width: Y(fr-bottom - fr-top),
        align(right, text(font: mono-font, y-axis)),
      )))
    })
  })
  block(above: 10pt, below: 0pt, {
    if not print { line(length: 100%, stroke: 0.4pt + hairline) }
    v(5pt)
    text(size: if print { 7.2pt } else { 6.6pt }, fill: label-ink, style: "italic", caption)
  })
})

// The two-pole table: a tradition per row, the two poles side by side.
#let two-poles(making: "", unmade: "", rows: ()) = exhibit(breakable: true, {
  block(below: 8pt, eyebrow[Making and the unmade in five traditions])
  grid(
    // Wide enough for "Continental philosophy" to wrap rather than overflow.
    columns: (7em, 1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 0pt,
    eyebrow("Tradition", fill: muted), eyebrow(making, fill: gold-ink), eyebrow(unmade, fill: navy),
    ..rows
      .map(row => (
        {
          v(5pt)
          text(font: display-font, weight: 600, size: 7.2pt, fill: navy, row.tradition)
        },
        {
          v(5pt)
          text(weight: 600, row.making.term)
          linebreak()
          text(fill: muted, row.making.gloss)
        },
        {
          v(5pt)
          text(weight: 600, row.unmade.term)
          linebreak()
          text(fill: muted, row.unmade.gloss)
        },
      ))
      .flatten(),
  )
})

// The ladder of scarcity: rungs top-down, with the scarce one drawn as the
// different kind of thing the chapter argues it is.
#let scarcity-ladder(rungs: ()) = exhibit(breakable: false, {
  block(below: 8pt, eyebrow[What becomes valuable])
  for rung in rungs {
    block(
      width: 100%,
      above: 4pt,
      below: 0pt,
      inset: (x: 8pt, y: 6pt),
      radius: 2pt,
      fill: if rung.abundant { white } else { none },
      stroke: if rung.abundant { none } else { 0.6pt + gold },
      grid(
        // Wide enough for "Responsibility" to clear the note column.
        columns: (7.6em, 1fr, auto),
        column-gutter: 9pt,
        align: horizon,
        text(
          font: sans-font,
          weight: 600,
          size: 8.4pt,
          fill: if rung.abundant { muted } else { gold-ink },
          rung.name,
        ),
        text(fill: if rung.abundant { muted } else { ink }, rung.note),
        eyebrow(
          if rung.abundant { "abundant" } else { "still scarce" },
          fill: if rung.abundant { text-color(hairline.darken(30%)) } else { gold-ink },
          size: 5.4pt,
        ),
      ),
    )
  }
})

// The attachment lineage: one row per technology, with the ingredient it added.
// The last row holds all of them and lists the full set.
#let attachment-lineage(eras: (), ingredients: ()) = exhibit(breakable: true, {
  block(below: 8pt, eyebrow[Machines people got attached to])
  for era in eras {
    let all = era.at("holds-all", default: false)
    block(width: 100%, above: 5pt, below: 0pt, grid(
      columns: (3.6em, 2.2em, 8.4em, 1fr),
      column-gutter: 8pt,
      align: top,
      text(font: mono-font, size: 6.2pt, fill: muted, era.when),
      // The drawing strokes in currentColor, which Typst's SVG renderer leaves to the caller.
      move(dy: -0.45em, image(
        bytes(era.drawing.replace("currentColor", (if all { gold-ink } else { muted }).to-hex())),
        format: "svg",
        width: 2.2em,
      )),
      text(weight: 600, fill: ink, era.what),
      text(fill: if all { gold-ink } else { muted }, weight: if all { 600 } else { "regular" }, era.added),
    ))
    if all {
      // Chips flow like inline text and wrap on their own; a fixed grid clipped
      // the longer names.
      block(width: 100%, above: 6pt, below: 2pt, inset: (left: 14.2em + 24pt), {
        set text(font: mono-font, size: 5.8pt, fill: muted)
        set par(leading: 0.75em)
        for i in ingredients {
          chip(i)
          h(4pt)
        }
      })
    }
  }
})

// Persona selection: pre-training meets every AI character on equal terms,
// then post-training shapes the Assistant toward some and away from others.
#let persona-selection(
  heading: "",
  pretraining: (:),
  posttraining: (:),
  personas: (),
  brands: "",
  toward: (:),
  away: (:),
) = exhibit(breakable: false, {
  let stage(it) = block(above: 0pt, below: 7pt, {
    eyebrow(it.step, fill: muted, size: 5.6pt)
    linebreak()
    text(weight: 600, size: 8.2pt, it.title)
  })
  let pulled(it, struck: false) = block(above: 0pt, below: 0pt, {
    eyebrow(it.label, fill: muted, size: 5.4pt)
    v(1pt)
    set par(leading: 0.9em)
    for name in it.names {
      box(
        stroke: 0.5pt + if struck { hairline.darken(15%) } else { gold },
        radius: 2pt,
        inset: (x: 4pt, y: 2pt),
        text(size: 7.2pt, fill: if struck { muted } else { ink }, if struck { strike(stroke: 0.4pt + muted, name) } else {
          name
        }),
      )
      h(3pt)
    }
  })

  align(center, block(below: 10pt, eyebrow(heading)))
  stage(pretraining)
  // Cells carry the fill so every card in a row shares the tallest one's height.
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 5pt,
    fill: white,
    inset: (x: 6pt, y: 5.5pt),
    ..personas.map(p => {
      set par(leading: 0.45em)
      text(weight: 600, size: 7.8pt, p.name)
      linebreak()
      text(font: mono-font, size: 5.6pt, fill: muted, p.from)
      v(3pt)
      text(size: 7pt, fill: muted, p.trait)
    }),
  )
  align(center, block(above: 7pt, below: 7pt, text(fill: gold, size: 11pt)[↓]))
  stage(posttraining)
  block(width: 100%, stroke: 0.6pt + gold, radius: 2pt, inset: (x: 9pt, y: 8pt), {
    text(font: display-font, weight: 600, size: 10.5pt, fill: gold-ink)[The Assistant]
    h(6pt)
    text(font: mono-font, size: 5.8pt, fill: muted, brands)
    v(6pt)
    grid(columns: (1fr, 1fr), column-gutter: 10pt, pulled(toward), pulled(away, struck: true))
  })
})

// The action log an agent completes: the model's own lines carry a gold
// edge, the lines the software pastes in sit flat on the exhibit.
#let action-log(heading: "", key: (:), entries: (), caption: "") = exhibit(breakable: true, {
  align(center, block(below: 6pt, eyebrow(heading)))
  let swatch(by-model) = box(
    width: 7pt,
    height: 7pt,
    baseline: 1pt,
    fill: if by-model { white } else { hairline.lighten(40%) },
    stroke: if by-model { (left: 1.6pt + gold, rest: 0.4pt + hairline) } else { none },
  )
  align(center, block(below: 9pt, {
    set text(font: mono-font, size: 5.8pt, fill: muted)
    swatch(true)
    h(3pt)
    key.model
    h(12pt)
    swatch(false)
    h(3pt)
    key.software
  }))
  for entry in entries {
    block(
      width: 100%,
      breakable: false,
      above: 3.5pt,
      below: 0pt,
      inset: (x: 7pt, y: 5pt),
      fill: if entry.by-model { white } else { hairline.lighten(40%) },
      stroke: if entry.by-model { (left: 1.6pt + gold) } else { none },
      grid(
        columns: (3.6em, 1fr),
        column-gutter: 7pt,
        align: (left + top, left + top),
        pad(top: 1.2pt, eyebrow(entry.label, fill: if entry.by-model { gold-ink } else { muted }, size: 5.4pt)),
        if entry.kind == "thought" {
          text(style: "italic", entry.text)
        } else if entry.kind == "action" {
          text(font: mono-font, size: 6.8pt, entry.text)
        } else if entry.by-model {
          entry.text
        } else {
          text(fill: muted, entry.text)
        },
      ),
    )
  }
  block(above: 8pt, below: 0pt, width: 100%, stroke: (top: 0.4pt + hairline), inset: (top: 5pt), text(
    style: "italic",
    fill: muted,
    caption,
  ))
})
