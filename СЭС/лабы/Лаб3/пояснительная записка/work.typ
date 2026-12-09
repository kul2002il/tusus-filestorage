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

#let elemC1 = 1
#let elemR1 = 3.2
#let elemR2 = 10
#let elemR3 = 10
#let elemR4 = 2.2
#let f01 = 4 // МГц

Значения элементов схемы:
#template.mark $C = elemC1 "мкФ"$;
#template.mark $R_1 = elemR1 "кОм"$;
#template.mark $R_2 = elemR2 "кОм"$;
#template.mark $R_3 = elemR3 "кОм"$;
#template.mark $R_4 = elemR4 "кОм"$;
#template.mark $f_01 = f01 "МГц"$ (взято из даташита TL084);
#template.mark $E_"ип" = ±10 "В"$.




#let dev(theoretical, measured) = calc.abs(calc.round((measured - theoretical) / measured * 100, digits: 2))

= РЕЗУЛЬТАТЫ РАБОТЫ И ИХ АНАЛИЗ

== Теоретические характеристики усилителя

Коэффициент усиления в полосе частот:

#let terKu = calc.round(elemR3 / (elemR4 + elemR3) * (elemR2 / elemR1 + 1), digits: 2)
$ K_"u_теор" =R_3 / (R_4 + R_3) * (R_2 / R_1 + 1) = elemR3 / (elemR4 + elemR3) * (elemR2 / elemR1 + 1) = terKu $

Нижняя граничная частота:

#let terFLow = calc.round(1 / (2 * 3.14 * elemR1 * elemC1 / 1000))
$ f_"н_теор" = 1 / (2 pi R_1 C ) = 1/(2 dot 3.14 dot elemR1 dot 10^(3) dot elemC1 dot 10^(-6)) = terFLow "Гц" $

Верхняя граничная частота по частоте единичного усиления:

#let terFHight = calc.round(f01 / terKu * 1000)
$ f_"в_теор" = f_01 / K_"u_теор_ОУ" = (f01 "МГц") / terKu = terFHight "кГц" $

Расчёт смещения:
#let Upost = calc.round(10 * elemR4 / (elemR4 + elemR3), digits: 2)
$ U_"пост_теор" = E_"ип" R_3 / (R_4 + R_3) = 10 dot elemR4 / (elemR4 + elemR3) = Upost $

== Анализ постоянного смещения на основе осциллограмм
Осциллограмма выходного напряжения со смещением представлена на рисунке@син.

#figure(
  image("images/built/осциллограмма со смещением.svg", width: 80%),
  caption: [Осциллограмма выходного напряжения],
) <син>

#let ozcUpost = 1.769

Постоянная составляющая была получена как среднее арифметическое напряжений верхнего и нижнего пика. Напряжение составляет $U_"пост_осц" = ozcUpost В$.

#let dUpost = dev(Upost, ozcUpost)

Отклонение от теоретического составляет:

$ delta U_"пост" = abs(U_"пост_теор" - U_"пост_осц") / U_"пост_теор" = abs(Upost - ozcUpost) / Upost = dUpost%. $




== Анализ на основе АЧХ

Результаты измерений АЧХ усилителя представлены на рисунке@АЧХ.

#figure(
  image("images/built/АЧХ.svg", width: 80%),
  caption: [АЧХ усилителя],
) <АЧХ>

// По графику получено:
#let frecKu = 3.15
#let frecFLow = 51.1 // Гц
#let frecFHight = 1234 // кГц

По графику получены следующие величины:

#template.mark $K_"u_АЧХ" = frecKu$
#template.mark $f_"н_АЧХ" = frecFLow "Гц"$
#template.mark $f_"в_АЧХ" = frecFHight "кГц"$

Отклонение от теоретических составляют:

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
#let UHight = 2.698 - Upost
#let Ulow = 2.584 - Upost
#let Ti= 500.656

Нижняя граничная частота составляет (c учетом постоянного напряжения смещения #Upost В):

#let ozcFLow = calc.round(calc.ln(UHight/Ulow) / (2 * 3.14 * Ti / 1000000))
$ f_н = ln(U_m/U_l) / (2 pi t_и) = ln(UHight/Ulow) / (2 dot 3.14 dot Ti dot 10^(-6)) = ozcFLow "Гц". $

Осциллограмма фронта выходного сигнала усилителя представлены на рисунке@осциллограмма_фронта.

#figure(
  image("images/built/осциллограмма нарастающего фронта.svg", width: 80%),
  caption: [Осциллограмма фронта выходного сигнала],
) <осциллограмма_фронта>

// По осциллограмме получено
#let tF = 353.25

Верхняя граничная частота:

#let ozcFHight = calc.round(0.35 / (tF / 1000000))
$ f_в = 0.35 / t_ф = 0.35 / (tF dot 10^(-9)) = ozcFHight "кГц". $

Отклонение от теоретических составляют:

#let dev(theoretical, measured) = calc.abs(calc.round((measured - theoretical) / measured * 100, digits: 2))

// #let dOzcKu = dev(terKu, ozcKu)
// $ delta K_u = abs(K_"u_теор" - K_"u_осц") / K_"u_теор" = abs(terKu - ozcKu) / terKu = dOzcKu% $

#let dOzcFLow = dev(terFLow, ozcFLow)
$ delta f_н = abs(f_"н_теор" - f_"н_осц") / f_"н_теор" = abs(terFLow - ozcFLow) / terFLow = dOzcFLow%; $

#let dOzcFHight = dev(terFHight, ozcFHight)
$ delta f_в = abs(f_"в_теор" - f_"в_АЧХ") / f_"в_теор" = abs(terFHight - ozcFHight) / terFHight = dOzcFHight%. $






#template.numberlessHeader[Заключение]

В процессе выполнения лабораторной работы было проведено исследование неинвертирующего усилителя на базе интегральной операционной схемы.

Были получены следующие значения:

#figure(
  table(
    columns: 4,
    [Параметр], [Теоретическое], [По АЧХ], [По импульсу],
    [$K_u$     ], [#terKu    ], [#frecKu     , #dFrecKu %     ], [—         , —             ],
    [$f_н$,  Гц], [#terFLow  ], [#frecFLow   , #dFrecFLow %   ], [#ozcFLow  , #dOzcFLow % ],
    [$f_в$, Гц], [#terFHight], [#frecFHight , #dFrecFHight  %], [#ozcFHight, #dOzcFHight %  ],
  ),
) <сводная_таблица>

Постоянное смещение выходного напряжения:

#template.mark $U_"пост_теор" = Upost;$
#template.mark $U_"пост_осц" = ozcUpost;$
#template.mark $delta U_"пост" = dUpost%.$
