
// Вычислятор

#let initCalculationScope = (
  pi: (
    name: "pi",
    expression: "pi",
    calculation: "pi",
    value: calc.pi,
    valueStr: "3,1416",
  ),
  null: (
    name: "\"NULL\"",
    expression: "\"NULL\"",
    calculation: "\"NULL\"",
    value: 01234567890,
    valueStr: "\"NULL\"",
  )
)

#let measurements = (
  no: "",
  Гц: "\"Гц\"",
  мкс: "\"мкс\"",
  мс: "\"мс\"",
  с: "\"с\"",
  В: "\"В\"",
  мА: "\"мА\"",
  кОм: "\"кОм\"",
  пФ: "\"пФ\"",
  нФ: "\"нФ\"",
  мкФ: "\"мкФ\"",
)

#let calcVar(scope, key, name, source: "null", measure: measurements.no) = {
  // Подготовка

  let name = name.replace("'", "\"")
  let fixedSource = str(source)
  let keys = scope.keys().sorted(key: k => -k.len())

  // Печать формулы

  let expression = fixedSource
    .replace("pow", "")
    .replace("*", " dot ")
    .replace(".", ",")

  let expression-str = expression

  for key in keys {
    expression-str = expression-str
      .replace(
        key,
        scope.at(key).name
      )
  }

  // Печать вычислений

  let calculation = expression
    .split("=")
    .last()
  for key in keys {
    calculation = calculation
      .replace(
        key,
        scope.at(key).valueStr
      )
  }

  // Вычисление результата

  let value = initCalculationScope.null.value
  let valueStr = initCalculationScope.null.valueStr
  if not calculation.contains("NULL") {
    let calcStr = fixedSource
      .split("=")
      .last()
      .replace("arcsin", "calc.asin")
      .replace("arccos", "calc.acos")
      .replace("arctan", "calc.atan")
      .replace("pow", "calc.pow")
      .replace("abs", "calc.abs")
      .replace("sqrt", "calc.sqrt")
      .replace("^", ",")
    for key in keys {
      calcStr = calcStr
        .replace(
          key,
          key + ".value"
        )
    }

    value = eval(
      calcStr,
      mode: "code",
      scope: scope
    )

    if (type(value) == angle) {
      value = value.rad()
    }

    let digits = 0

    if value != 0 {
      digits = calc.max(
        int(
          -calc.log(calc.abs(value))+4
        ),
        0
      )
    }

    valueStr = "\"" + str(
      calc.round(
        value,
        digits: digits
      )
    ).replace(".", ",") + "\""

    if measure.len() > 0 {
      valueStr += " [" + measure + "]"
    }

    valueStr = "scripts(" + valueStr + ")"
  }

  // Сохранение

  scope.insert(key, (
      name: name,
      source: source,
      expression: expression-str,
      calculation: calculation,
      value: value,
      valueStr: valueStr,
      measure: measure,
  ))

  scope
}


// Вывод

#let printVarName(var) = {
  eval(
    var.name,
    mode: "math",
  )
}

#let printVarResult(var) = {
  eval(
    var.name + " = " + var.valueStr,
    mode: "math",
  )
}

#let printVarFormula(var) = {
  eval(
    (
      var.name,
      var.expression.replace("=", "=\\\n&="),
    ).join(" &= "),
    mode: "math",
  )
}

#let printVarOnlyCalculation(var) = {
  eval(
    var.name + " = " + var.calculation + " [" + var.measure + "]",
    mode: "math",
  )
}

#let printVarCalculation(var) = {
  eval(
    (
      var.name,
      var.calculation,
      var.valueStr,
    ).join(" = "),
    mode: "math",
  )
}

#let printVarFullLine(var) = {
  eval(
    (
      var.name,
      var.expression,
      var.calculation,
      var.valueStr,
    ).join(" = "),
    mode: "math",
  )
}

#let printVarLongFullLine(var) = {
  eval(
    (
      var.name + "&=",
      var.expression.replace("=", "=\\\n&=") + "=\\\n&=",
      var.calculation + "&=",
      var.valueStr,
    ).join(),
    mode: "math",
  )
}

