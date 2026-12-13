#let utilities-settings(body) = {
  show "—": "–" // Замена отвратительно длинного тире на среднее тире.

  show par: it => {
    show regex("(^|[\s«(„\[—–-])([а-яА-ЯёЁa-zA-Z]{1,3}) "): it => {
      it.text.slice(0, -1) + "\u{00A0}" // Неразрывный пробел после коротких слов.
    }
    it
  }

  body
}

#let emptyLine = v(1.5em)