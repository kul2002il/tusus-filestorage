#let heading-settings(body) = {
  show heading: set text(font: ("Times New Roman", "Liberation Serif"), size: 14pt)

  set heading(
    supplement: none,
    numbering: (..numbers) => {
      let n = numbers.pos()
      if n.len() == 1 {
        numbering("1", ..n)
      } else if n.len() == 2 {
        numbering("1.1", ..n)
      } else {
        numbering("1.1.1", ..n)
      }
    }
  )

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(1em)
    align(center, text(weight: "bold", it))
    v(1em)
  }

  show heading.where(level: 2): it => {
    v(1em)
    align(center, text(weight: "bold", it))
    v(2em)
  }

  body
}

#let numberlessHeader(title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, title)
}

#let list-of-content = outline(title: "СОДЕРЖАНИЕ", indent: auto)
