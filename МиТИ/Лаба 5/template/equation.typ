#let equation-settings(body) = {
  set math.equation(numbering: (..numbers) => {
    let section = counter(heading.where(level: 1)).get().first()
    numbering("(1.1)", section, ..numbers)
  })

  set math.equation(supplement: none)

  body
}


#let variableStorage = state("variableStorage", (:))

#let getVar(key) = variableStorage.get().at(key).value

#let printVar(
  key,
  print-name: true,
  print-expression: true,
  print-calculation: true,
  print-value: true,
) = context {
  let scope = variableStorage.get()

  for (key, var) in scope {
    scope.at(key).value = str(var.value).replace(".", ",")
  }

  let expression = scope
    .at(key, default: (:))
    .at("expression", default: "")
    .replace("calc.asin", "arcsin")
    .replace("calc.acos", "arccos")
    .replace("calc.atan", "arctan")
    .replace("calc.pow", "")
    .replace("calc.", "")
    .replace("*", " dot ")

  let out = ()

  if print-name {
    out.push(scope.at(key).name)
  }

  if print-expression and expression.len() > 0 {
    let expression-str = expression
    let keys = scope.keys().sorted(key: k => -k.len())

    for key in keys {
      expression-str = expression-str
        .replace(
          key + "Var",
          scope.at(key).name
        )
    }

    out.push(expression-str)
  }

  if print-calculation and expression.len() > 0 {
    out.push(
      expression.replace("Var", ".value")
    )
  }

  if print-value {
    out.push(scope.at(key).value)
  }

  let formula = out.join(" = ")

  eval(
    formula,
    mode: "math",
    scope: scope
  )
}

#let setVar(key, name, value, print: true) = {
  name = name.replace("'", "\"")

  if (type(value) == angle) {
    value = value.rad()
  }

  value = calc.round(
    value,
    digits: calc.max(int(-calc.log(calc.abs(value))+4), 0)
  )

  variableStorage.update(old => {
    old.insert(key, (
      name: name,
      value: value,
    ))
    old
  })

  if print {
    printVar(key)
  }
}

#let calcVar(key, name, expression, print: true) = {

  let name = name.replace("'", "\"")

  variableStorage.update(old => {

    let value = eval(
      expression
        .replace("Var", ".value")
        .replace("^", ","),
      mode: "code",
      scope: old
    )

    if (type(value) == angle) {
      value = value.rad()
    }

    value = calc.round(
      value,
      digits: calc.max(int(-calc.log(calc.abs(value))+4), 0)
    )

    old + ((key): (
      name: name,
      value: value,
      expression: expression,
    ))
  })

  if print {
    printVar(key)
  }
}
