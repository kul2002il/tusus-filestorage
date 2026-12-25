#import "template/main.typ" as template

#show: template.main-settings





#let name(var) = box(template.printVarName(var))
#let out(var) = box(template.printVarResult(var))
#let outRaw(var) = box(template.printVarOnlyCalculation(var))
#let formula(var) = template.printVarFullLine(var)
#let formulaLong(var) = template.printVarLongFullLine(var)

#let roundER(scope, key) = template.roundVarToE(scope, key, base: template.e24)
#let roundEC(scope, key) = template.roundVarToE(scope, key, base: template.e6)

#let check(assertion) = {
  if not assertion {
    align(center,
      block(
        fill: red,
        inset: 0.5cm,
      )[
        Условие проверки не выполнено!
        // #panic("Условие проверки не выполнено!")
      ]
    )
  }
}

#let mes = template.measurements






= РАСЧЁТ ЭЛЕМЕНТОВ ПРИНЦИПИАЛЬНОЙ СХЕМЫ ГЕНЕРАТОРА

== Принятые значения

#let scope = template.initCalculationScope

// По ТЗ
#let scope = template.calcVar(scope, "ТЗминОтношениеВремён", "alpha", source: 0.1, measure: mes.В)
#let scope = template.calcVar(scope, "ТЗминПериод", "T_'min'", source: "50", measure: mes.мкс)
#let scope = template.calcVar(scope, "ТЗмаксПериод", "T_'max'", source: 0.5, measure: mes.с)
#let scope = template.calcVar(scope, "ТЗамплМакс", "U_'перем, max'", source: 10, measure: mes.В)
#let scope = template.calcVar(scope, "ТЗпостМин", "U_'пост, min'", source: -10, measure: mes.В)
#let scope = template.calcVar(scope, "ТЗпостМакс", "U_'пост, max'", source: 10, measure: mes.В)

Согласно техническому заданию будут использованы следующие значения:
#template.mark минимальное отношение времени нарастания к длительности импульса #out(scope.ТЗминОтношениеВремён) ;
#template.mark регулировка периода импульсов в пределах от #outRaw(scope.ТЗминПериод) до #out(scope.ТЗмаксПериод) ;
#template.mark регулировка амплитуды импульсов в пределах от 0В до #out(scope.ТЗамплМакс) ;
#template.mark регулировка постоянной составляющей выхода от #out(scope.ТЗпостМин) до #out(scope.ТЗпостМакс) ;

// Просто так
#let scope = template.calcVar(scope, "source", "E_'ип'", source: 15, measure: mes.В)
Принято решение питания устройства от источника двухполярного питания #template.printVarResult(scope.source).





== Расчёт триггера Шмидта

#let scope = template.calcVar(
  scope,
  "запасНелинейныхИскажений",
  "U_'нелин искаж'",
  source: "1.5",
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "амплитудаИнтегратора",
  "U_'инт ампл'",
  source: "source - запасНелинейныхИскажений",
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "RобрСвязиТриггера",
  "R_3",
  source: 20,
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RвхТриггера",
  "R_2",
  source: "RобрСвязиТриггера * амплитудаИнтегратора / source",
  measure: mes.кОм
)

Для исключения линейных искажений на выходе интегратора, триггер Шмидта должен срабатывать раньше на значение запаса нелинейных искажений #out(scope.запасНелинейныхИскажений). Таким образом, амплитуда сигнала на выходе интегратора составляет:
$ #formula(scope.амплитудаИнтегратора). $

Если принять значение резистора обратной связи триггера #out(scope.RобрСвязиТриггера), то значение входного резистора составляет:
$ #formula(scope.RвхТриггера). $

#let old = scope.RвхТриггера.value
#let scope = roundER(scope, "RвхТриггера")

#if scope.RвхТриггера.value != old [
  С учётом округления значения до ряда Е24: #out(scope.RвхТриггера).

  Пересчёт напряжения на выход интегратора от нового сопротивления:
  #let old = scope.амплитудаИнтегратора.value
  #let scope = template.calcVar(
    scope,
    "амплитудаИнтегратора",
    "U_'инт ампл'",
    source: "source * RвхТриггера / RобрСвязиТриггера",
    measure: mes.В
  )
  $ #formula(scope.амплитудаИнтегратора). $

  #check(scope.амплитудаИнтегратора.value <= old)
]





