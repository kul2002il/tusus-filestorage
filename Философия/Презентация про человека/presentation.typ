#set page(
  width: 16cm*1.3,
  height: 9cm*1.3,
  margin: 0pt,
)

#set text(font: "New Computer Modern", size: 14pt)

#let slide-counter = counter("slide")

#let slide-number() = place(bottom + right, dx: 0pt, dy: 0pt,
  box(
    fill: rgb("#3C388D"),
    inset: (x: 0.8cm, y: 0.2cm),
    text(fill: white, size: 11pt, context str(slide-counter.display())),
  ))

#let titleSlide(title, signature) = {
  set page(
    background: image("title_background.png", width: 100%, height: 100%, fit: "cover"),
  )
  slide-counter.step()
  place(top + center, dy: 6cm)[#text(size: 28pt, weight: "bold", fill: white, title)]
  place(bottom + right, dx: -1cm, dy: -1cm)[#text(size: 12pt, fill: white, signature)]
}

#let content-slide(body) = {
  set page(margin: 0pt)
  slide-counter.step()
  pad(top: 2.2cm, bottom: 1.5cm, left: 1.2cm, right: 1.2cm, body)
  slide-number()
}

#let oneColumnSlide(title, content) = content-slide({
  place(top + left, dx: 0cm, dy: -1.7cm)[#text(size: 20pt, weight: "bold", title)]
  content
})

#let twoColumnSlide(title, leftCol, rightCol) = content-slide({
  place(top + left, dx: 0cm, dy: -1.7cm)[#text(size: 20pt, weight: "bold", title)]
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    leftCol,
    rightCol,
  )
})

#let twoColumnSlideWithRightImage(title, leftCol, imageFilename: "", weight: 50%) = {
  let img-w = weight * 100%
  let text-w = 100% - img-w
  set page(margin: 0pt)
  slide-counter.step()
  place(right + top, dx: 0pt, dy: 0pt,
    box(width: img-w, height: 100%,
      image(imageFilename, width: 100%, height: 100%, fit: "cover")))
  place(left + top, dx: 1.2cm, dy: 1.2cm,
    block(width: text-w - 1.2cm*2, {
      text(size: 20pt, weight: "bold", title)
      v(0.8cm)
      leftCol
    }))
  slide-number()
}

// ---------- Слайды ----------

#titleSlide(
  [Кто есть человек?],
  [
    Выполнил студент группы 234-2\
    Кулманаков Илья\
    Томск 2026 г.
  ]
)

#oneColumnSlide(
  [Введение: начнём со слова],
  [
    Толковый словарь: человек — «*живoe cyщecтвo, oблaдaющee дapoм мышлeния и peчи, cпocoбнocтью coздaвaть opyдия и пoльзoвaтьcя ими в пpoцecce oбщecтвeннoгo тpyдa*».

    #v(0.4cm)
    Вопросы по определению:
    - живое существо — что есть живое существо?
    - дар мышления и речи — что есть речь и мышление?
    - создавать и использовать орудия труда — не только люди используют орудия труда.
  ]
)

#oneColumnSlide(
  [Античность: человек как микрокосм],
  [
    - Человек — уменьшенная копия космоса, а не господин природы;
    - сущность — *разумная душа*, связывающая с божественным порядком;
    - вне полиса человек не реализуется: *zoon politikon*.

    #v(0.4cm)
    *Свойство:* существо, живущее по закону логоса и обретающее себя лишь среди других.
  ]
)

#oneColumnSlide(
  [Другие грани: язык и другой],
  [
    - Язык не описывает мир, а *строит* его — «дом бытия» (Хайдеггер);
    - «я» рождается только в речи, обращённой к другому;
    - человек становится собой через *признание* (Бахтин).

    #v(0.4cm)
    *Свойство:* существо, создающее мир в слове и обретающее себя в диалоге.
  ]
)

#twoColumnSlideWithRightImage(
  [Биология: человек как вид],
  [
    - *Homo sapiens* — один из приматов, не венец, а ветвь эволюции;
    - ни один анатомический признак не отделяет нас от животных однозначно;
    - биология описывает *вид*, но не отвечает, почему мы задаём вопрос о себе.

    *Свойство:* организм с высокоразвитой нервной системой.
  ],
  imageFilename: "evolution.png",
  weight: 40%,
)

#twoColumnSlideWithRightImage(
  [SOMA: разум без тела],
  [
    - сознание скопировано в машину — но это *новый субъект*, а не переселение души;
    - копия чувствует страх, вину, одиночество — и всё же она не оригинал;
    - человечность без тела и без другого рискует стать *замкнутой симуляцией*.

    *Свойство:* человеческий разум отдельно от человеческого тела всё ещё человек — но изоляция ставит под вопрос саму человечность.
  ],
  imageFilename: "SOMA.png",
  weight: 40%,
)

#twoColumnSlideWithRightImage(
  [The Talos Principle: разум, который становится человеком],
  [
    - ИИ проходит тесты, но человеком его делает *неповиновение*;
    - человечность не дана, а *достигается* — в акте свободного выбора;
    - выйти из рая, чтобы достичь истины, важнее, чем остаться в безопасности.

    *Свойство:* существо, которое становится собой через поступок и свободу.
  ],
  imageFilename: "The Talos Principle.png",
  weight: 40%,
)

#oneColumnSlide(
  [Заключение: Человек — это…],
  [
    Человек — это категория, отвечающая признакам:
    - признак телесности (но не сводимости к телу);
    - признак разумности (но не сводимости к разуму);
    - признак социальности (но не растворения в другом);
    - признак свободы (но не безответственной);
    - признак парадоксальности (не устранимый).

    Человек — парадокс на стыке измерений:
    - *биология* необходима, но не исчерпывает;
    - *разум* без тела и другого — пустая абстракция;
    - *свобода* не отменяет конечности и уязвимости.
  ]
)
