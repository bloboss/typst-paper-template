// Central includes file for all common formatting and functions

// Paper template function
#let paper(
  title: none,
  authors: (),
  abstract: none,
  keywords: (),
  date: none,
  body
) = {
  // Set document properties
  set document(
    title: title,
    author: authors.map(a => a.name),
    keywords: keywords,
    date: date,
  )

  // Set page properties
  set page(
    paper: "a4",
    margin: (x: 2.5cm, y: 2.5cm),
    numbering: "1",
  )

  // Set text properties
  set text(
    font: "Linux Libertine",
    size: 11pt,
    lang: "en",
  )

  // Set paragraph properties
  set par(
    justify: true,
    leading: 0.65em,
  )

  // Heading formatting
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set text(size: 18pt, weight: "bold")
    block(above: 1.5em, below: 1em)[#it]
  }
  show heading.where(level: 2): it => {
    set text(size: 14pt, weight: "bold")
    block(above: 1.2em, below: 0.8em)[#it]
  }
  show heading.where(level: 3): it => {
    set text(size: 12pt, weight: "bold")
    block(above: 1em, below: 0.6em)[#it]
  }

  // Title
  align(center)[
    #block(text(size: 20pt, weight: "bold")[#title])
  ]

  // Authors
  let count = authors.len()
  let ncols = calc.min(count, 3)
  grid(
    columns: (1fr,) * ncols,
    row-gutter: 1.5em,
    ..authors.map(author => [
      #align(center)[
        #text(size: 12pt)[*#author.name*] \
        #text(size: 10pt)[_#author.affiliation_] \
        #text(size: 9pt)[#link("mailto:" + author.email)]
      ]
    ])
  )

  v(1em)

  // Date
  if date != none {
    align(center)[
      #text(size: 10pt, style: "italic")[#date]
    ]
  }

  v(1.5em)

  // Abstract
  if abstract != none {
    block(width: 100%)[
      #set par(justify: true)
      #text(weight: "bold")[Abstract] \
      #abstract
    ]

    // Keywords
    if keywords.len() > 0 {
      v(0.5em)
      text(weight: "bold")[Keywords: ]
      keywords.join(", ")
    }
  }

  v(2em)

  // Main body
  body
}

// Useful figure helpers
#let fig(content, caption: none, label: none) = {
  figure(
    content,
    caption: caption,
    placement: auto,
  )
  if label != none {
    [#label]
  }
}

// Table helper
#let tbl(content, caption: none, label: none) = {
  figure(
    content,
    caption: caption,
    kind: table,
    placement: auto,
  )
  if label != none {
    [#label]
  }
}

// Code block helper
#let code(content, caption: none, label: none) = {
  block(
    fill: luma(240),
    inset: 10pt,
    radius: 4pt,
    width: 100%,
    [#content]
  )
  if caption != none {
    align(center)[
      #text(size: 9pt, style: "italic")[#caption]
    ]
  }
}

// Footnote styling
#show footnote.entry: set text(size: 9pt)

// Link styling
#show link: underline