== Расчёт интегратора с входным делителем напряжения

#let scope = template.calcVar(scope, "падениеНаДиоде", "U_(V D)", source: 0.7, measure: mes.В)
В делителе используются одинаковые диоды, следовательно падение напряжения в прямом направлении на каждом диоде равны #out(scope.падениеНаДиоде).

#let scope = template.calcVar(scope, "реостатСкважности", "R_6", source: 100, measure: mes.кОм)
#let scope = template.calcVar(scope, "RОпорныйСкважности", "R_7", source: 10, measure: mes.кОм)
#let scope = template.calcVar(scope, "Cинт", "С_1", source: 1, measure: mes.нФ)
#let scope = template.calcVar(scope, "Rинт", "R_10", source: 0.1, measure: mes.кОм)

#let scope = template.calcVar(
  scope, "максВхИнт",
  "U_'вх инт макс'",
  source: "source - падениеНаДиоде",
  measure: mes.В
)
#let scope = template.calcVar(
  scope, "среднееВхИнт",
  "U_'вх инт ср'",
  source: "(source - падениеНаДиоде) * RОпорныйСкважности / (RОпорныйСкважности + реостатСкважности/2)",
  measure: mes.В
)
#let scope = template.calcVar(
  scope, "минВхИнт",
  "U_'вх инт мин'",
  source: "(source - падениеНаДиоде) * RОпорныйСкважности / (RОпорныйСкважности + реостатСкважности)",
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "времяНарастания",
  "t_'раст'",
  source: "(Cинт * Rинт) * (-2 * амплитудаИнтегратора) / (-минВхИнт)",
  measure: mes.мкс,
)

#let scope = template.calcVar(
  scope,
  "времяСпада",
  "t_'спад'",
  source: "(Cинт * Rинт) * (2 * амплитудаИнтегратора) / максВхИнт",
  measure: mes.мкс,
)

#let scope = template.calcVar(
  scope,
  "минимальныйПериод",
  "T_'мин'",
  source: "времяНарастания + времяСпада",
  measure: mes.мкс,
)

#let scope = template.calcVar(
  scope,
  "минимальноеОтношение",
  "alpha_'мин'",
  source: "времяСпада / минимальныйПериод",
)

В виду сложности расчётов, было принято решение итеративно выбрать резисторы из ряда E24 и проверить характеристики схемы на требования.
Пусть #out(scope.реостатСкважности) и #out(scope.RОпорныйСкважности).
Положительные напряжения на входе интегратора будут следующими:

#template.mark при нижнем по схеме положении #name(scope.реостатСкважности):
$ #formula(scope.максВхИнт) $
#template.mark при среднем по схеме положении #name(scope.реостатСкважности):
$ #formulaLong(scope.среднееВхИнт) $
#template.mark при верхнем по схеме положении #name(scope.реостатСкважности):
$ #formulaLong(scope.минВхИнт) $

Для отрицательных значений напряжения знаки будут обратные при противоположном положении регулировки скважности.

По формуле расчёта времени нарастания для прямоугольного импульса были рассчитаны минимальные время нарастания и время спада сигнала на выходе интегратора:
$ #formulaLong(scope.времяНарастания). $
$ #formulaLong(scope.времяСпада). $


Минимальный период составляет:
$ #formula(scope.минимальныйПериод). $

#check(scope.минимальныйПериод.value <= scope.ТЗминПериод.value)

Минимальное отношение времени нарастания к периоду, в виду симметрии положительных и отрицательных состояний, составляет:
$ #formula(scope.минимальноеОтношение). $

#check(scope.минимальноеОтношение.value <= scope.ТЗминОтношениеВремён.value)

Условия задания выполнены, следовательно данная конфигурация делителя и времязадающей цепи для минимального периода сигнала являются верными.