// Дополнительные функции

// Округление по правилам метрологии
#let roundVarToDelta(scope, xKey, dxKey) = {
  // TODO: Обработать NULL
  let x = scope.at(xKey).value
  let dx = scope.at(dxKey).value

  let e = calc.floor(
    calc.log(dx) - calc.log(4)
  )

  x = calc.round(x, digits: -e)
  dx = calc.round(dx, digits: -e)

  scope.at( xKey).valueStr = str(x)
  scope.at(dxKey).valueStr = str(dx)

  scope
}

// Округление до стандартных рядов предпочтительных чисел.

#let e6 = (
  1.0, 1.5, 2.2, 3.3, 4.7, 6.8, 10.0
) // ±20%

#let e12 = (
  1.0, 1.2, 1.5, 1.8, 2.2, 2.7, 3.3, 3.9, 4.7, 5.6, 6.8, 8.2, 10.0
) // ±10%

#let e24 = (
  1.0, 1.1, 1.2, 1.3, 1.5, 1.6, 1.8, 2.0, 2.2, 2.4,
  2.7, 3.0, 3.3, 3.6, 3.9, 4.3, 4.7, 5.1, 5.6, 6.2,
  6.8, 7.5, 8.2, 9.1, 10.0
) // ±5%

#let e48 = (
  1.00, 1.05, 1.10, 1.15, 1.21, 1.27, 1.33, 1.40, 1.47, 1.54,
  1.62, 1.69, 1.78, 1.87, 1.96, 2.05, 2.15, 2.26, 2.37, 2.49,
  2.61, 2.74, 2.87, 3.01, 3.16, 3.32, 3.48, 3.65, 3.83, 4.02,
  4.22, 4.42, 4.64, 4.87, 5.11, 5.36, 5.62, 5.90, 6.19, 6.49,
  6.81, 7.15, 7.50, 7.87, 8.25, 8.66, 9.09, 9.53, 10.00
) // ±2%

#let e96 = (
  1.00, 1.02, 1.05, 1.07, 1.10, 1.13, 1.15, 1.18, 1.21, 1.24,
  1.27, 1.30, 1.33, 1.37, 1.40, 1.43, 1.47, 1.50, 1.54, 1.58,
  1.62, 1.65, 1.69, 1.74, 1.78, 1.82, 1.87, 1.91, 1.96, 2.00,
  2.05, 2.10, 2.15, 2.21, 2.26, 2.32, 2.37, 2.43, 2.49, 2.55,
  2.61, 2.67, 2.74, 2.80, 2.87, 2.94, 3.01, 3.09, 3.16, 3.24,
  3.32, 3.40, 3.48, 3.57, 3.65, 3.74, 3.83, 3.92, 4.02, 4.12,
  4.22, 4.32, 4.42, 4.53, 4.64, 4.75, 4.87, 4.99, 5.11, 5.23,
  5.36, 5.49, 5.62, 5.76, 5.90, 6.04, 6.19, 6.34, 6.49, 6.65,
  6.81, 6.98, 7.15, 7.32, 7.50, 7.68, 7.87, 8.06, 8.25, 8.45,
  8.66, 8.87, 9.09, 9.31, 9.53, 9.76, 10.00
) // ±1%

