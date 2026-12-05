#let endnotes-state = state("endnotes", ())
#let endnote-counter = counter("endnote")

#let endnote(name, body) = {
  endnote-counter.step()
  context {
    let idx = endnote-counter.get().first()
    let source-label = label("endpoint-source:" + str(idx))
    let placement-label = label("endpoint-placement:" + str(idx))
    endnotes-state.update(x => x + ((idx, name, body, source-label, placement-label),))
    [#link(placement-label)[#idx]#source-label]
  }
}

#let getEndnoteFor(name) = context {
  let notes = endnotes-state.get()
  let matches = notes.filter(n => n.at(1) == name)
  if matches.len() != 1 {
    panic("Сноска с именем \"" + name + "\" не найдена или найдено больше одной.")
  } else {
    let (idx, name, body, source-label, placement-label) = matches.first()
    [#link(placement-label)[#idx]]
  }
}

#let print-endnotes() = context {
  let notes = endnotes-state.get()
  if notes.len() == 0 { return }
  for (idx, name, body, source-label, placement-label) in notes {
    [#link(source-label)[#idx]#placement-label. #body #parbreak()]
  }
  endnotes-state.update(())
}
