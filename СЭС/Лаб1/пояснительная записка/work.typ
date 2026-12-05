#import "template/main.typ" as template

#show: template.main-settings

#template.numberlessHeader[Введение]

Целью работы является ознакомление с операционным усилителем (ОУ) и базовой схемой его включения — инвертирующим усилителем; построение амплитудно-частотной характеристики (АЧХ) и определение граничных частот двумя способами:
#template.mark построение АЧХ по точкам с использованием генератора гармонического сигнала (генератора стандартных сигналов);
#template.mark с использованием генератора прямоугольных импульсов, анализируя искажения формы импульса и последующего расчёта граничных частот (косвенный экспресс-метод).


= ОПИСАНИЕ ЭКСПЕРИМЕНТАЛЬНОЙ УСТАНОВКИ

Принципиальная схема экспериментальной установки представлена на рисунке@схема.

#figure(
  image("images/схема усилителя.png", width: 80%),
  caption: [Схема усилителя],
) <схема>

#let elemC = 0.1
#let elemR1 = 3.2
#let elemR2 = 10
#let elemR3 = 10

Значения элементов схемы:
#template.mark $C = elemC "мкФ"$;
#template.mark $R_1 = elemR1 "кОм"$;
#template.mark $R_2 = elemR2 "кОм"$;
#template.mark $R_3 = elemR3 "кОм"$;
#template.mark $E_"ип" = ±10 "В"$.

= РЕЗУЛЬТАТЫ РАБОТЫ И ИХ АНАЛИЗ

== Теоретические характеристики усилителя

Коэффициент усиления в полосе частот:

#let terKu = elemR2 / elemR1
$ K_u = R_2 / R_1 = elemR2 / elemR1 = terKu $

Нижняя граничная частота:

#let terfLow = calc.round(1 / (2 * 3.14 * elemR1 * elemC / 1000))
$ f_н = 1 / (2 pi R_1 C ) = 1/(2 dot 3.14 dot elemR1 dot 10^(3) dot elemC dot 10^(-6)) = terfLow $


== Анализ на основе АЧХ

Результаты измерений АЧХ усилителя представлены на рисунке@АЧХ.

#figure(
  image("images/built/АЧХ.svg", width: 80%),
  caption: [АЧХ усилителя],
) <АЧХ>

// По графику получено:
#let frecKu = 2.8
#let frecFLow = 487
#let frecFHight = 941900

По графику получены следующие величины:

#template.mark $K_u = frecKu$
#template.mark $f_н = frecFLow "Гц"$
#template.mark $f_в = frecFHight "Гц"$

== Анализ на основе искажения прямоугольного импульса

Осциллограмма выходного сигнала усилителя представлены на рисунке@осциллограмма.

#figure(
  image("images/built/осциллограмма.svg", width: 80%),
  caption: [Осциллограмма выходного сигнала],
) <осциллограмма>

// По осциллограмме получено
#let UHight = 2.563
#let Ulow = 0.539
#let Ti= 498.337

Нижняя граничная частота составляет:

#let ozcFLow = calc.round(calc.ln(UHight/Ulow) / (2 * 3.14 * Ti / 1000000))
$ f_н = ln(U_m/U_l) / (2 pi t_и) = ln(UHight/Ulow) / (2 dot 3.14 dot Ti dot 10^(-6)) = ozcFLow "Гц" $

Осциллограмма фронта выходного сигнала усилителя представлены на рисунке@осциллограмма_фронта.

#figure(
  image("images/built/осциллограмма нарастающего фронта.svg", width: 80%),
  caption: [Осциллограмма фронта выходного сигнала],
) <осциллограмма_фронта>

// По осциллограмме получено
#let tF = 430.8

Верхняя граничная частота:

#let ozcFHight = calc.round(0.35 / (tF / 1000000000))
$ f_в = 0.35 / t_ф = 0.35 / (tF dot 10^(-9)) = ozcFHight "Гц" $





#template.numberlessHeader[Заключение]

В процессе выполнения лабораторной работы было проведено исследование инвертирующего усилителя на базе интегральной операционной схемы.

Были получены следующие значения:

#let dev(theor, measured) = calc.abs(calc.round((measured - theor) / measured * 100, digits: 2))

#let devKu   = dev(terKu, frecKu)
#let devFLow = dev(terfLow, frecFLow)
#let devOzcFLow = dev(terfLow, ozcFLow)
#let devFHight = dev(ozcFHight, frecFHight)

#figure(
  table(
    columns: 4,
    [Параметр], [Теоретическое], [По АЧХ], [По осциллограмме],
    [$K_u$    ], [#terKu  ], [#frecKu     , #devKu %  ], [—         , —             ],
    [$f_н$, Гц], [#terfLow], [#frecFLow   , #devFLow %], [#ozcFLow  , #devOzcFLow % ],
    [$f_в$, Гц], [—       ], [#frecFHight , —         ], [#ozcFHight, #devFHight %  ],
  ),
) <сводная_таблица>