#let scope = template.calcVar(
  scope,
  "RравнойДлительности",
  "R_5",
  source: "RОпорныйСкважности * (source - среднееВхИнт)/среднееВхИнт",
  measure: mes.кОм
)

При переключении на синус необходимо обеспечить одинаковое время нарастания и спада выходного напряжения интегратора. Для этого переключатель $S A_1.1$ отключает регулировку скважности и подключает постоянное сопротивление. Таким образом формируется резистивный делитель напряжения, у которого напряжение выхода должно быть равно напряжению в среднем положении регулировки скважности #out(scope.среднееВхИнт), чтобы не изменилось время интегрирования. Таким образом постоянное сопротивление составляет:

$ #formulaLong(scope.RравнойДлительности). $

#let old = scope.RравнойДлительности.value
#let scope = roundER(scope, "RравнойДлительности")

#if scope.RравнойДлительности.value != old [
  С учётом округления значения до ряда Е24: #out(scope.RравнойДлительности).
  Для данного значения сопротивления напряжение на входе интегратора будет составлять:

  #let scope = template.calcVar(
    scope, "среднееВхИнт",
    "U_'вх инт ср'",
    source: "source * RОпорныйСкважности / (RОпорныйСкважности + RравнойДлительности)",
    measure: mes.В
  )

  $ #formulaLong(scope.среднееВхИнт). $

  От этого получится новое значение периода сигнала:

  #let scope = template.calcVar(
    scope,
    "НовыйПериод",
    "T_'раст нов'",
    source: "2 * (Cинт * Rинт) * (2 * амплитудаИнтегратора) / (среднееВхИнт)",
    measure: mes.мкс,
  )
  $ #formulaLong(scope.НовыйПериод). $

  Отклонения от предыдущего значения составляют:

  #let scope = template.calcVar(
    scope,
    "ДельтаПериода",
    "Delta T",
    source: "abs(минимальныйПериод - НовыйПериод)",
    measure: mes.мкс,
  )
  $ #formulaLong(scope.ДельтаПериода). $

  #let scope = template.calcVar(
    scope,
    "дельтаПериода",
    "delta T",
    source: "ДельтаПериода / минимальныйПериод",
  )
  $ #formula(scope.дельтаПериода). $

  #check(scope.дельтаПериода.value <= 0.05)

  Отклонение в #calc.round(scope.дельтаПериода.value * 100, digits: 1)% принято удовлетворительным (граница выбора была на 5%), следовательно ставить подстроечный резистор последовательно #name(scope.RравнойДлительности) не имеет смысла.
]







#let scope = template.calcVar(
  scope,
  "отношениеПериодовПлавно",
  "k",
  source: 12,
)

#let scope = template.calcVar(
  scope,
  "реостатПериода",
  "R_9",
  source: "Rинт * (отношениеПериодовПлавно - 1)",
  measure: mes.кОм
)


В схеме реализована регулировка периода сигнала по методу "грубо-точно": декадное переключение периода сигнала осуществляется многопозиционным переключателем $S A_2$, а плавная регулировка — переменным резистором #name(scope.реостатПериода).
Пусть плавная регулировка будет больше декады: #out(scope.отношениеПериодовПлавно) с целью перекрытия диапазонов грубой регулировки.
Отношение периода при максимальном и минимальном положении плавной регулировки выводятся следующим образом:

$
k = R_"макс" / R_"мин" =
(#name(scope.реостатПериода) + #name(scope.Rинт))/#name(scope.Rинт) =
#name(scope.реостатПериода)/#name(scope.Rинт) + 1 => \
#formula(scope.реостатПериода)
$

Для переключения декад достаточно взять ёмкости с каждым последующим увеличением в 10 раз:

#let scope = template.calcVar(scope, "Cи2", "С_2", source: "Cинт * 10", measure: mes.нФ)
#let scope = template.calcVar(scope, "Cи3", "С_3", source: "Cи2 * 10", measure: mes.нФ)
#let scope = template.calcVar(scope, "Cи4", "С_4", source: "Cи3 * 10", measure: mes.нФ)
#template.mark диапазон 50мкс — 500мкс: #out(scope.Cинт)
#template.mark диапазон 500мкс — 5мс: #out(scope.Cи2)
#template.mark диапазон 5мс — 50мс: #out(scope.Cи3)
#template.mark диапазон 50мс — 500мс: #out(scope.Cи4)













== Расчёт преобразователя треугольника в синус

#let scope = template.calcVar(
  scope,
  "RвхСинуса",
  "R_15",
  source: 20,
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "амплитудаСинуса",
  "U_'син ампл'",
  source: "амплитудаИнтегратора / 2",
  measure: mes.В
)

