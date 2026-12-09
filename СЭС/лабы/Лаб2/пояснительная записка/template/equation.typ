#let equation-settings(body) = {
  set math.equation(numbering: (..numbers) => {
    let section = counter(heading.where(level: 1)).get().first()
    numbering("(1.1)", section, ..numbers)
  })

  set math.equation(supplement: none)

  body
}
