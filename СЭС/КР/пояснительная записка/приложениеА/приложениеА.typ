#import "../template/main.typ" as template

#show: template.main-settings

#set page(
  paper: "a3",
  flipped: true,
)

#counter(heading).update(0)

#heading(level: 1)[Приложение А\
(обязательное)\
СХЕМА ЭЛЕКТРИЧЕСКАЯ ПРИНЦИПИАЛЬНАЯ]

#align(image("Генератор сигналов.pdf", width: 82%), center)