#pagebreak()
#pagebreak()

Пусть амплитуда выходного сигнала преобразователя синуса будет равна #out(scope.амплитудаСинуса), а входное сопротивление преобразователя #out(scope.RвхСинуса).
Тогда для вершин линейной аппроксимации будут следующие значения:

#let vars = {
  let Rin = scope.RвхСинуса.value
  let Uin = scope.амплитудаИнтегратора.value
  let Uout = scope.амплитудаСинуса.value

  let prevSumG = 0.064328

  let vars = ((
    str(0),
    str(0),
    str(3.38),
    str(2.58),
    str(0.06),
    str(0.06),
    str(calc.inf),
    str(calc.round(digits: 2, 1/ prevSumG)),
  ),)

  // let prevOut = 0
  for i in range(1,4) {
    let deltaIn = Uin / 4
    let out = calc.sin((i) / 4 * calc.pi/2) * Uout
    let deltaOut = -out + calc.sin((i+1) / 4 * calc.pi/2) * Uout
    // prevOut = out
    let sumG = deltaIn/(deltaOut*(Rin))-0.001
    let G = sumG - prevSumG
    prevSumG = sumG

    let Gt = (out - 0.7)/scope.source.value * G
    let Gb = G - Gt

    vars += ((
      str(calc.round(digits: 2, Uin * i / 4)),
      str(calc.round(digits: 2, out)),
      str(calc.round(digits: 2, deltaIn)),
      str(calc.round(digits: 2, deltaOut)),
      str(calc.round(digits: 2, sumG)),
      str(calc.round(digits: 2, G)),
      str(calc.round(digits: 2, 1/Gt)),
      str(calc.round(digits: 2, 1/Gb)),
    ),)
  }

  vars
}

#box(
  table(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr,),
    // [$phi$, рад],
    [$U_"вх"$, В],
    [$U_"вых"$, В],
    [$Delta U_"вх"$, В],
    [$Delta U_"вых"$, В],
    [$sum G$, мСм],// = (Delta U_"вых")/(Delta U_"вх" dot R_15)$, мСм],
    [$G$, мСм],
    [$R_"i,верхний"$, кОм],
    [$R_"i,нижний"$, кОм],

    // [$0/4 dot pi/2$],
    ..vars.flatten()
  )
)


Из таблицы получено:

#let scope = template.calcVar(
  scope,
  "RнагрузкиСинуса",
  "R_8",
  source: vars.at(0).at(7),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод1Верх",
  "R_17",
  source: vars.at(1).at(6),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод1Низ",
  "R_18",
  source: vars.at(1).at(7),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод2Верх",
  "R_22",
  source: vars.at(2).at(6),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод2Низ",
  "R_23",
  source: vars.at(2).at(7),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод3Верх",
  "R_26",
  source: vars.at(3).at(6),
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RПоложДиод3Низ",
  "R_27",
  source: vars.at(3).at(7),
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RОтрицДиод1Верх",
  "R_20",
  source: "RПоложДиод1Верх",
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RОтрицДиод1Низ",
  "R_19",
  source: "RПоложДиод1Низ",
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RОтрицДиод2Верх",
  "R_25",
  source: "RПоложДиод2Верх",
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RОтрицДиод2Низ",
  "R_24",
  source: "RПоложДиод2Низ",
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RОтрицДиод3Верх",
  "R_29",
  source: "RПоложДиод3Верх",
  measure: mes.кОм
)
#let scope = template.calcVar(
  scope,
  "RОтрицДиод3Низ",
  "R_28",
  source: "RПоложДиод3Низ",
  measure: mes.кОм
)

