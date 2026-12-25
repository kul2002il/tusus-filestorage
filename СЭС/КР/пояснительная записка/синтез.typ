#import "template/main.typ" as template

#show: template.main-settings


= СИНТЕЗ СХЕМЫ

В основу устройства положен генератор прямоугольных и треугольных импульсов, выполненные на базе триггера Шмидта, несимметричного делителя и инвертирующего интегратора. Сигнал с инвертирующего интегратора поступает на преобразователь сигнала из треугольного в гармонический.

На основе формулы @формула_времени было принято решение сделать регулировку частоты плавную при помощи переменного сопротивления и декадную при помощи магазина сопротивлений. Для регулировки отношения времени нарастания сигнала к периоду на вход интегратора подаются разные по модулю уровни напряжения.

На основе всего вышесказанного была предложена схема, представленная в приложении А.

С целью выяснения зависимости параметров сигнала от регулировок был проведён анализ схемы.

Напряжение для положительного и отрицательного сигнала будут составлять:

#let scope = template.initCalculationScope
#let scope = template.calcVar(scope, "source", "E_'ип'", source: 10)
#let scope = template.calcVar(scope, "Dп", "U_'VD2'", source: 0.7)
#let scope = template.calcVar(scope, "Dм", "U_'VD1'", source: 0.7)
#let scope = template.calcVar(scope, "Rп", "R_'6-п'")
#let scope = template.calcVar(scope, "Rм", "R_'6-м'")
#let scope = template.calcVar(scope, "Rн", "R_7")

#let scope = template.calcVar(scope, "амплитудаТреугольника", "U_'int_out_max'")
#let scope = template.calcVar(scope, "Cинт", "C_1")
#let scope = template.calcVar(scope, "RинтПост", "R_10")
#let scope = template.calcVar(scope, "RинтПерем", "R_9")
#let scope = template.calcVar(scope, "Rинт", "R_(9+10)", source: "RинтПостVar + RинтПеремVar")


#let scope = template.calcVar(
  scope,
  "максимумНаВходеИнтегратора",
  "U_'int_max'",
  source: "(sourceVar - DпVar) * RнVar / (RпVar + RнVar)"
)
#let scope = template.calcVar(
  scope,
  "минимумНаВходеИнтегратора",
  "U_'int_max'",
  source: "(- sourceVar + DмVar) * RнVar / (RмVar + RнVar)"
)

$ #template.printVarFormula(scope.максимумНаВходеИнтегратора); $ <формула_входного_напряжения_максимальная>
$ #template.printVarFormula(scope.минимумНаВходеИнтегратора). $ <формула_входного_напряжения_минимальная>

Подставляя в @формула_времени значения @формула_напряжения_для_минуса, @формула_входного_напряжения_максимальная, @формула_входного_напряжения_минимальная время спада и нарастания соответственно равны:

#let scope = template.calcVar(
  scope,
  "времяНарастания",
  "t_'раст'",
  source: "(-2 * амплитудаТреугольникаВар * CинтВар * RинтВар) / минимумНаВходеИнтегратораВар = (-2 * амплитудаТреугольникаВар * CинтВар * RинтВар ) / (- sourceVar + DмVar) * (RмVar + RнVar) / RнVar"
)
$ #template.printVarFormula(scope.времяНарастания). $ <формула_моего_времени_нарастания>

#let scope = template.calcVar(
  scope,
  "времяСпада",
  "t_'спад'",
  source: "(-2 * амплитудаТреугольникаВар * CинтВар * RинтВар) / максимумНаВходеИнтегратораВар = (-2 * амплитудаТреугольникаВар * CинтВар * RинтВар ) / (sourceVar - DпVar) * (RпVar + RнVar) / RнVar"
)
$ #template.printVarFormula(scope.времяСпада). $
$
t_"спад" = (-2 U_"int_out_max" C R) / U_"int_in_max" =
(2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot (R_"1-1" + R_2) / R_2
. $

Учитывая, что диоды одинаковые, справедливо $U_"d1" = U_"d2"$, тогда время периода сигнала составляет:

$
T = t_"спад" + t_"раст" = \
= (2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot (R_"1-1" + R_2) / R_2 + (-2 U_"int_out_max" C R ) / (-E_"ип" + U_"d2") dot (R_"1-2" + R_2) / R_2 = \
 = (2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot ((R_"1-1" + R_2) / R_2 + (R_"1-2" + R_2) / R_2) = \
 = (2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot (R_"1-1" + R_"1-2" + 2R_2) / R_2 = \
 = (2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot ((R_"1-1" + R_"1-2") / R_2 + 2)
. $

Поскольку $R_"1-1" + R_"1-2" = R_1$ как два плеча потенциометра, время периода сигнала не зависит от регулировки скважности:

$
T = (2 U_"int_out_max" C R ) / (E_"ип" - U_"d1") dot (R_1 / R_2 + 2)
. $

