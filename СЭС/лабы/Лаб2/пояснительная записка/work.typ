#import "template/main.typ" as template

#show: template.main-settings

#template.numberlessHeader[Введение]

Целью работы является ознакомление с операционным усилителем (ОУ) и базовой схемой его включения — неинвертирующим усилителем; построение амплитудно-частотной характеристики (АЧХ) и определение граничных частот двумя способами:
#template.mark построение АЧХ по точкам с использованием генератора гармонического сигнала (генератора стандартных сигналов);
#template.mark с использованием генератора прямоугольных импульсов, анализируя искажения формы импульса и последующего расчёта граничных частот (косвенный экспресс-метод).


= ОПИСАНИЕ ЭКСПЕРИМЕНТАЛЬНОЙ УСТАНОВКИ

Принципиальная схема экспериментальной установки представлена на рисунке@схема.

#figure(
  image("images/схема усилителя.png", width: 80%),
  caption: [Схема усилителя],
) <схема>

#let elemC1 = 0.1
#let elemC2 = 0.01
#let elemR1 = 1
#let elemR2 = 4.7
#let elemR3 = 10
#let f01 = 3 // МГц

Значения элементов схемы:
#template.mark $C_1 = elemC1 "мкФ"$;
#template.mark $C_2 = elemC2 "мкФ"$;
#template.mark $R_1 = elemR1 "кОм"$;
#template.mark $R_2 = elemR2 "кОм"$;
#template.mark $R_3 = elemR3 "кОм"$;
#template.mark $f_01 = f01 "МГц"$ (взято из даташита TL084);
#template.mark $E_"ип" = ±10 "В"$.

= РЕЗУЛЬТАТЫ РАБОТЫ И ИХ АНАЛИЗ

== Теоретические характеристики усилителя

Коэффициент усиления в полосе частот:

#let terKu = elemR2 / elemR1 + 1
$ K_"u_теор" = R_2 / R_1 + 1 = elemR2 / elemR1 +1 = terKu $

Нижняя граничная частота:

#let terFLow = calc.round(1 / (2 * 3.14 * elemR3 * elemC1 / 1000))
$ f_"н_теор" = 1 / (2 pi R_3 C_1 ) = 1/(2 dot 3.14 dot elemR3 dot 10^(3) dot elemC1 dot 10^(-6)) = terFLow "Гц" $

Верхняя граничная частота по частоте единичного усиления:

#let terFHight = calc.round(f01 / terKu * 1000)
$ f_"в_теор" = f_01 / K_"u_теор" = (f01 "МГц") / terKu = terFHight "кГц" $

Верхняя граничная частота по RC-цепи:

#let terFHight = calc.round(1 / (2 * 3.14 * elemR2 * elemC2 / 1000))
$ f_"н_теор" = 1 / (2 pi R_2 C_2 ) = 1/(2 dot 3.14 dot elemR2 dot 10^(3) dot elemC2 dot 10^(-6)) = terFHight "Гц" $

Верхняя граничная частота будет ограничена RC-цепью, поскольку она наступает раньше.

== Анализ на основе АЧХ

Результаты измерений АЧХ усилителя представлены на рисунке@АЧХ.

#figure(
  image("images/built/АЧХ.svg", width: 80%),
  caption: [АЧХ усилителя],
) <АЧХ>

// По графику получено:
#let frecKu = 4.32
#let frecFLow = 133 // Гц
#let frecFHight = 4129 // кГц

По графику получены следующие величины:

#template.mark $K_"u_АЧХ" = frecKu$
#template.mark $f_"н_АЧХ" = frecFLow "Гц"$
#template.mark $f_"в_АЧХ" = frecFHight "кГц"$

Отклонение от теоретических составляют:

#let dev(theoretical, measured) = calc.abs(calc.round((measured - theoretical) / measured * 100, digits: 2))

#let dFrecKu = dev(terKu, frecKu)
$ delta K_u = abs(K_"u_теор" - K_"u_АЧХ") / K_"u_теор" = abs(terKu - frecKu) / terKu = dFrecKu%; $

#let dFrecFLow = dev(terFLow, frecFLow)
$ delta f_н = abs(f_"н_теор" - f_"н_АЧХ") / f_"н_теор" = abs(terFLow - frecFLow) / terFLow = dFrecFLow%; $

#let dFrecFHight = dev(terFHight, frecFHight)
$ delta f_в = abs(f_"в_теор" - f_"в_АЧХ") / f_"в_теор" = abs(terFHight - frecFHight) / terFHight = dFrecFHight%. $






== Анализ на основе искажения прямоугольного импульса

Осциллограмма выходного сигнала усилителя представлены на рисунке@осциллограмма.

#figure(
  image("images/built/осциллограмма.svg", width: 80%),
  caption: [Осциллограмма выходного сигнала],
) <осциллограмма>

// По осциллограмме получено
#let UHight = 1.52
#let Ulow = 1.157
#let Ti= 328.93

Нижняя граничная частота составляет:

#let ozcFLow = calc.round(calc.ln(UHight/Ulow) / (2 * 3.14 * Ti / 1000000))
$ f_н = ln(U_m/U_l) / (2 pi t_и) = ln(UHight/Ulow) / (2 dot 3.14 dot Ti dot 10^(-6)) = ozcFLow "Гц". $

Осциллограмма фронта выходного сигнала усилителя представлены на рисунке@осциллограмма_фронта.

#figure(
  image("images/built/осциллограмма нарастающего фронта.svg", width: 80%),
  caption: [Осциллограмма фронта выходного сигнала],
) <осциллограмма_фронта>

// По осциллограмме получено
#let tF = 82840.458

Верхняя граничная частота:

#let ozcFHight = calc.round(0.35 / (tF / 1000000000))
$ f_в = 0.35 / t_ф = 0.35 / (tF dot 10^(-9)) = ozcFHight "Гц". $

Отклонение от теоретических составляют:

#let dev(theoretical, measured) = calc.abs(calc.round((measured - theoretical) / measured * 100, digits: 2))

// #let dOzcKu = dev(terKu, ozcKu)
// $ delta K_u = abs(K_"u_теор" - K_"u_осц") / K_"u_теор" = abs(terKu - ozcKu) / terKu = dOzcKu% $

#let dOzcFLow = dev(terFLow, ozcFLow)
$ delta f_н = abs(f_"н_теор" - f_"н_осц") / f_"н_теор" = abs(terFLow - ozcFLow) / terFLow = dOzcFLow%; $

#let dFrecFHight = dev(terFHight, ozcFHight)
$ delta f_в = abs(f_"в_теор" - f_"в_АЧХ") / f_"в_теор" = abs(terFHight - ozcFHight) / terFHight = dFrecFHight%. $






#template.numberlessHeader[Заключение]

В процессе выполнения лабораторной работы было проведено исследование неинвертирующего усилителя на базе интегральной операционной схемы.

Были получены следующие значения:

#let devOzcFLow = dev(terFLow, ozcFLow)
#let devFHight = dev(ozcFHight, frecFHight)

#figure(
  table(
    columns: 4,
    [Параметр], [Теоретическое], [По АЧХ], [По импульсу],
    [$K_u$     ], [#terKu    ], [#frecKu     , #dFrecKu %     ], [—         , —             ],
    [$f_н$,  Гц], [#terFLow  ], [#frecFLow   , #dFrecFLow %   ], [#ozcFLow  , #devOzcFLow % ],
    [$f_в$, Гц], [#terFHight], [#frecFHight , #dFrecFHight  %], [#ozcFHight, #devFHight %  ],
  ),
) <сводная_таблица>