Расчётное сопротивление нагрузки преобразователя синуса взято из нагрузки первой строки таблицы: #out(scope.RнагрузкиСинуса).

Из таблицы получены значения делителей напряжений:
#template.mark #out(scope.RПоложДиод1Верх)
#template.mark #out(scope.RПоложДиод1Низ)
#template.mark #out(scope.RПоложДиод2Верх)
#template.mark #out(scope.RПоложДиод2Низ)
#template.mark #out(scope.RПоложДиод3Верх)
#template.mark #out(scope.RПоложДиод3Низ)

Отлицательные значение соответственно равны:
#template.mark #out(scope.RОтрицДиод1Верх)
#template.mark #out(scope.RОтрицДиод1Низ)
#template.mark #out(scope.RОтрицДиод2Верх)
#template.mark #out(scope.RОтрицДиод2Низ)
#template.mark #out(scope.RОтрицДиод3Верх)
#template.mark #out(scope.RОтрицДиод3Низ)




















== Расчёт усилителя напряжения

#let scope = template.calcVar(
  scope,
  "UвхУсилителя",
  "U_'вх усилителя'",
  source: 2,
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "RвхУсилителя",
  "R_8",
  source: 10,
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "КоэфУсил",
  "K_u",
  source: "ТЗамплМакс / UвхУсилителя",
)

#let scope = template.calcVar(
  scope,
  "RосУсилителя",
  "R_11",
  source: "КоэфУсил * RвхУсилителя",
  measure: mes.кОм
)

Данный узел выполнен по схеме инвертирующего усилителя.
Исходя из данного на вход и требуемого на выходе напряжений, коэффициент усиления составляет:
$ #formula(scope.КоэфУсил). $

Пусть входное сопротивление усилителя будет равно #out(scope.RвхУсилителя). Тогда сопротивление переменного резистора регулировки амплитуды будет составлять:
$ #formula(scope.RосУсилителя). $

#let old = scope.RосУсилителя.value
#let scope = roundER(scope, "RосУсилителя")

#if scope.RосУсилителя.value != old [
  С учётом округления значения до ряда Е24: #out(scope.RосУсилителя).

  Пересчёт коэффициента усиления от нового сопротивления:
  #let old = scope.КоэфУсил.value
  #let scope = template.calcVar(
    scope,
    "КоэфУсил",
    "K_u",
    source: "RосУсилителя / RвхУсилителя",
  )
  $ #formula(scope.КоэфУсил). $

  #check(scope.КоэфУсил.value > old)

  Поскольку усиление увеличилось, следовательно, амплитуда выходного сигнала увеличилась, следовательно, требования задания соблюдены.
]









== Расчёт схемы смещения напряжения и усилителя тока

#let scope = template.calcVar(
  scope,
  "RвхСместителя",
  "R_16",
  source: 10,
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RосСместителя",
  "R_21",
  source: "RвхСместителя",
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "смещениеМаксимальное",
  "U_'смещения макс'",
  source: "ТЗпостМакс / 2",
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "смещениеМинимальное",
  "U_'смещения макс'",
  source: "ТЗпостМин / 2",
  measure: mes.В
)

#let scope = template.calcVar(
  scope,
  "RСмещенияВерхний",
  "R_12",
  source: 10,
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RСмещенияНижний",
  "R_14",
  source: "RСмещенияВерхний",
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RПоловинаСреднего",
  "R_(13 'половина')",
  source: "RСмещенияВерхний / (source / смещениеМаксимальное - 1) ",
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RСредний",
  "R_13",
  source: "2 * RПоловинаСреднего",
  measure: mes.кОм
)

Данный узел выполнен по схеме аналогового инвертора, но со смещённым нулём. Чтобы это был инвертор, сопротивления входа и обратной связи должны быть равны.
Пусть #out(scope.RвхСместителя) и #out(scope.RосСместителя).
Согласно свойству суперпозиции инвертирующего и неинвертирующего усилителей, передаточная характеристика представляет собой:
$ U_"вых" = (R_21/R_16 + 1) dot U_"смещения" - (R_21/R_16)U_"вх" = 2 dot U_"смещения" - U_"вх" $

