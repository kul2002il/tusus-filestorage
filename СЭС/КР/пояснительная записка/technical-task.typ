#import "template/main.typ" as template

#show: template.main-settings

#template.university

#template.facility-KUDR

#template.tileListExecutors[
«УТВЕРЖДАЮ»

Зав. каф. КУДР

#template.signature Артищев С.А.

#template.date([2026])
]

#template.emptyLine

#template.titleCenter[
ЗАДАНИЕ

на курсовой проект по дисциплине «Схемотехника электронных средств»

Студенту группы 234-2, Кулманакову Илье Владимировичу
]

#template.startList()
#template.increment(1) Тема проекта: Функциональный генератор импульсов
#template.increment(1) Срок сдачи работы на кафедру #template.date([2026])
#template.increment(1) Цель проекта: Овладеть расчётом и модельными исследованиями многофункционального генератора на операционных усилителях.
#template.increment(1) Исходные данные для проектирования:
#template.mark выдаваемые сигналы: прямоугольный, треугольный, синусоидальный
#template.mark для прямоугольного импульса регулировка скважности следования импульсов от 1,1 до 10;
#template.mark для треугольного импульса регулировка отношение времени нарастания к длительности импульса от 0,1 до 0,9;
#template.mark регулировка периода импульсов в пределах от 50 мкс до 0,5 с;
#template.mark регулировка амплитуды импульсов в пределах от 0В до 10В;
#template.mark регулировка постоянной составляющей выхода от -10В до 10В;
#template.mark нагрузка: активное сопротивление 1кОм.
#template.increment(1) Вопросы, подлежащие разработке:
#template.increment(2) Анализ известных схем генераторов по литературным источникам.
#template.increment(2) Выбор схемы генератора. Описание работы с применением временных диаграмм.
#template.increment(2) Расчёт элементов принципиальной схемы генератора.
#template.increment(2) Модельные экспериментальные исследования характеристик генератора с использованием прикладной программы.
#template.increment(1) Содержание пояснительной записки:
#template.increment(2) Титульный лист.
#template.increment(2) Лист задания с подписью преподавателя
#template.increment(2) Содержание
#template.increment(2) Введение
#template.increment(2) Анализ известных схем генераторов по литературным источникам.
#template.increment(2) Выбор схемы генератора. Описание работы с применением временных диаграмм.
#template.increment(2) Расчёт элементов принципиальной схемы генератора.
#template.increment(2) Экспериментальные исследования характеристик генератора.
#template.increment(2) Выводы по работе. Заключение.
#template.increment(1) Графический материал:
#template.increment(2) Принципиальная схема генератора.
#template.increment(2) Временные диаграммы работы генератора.
#template.increment(2) Характеристики генератора, временные эпюры, полученные с применением исследований на модели.

#template.emptyLine

#block(breakable: false, grid(
  columns: (10cm, 6cm),
  column-gutter: 0em,
  row-gutter: 1.5em,
  [Дата выдачи задания], [#template.date([2026])],
  [Подпись руководителя], [#template.signature Филатов А.В.],
  [Подпись студента], [#template.signature Кулманаков И.В.],
))

#pagebreak()