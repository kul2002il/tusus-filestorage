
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

#let calcVar(scope, key, name, source: "nullVar") = {
  // Подготовка

  let name = name.replace("'", "\"")
  let fixedSource = str(source)
    .replace("Вар", "Var")
    .replace("pi", "piVar")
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
        key + "Var",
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
        key + "Var",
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
      .replace("Var", ".value")
      .replace("arcsin", "calc.asin")
      .replace("arccos", "calc.acos")
      .replace("arctan", "calc.atan")
      .replace("pow", "calc.pow")
      .replace("abs", "calc.abs")
      .replace("sqr", "calc.sqr")
      .replace("sqrt", "calc.sqrt")
      .replace("^", ",")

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

    valueStr = str(
      calc.round(
        value,
        digits: digits
      )
    ).replace(".", ",")
  }

  // Сохранение

  scope.insert(key, (
      name: name,
      source: source,
      expression: expression-str,
      calculation: calculation,
      value: value,
      valueStr: valueStr,
  ))

  scope
}

// Округление по правилам метрологии
#let roundVar(scope, xKey, dxKey) = {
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

#let printVarResult(var) = {
  eval(
    (
      var.name,
      var.valueStr,
    ).join(" = "),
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


/*
#let scope = initCalculationScope

#let scope = calcVar(scope, "frec", "f_0", source: "2*2")
$ printVarResult(scope.frec) $

#let scope = calcVar(scope, "frec2", "f_0")
$ printVarFullLine(scope.frec2) $

#let scope = calcVar(scope, "w0", "w_0", source: "pow(frecVar^2)/(pi+pi)=pow(frecVar^2)/(2*pi)")

$ printVarFullLine(scope.w0) $

#let scope = roundVar(scope, "w0", "w0")

$ printVarResult(scope.w0) $
//*/
