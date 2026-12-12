#let conf(doc) = {
  set enum(numbering: "1.a.", spacing: 1.5em, indent: 1em)
  set grid(columns: (1fr, 1fr), gutter: 16pt, align: horizon)
  set table(align: center + horizon, inset: 8pt)
  set page(numbering: "1", margin: 1in, header: context {
    if counter(page).get().first() > 1 {
      grid(
        columns: (1fr, 1fr),
        align: (left, right),
        [Circuit Lab], [2026-2027],
        grid.cell(colspan: 2, line(length: 100%, stroke: 0.5pt)),
      )
    }
  })
  set heading(numbering: "1.")
  set text(font: "New Computer Modern")

  show heading: set block(below: 1em)
  show heading.where(level: 2): set block(below: 1.5em, above: 2em)
  show heading.where(level: 3): set block(below: 1em, above: 1.5em)
  show heading.where(level: 3): set heading(numbering: none, outlined: false)
  show heading.where(level: 4): set heading(numbering: none, outlined: false)

  show table: set text(weight: "bold")
  show table: set block(breakable: false)

  show figure.caption: set text(size: 0.8em)

  show outline.entry.where(level: 1): set block(above: 1.2em)
  show outline.entry.where(level: 1): set text(weight: "bold")

  show math.equation: eq => {
    show regex("[A-Z]"): math.upright
    eq
  }

  doc
}