#let e192 = (
  1.00, 1.01, 1.02, 1.04, 1.05, 1.06, 1.07, 1.09, 1.10, 1.11,
  1.13, 1.14, 1.15, 1.17, 1.18, 1.20, 1.21, 1.23, 1.24, 1.26,
  1.27, 1.29, 1.30, 1.32, 1.33, 1.35, 1.37, 1.38, 1.40, 1.42,
  1.43, 1.45, 1.47, 1.49, 1.50, 1.52, 1.54, 1.56, 1.58, 1.60,
  1.62, 1.64, 1.65, 1.67, 1.69, 1.72, 1.74, 1.76, 1.78, 1.80,
  1.82, 1.84, 1.87, 1.89, 1.91, 1.93, 1.96, 1.98, 2.00, 2.03,
  2.05, 2.08, 2.10, 2.13, 2.15, 2.18, 2.21, 2.23, 2.26, 2.29,
  2.32, 2.34, 2.37, 2.40, 2.43, 2.46, 2.49, 2.52, 2.55, 2.58,
  2.61, 2.64, 2.67, 2.71, 2.74, 2.77, 2.80, 2.84, 2.87, 2.91,
  2.94, 2.98, 3.01, 3.05, 3.09, 3.12, 3.16, 3.20, 3.24, 3.28,
  3.32, 3.36, 3.40, 3.44, 3.48, 3.52, 3.57, 3.61, 3.65, 3.70,
  3.74, 3.79, 3.83, 3.88, 3.92, 3.97, 4.02, 4.07, 4.12, 4.17,
  4.22, 4.27, 4.32, 4.37, 4.42, 4.48, 4.53, 4.59, 4.64, 4.70,
  4.75, 4.81, 4.87, 4.93, 4.99, 5.05, 5.11, 5.17, 5.23, 5.30,
  5.36, 5.42, 5.49, 5.56, 5.62, 5.69, 5.76, 5.83, 5.90, 5.97,
  6.04, 6.12, 6.19, 6.26, 6.34, 6.42, 6.49, 6.57, 6.65, 6.73,
  6.81, 6.90, 6.98, 7.06, 7.15, 7.23, 7.32, 7.41, 7.50, 7.59,
  7.68, 7.77, 7.87, 7.96, 8.06, 8.16, 8.25, 8.35, 8.45, 8.56,
  8.66, 8.76, 8.87, 8.98, 9.09, 9.20, 9.31, 9.42, 9.53, 9.65,
  9.76, 9.88, 10.00
) // ±0.5% и точнее

#let round-to-e(base, r) = {
  assert(r > 0, message: "Resistance must be > 0")
  let exp = calc.floor(calc.log(r, base: 10))
  let mantissa = r / calc.pow(10, exp)
  let closest = base.at(0)
  let min-diff = calc.abs(mantissa - closest)
  for v in base {
    let diff = calc.abs(mantissa - v)
    if diff < min-diff {
      min-diff = diff
      closest = v
    }
  }
  closest * calc.pow(10, exp)
}

#let roundVarToE(scope, xKey, base: e24) = {
  // TODO: Обработать NULL
  let x = scope.at(xKey).value
  let measure = scope.at(xKey).measure

  x = round-to-e(base, x)

  scope.at(xKey).value = x
  let valueStr = "\"" + str(x,).replace(".", ",") + "\""

  if measure.len() > 0 {
    valueStr += " [" + measure + "]"
  }

  scope.at(xKey).valueStr = "scripts(" + valueStr + ")"

  scope
}


//*
Для инициализации необходимо использовать предзаполненный scope, который содержит стандартные ($pi$) и служебные (NULL) константы.
#let scope = initCalculationScope

Задание переменной происходит формулой, даже если это просто число.
#let scope = calcVar(scope, "frec", "f_0", source: "1000*sqrt(2)", measure: measurements.Гц)
$ printVarResult(scope.frec) $

Если не присвоить значение, то переменная будет равна NULL.
#let scope = calcVar(scope, "frec2", "f_0")
$ printVarFullLine(scope.frec2) $

Можно писать вывод формулы. Значение будет получено по последнему выражению после знака "=", но имена переменных в вывод формулы будут подставлены корректно.
#let scope = calcVar(scope, "w0", "w_0", source: "pow(frec^2)/(pi+pi)=pow(frec^2)/(2*pi)/frec")
$ printVarFullLine(scope.w0) $

Значение можно округлить по правилам метрологии: если первая значащая цифра меньше или равна 3, то два знака, иначе — одна. В функцию передаются два числа: величина и её погрешность.
#let scope = roundVarToDelta(scope, "w0", "w0")
$ printVarResult(scope.w0) $

Округление числа до рядов предпочтительных чисел.
#let scope = calcVar(scope, "R", "R", source: 9.55, measure: measurements.кОм)
#let scope = roundVarToE(scope, "R")
$ printVarResult(scope.R) $
//*/