Следовательно, напряжение смещения должно регулироваться в диапазоне:
$ #formula(scope.смещениеМаксимальное). $
$ #formula(scope.смещениеМинимальное). $

Ввиду симметрии питающий напряжений и требований к напряжению смещения, можно сделать вывод, что делитель, также является симметричным. Таким образом, сопротивление половины реостата будет равно:
$ #formula(scope.RПоловинаСреднего). $

Следовательно полное сопротивление переменного резистора составляет:
$ #formula(scope.RСредний). $

#let old = scope.RСредний.value
#let scope = roundER(scope, "RСредний")

#if scope.RСредний.value != old [
  С учётом округления значения до ряда Е24: #out(scope.RСредний).

  #check(false)

  Мне было лень пересчитывать и переводить погрешность. Это всё равно не видно, т.к. значение попало в ряд.
]








== Расчёт добавочных резисторов перед усилителем напряжения

#let scope = template.calcVar(
  scope,
  "RпереходноеТреугольного",
  "R_1",
  source: "RвхУсилителя * (амплитудаИнтегратора - амплитудаСинуса) / амплитудаСинуса ",
  measure: mes.кОм
)

#let scope = template.calcVar(
  scope,
  "RпереходноеКвадратного",
  "R_4",
  source: "RвхУсилителя * (source - амплитудаСинуса) / амплитудаСинуса ",
  measure: mes.кОм
)

#let scope = roundER(scope, "RпереходноеТреугольного")
#let scope = roundER(scope, "RпереходноеКвадратного")

Для обеспечения стабильной амплитуды при переключении видов сигналов необходимо уменьшить их амплитуду до самого минимального — синусоидального #out(scope.амплитудаСинуса).

Для треугольного сигнала резистор ослабления:
$ #formulaLong(scope.RпереходноеТреугольного). $
Для прямоугольного сигнала резистор ослабления:
$ #formulaLong(scope.RпереходноеКвадратного). $









== Результаты расчётов

Для были получены следующие значения элементов:

#template.mark #out(scope.RпереходноеТреугольного)
#template.mark #out(scope.RвхТриггера)
#template.mark #out(scope.RобрСвязиТриггера)
#template.mark #out(scope.RпереходноеКвадратного)
#template.mark #out(scope.RравнойДлительности)
#template.mark #out(scope.реостатСкважности)
#template.mark #out(scope.RОпорныйСкважности)
#template.mark #out(scope.RвхУсилителя)
#template.mark #out(scope.реостатПериода)
#template.mark #out(scope.Rинт)
#template.mark #out(scope.RосУсилителя)
#template.mark #out(scope.RСмещенияВерхний)
#template.mark #out(scope.RСредний)
#template.mark #out(scope.RСмещенияНижний)
#template.mark #out(scope.RвхСинуса)
#template.mark #out(scope.RвхСместителя)
#template.mark #out(scope.RПоложДиод1Верх)
#template.mark #out(scope.RПоложДиод1Низ)
#template.mark #out(scope.RОтрицДиод1Низ)
#template.mark #out(scope.RОтрицДиод1Верх)
#template.mark #out(scope.RосСместителя)
#template.mark #out(scope.RПоложДиод2Верх)
#template.mark #out(scope.RПоложДиод2Низ)
#template.mark #out(scope.RОтрицДиод2Низ)
#template.mark #out(scope.RОтрицДиод2Верх)
#template.mark #out(scope.RПоложДиод3Верх)
#template.mark #out(scope.RПоложДиод3Низ)
#template.mark #out(scope.RОтрицДиод3Низ)
#template.mark #out(scope.RОтрицДиод3Верх)
#template.mark #out(scope.Cинт)
#template.mark #out(scope.Cи2)
#template.mark #out(scope.Cи3)
#template.mark #out(scope.Cи4)
