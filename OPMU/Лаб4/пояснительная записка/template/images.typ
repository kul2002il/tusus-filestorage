#let images-settings(body) = {
  show figure.caption: set text(font: ("Times New Roman", "Liberation Serif"), size: 14pt)
  show figure.caption: set par(leading: 1em)

  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    it
  }

  set figure(
    supplement: "Рисунок",
    numbering: (..numbers) => {
      let n = numbers.pos()
      let section = counter(heading.where(level: 1)).get().first()
      if n.len() >= 1 {
        numbering("1.1", section, n.at(0))
      } else {
        numbering("1", section)
      }
    },
  )

  show figure.where(kind: image): set figure.caption(position: bottom, separator: [ – ])

  show figure.caption: it => {
    set align(center)
    set par(
      leading: 1em,
      first-line-indent: (amount: 0pt, all: true),
      justify: false,
    )
    it
    v(1.5em)
  }

  show figure.where(kind: image): it => {
    set align(center)
    set par(first-line-indent: 0pt)
    it
  }

  show ref: it => {
    if it.element == none {
      it
    } else if it.element.func() == figure {
      link(it.target, {
        let full = it
        show it.element.caption.at("supplement").text: none
        full
      })
    } else {
      it
    }
  }

  body
}

#let cropped-image(
  path,
  top: 0%,
  bottom: 0%,
  left: 0%,
  right: 0%,
  box-width: auto,
  box-height: auto,
) = context {
  let img = image(path)
  let dims = measure(img)

  box(
    clip: true,
    width: box-width,
    height: box-height,
    inset: (
      top: -top * dims.height,
      bottom: -bottom * dims.height,
      left: -left * dims.width,
      right: -right * dims.width,
    ),
    img,
  )
}
