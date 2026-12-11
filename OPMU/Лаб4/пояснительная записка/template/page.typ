// template/page.typ

#let page-settings(body) = {
  set page(
    paper: "a4",
    margin: (
      left: 30mm,
      right: 15mm,
      top: 20mm,
      bottom: 20mm,
    ),
    numbering: "1",
    // number-align: center,
    footer: context {
      align(center)[#counter(page).display("1")]
    },
  )

  set text(
    font: ("Times New Roman", "Liberation Serif"),
    size: 14pt,
    lang: "ru",
    hyphenate: false,
  )

  set par(
    justify: true,
    leading: 1.5em,
    spacing: 1.5em,
    first-line-indent: (amount: 1.25cm, all: true),
  )

  body
}
