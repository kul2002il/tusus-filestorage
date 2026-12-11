// template/title.typ

#let tileListExecutors(body) = {
  align(right, box(width: 6cm, {
    set par(first-line-indent: 0pt, justify: false)
    set align(left)
    body
  }))
}

#let titleCenter(body) = {
  set align(center)
  set par(first-line-indent: 0pt, justify: false)
  body
}

#let line(width) = {
  box(width: width, stroke: (bottom: 0.5pt))[ ]
}

#let signature = [
  #line(2cm)
]

#let date(year) = [
  «#line(0.8cm)» #line(1.5cm) #year г.
]

#let university = titleCenter([
  #set par(
    leading: 0.8em,
    spacing: 0.8em,
  )

  Министерство науки и высшего образования Российской Федерации

  Федеральное государственное автономное образовательное
  учреждение высшего образования

  "Томский государственный университет систем управления и радиоэлектроники" (ТУСУР)
])

#let facility-KUDR = titleCenter([
  #set par(
    leading: 0.8em,
    spacing: 0.8em,
  )

  Кафедра конструирования деталей и узлов радиоэлектронной аппаратуры (КУДР)
])

#let setFooterText(text) = body => {
  set page(footer: context { align(center)[Томск 2026] })
  body
}
