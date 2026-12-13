#let section-counter = counter("section")

#let startList() = {
  section-counter.update(0)
}

#let increment(level) = {
  parbreak()
  section-counter.step(level: level)
  context section-counter.display("1.1.1")
  [.]
}

#let mark = [
  #parbreak()
  •
]