#import "template/main.typ" as template

#show: template.main-settings

#let prepare-scope(scope) = {
  for (key, var) in scope {
    scope.at(key).name = var.name.replace("'", "\"")
  }
  scope
}

#let equ(scope, result-key, expr-str) = {
  let result-value = eval(
    expr-str.replace("Var", ".value"),
    mode: "code",
    scope: scope
  )

  result-value = calc.round(
    result-value,
    digits: calc.max(int(-calc.log(calc.abs(result-value))+4), 0)
  )

  scope.at(result-key).insert("value", result-value)

  let result-name = scope.at(result-key).name
  let equation-str = expr-str.replace("calc.", "")
  let calculation-str = expr-str.replace("Var", ".value").replace("calc.", "")

  let keys = scope.keys().sorted(key: k => -k.len())
  for key in keys {
    equation-str = equation-str.replace(key + "Var", scope.at(key).name)
  }

  let formula = result-name + " = " + equation-str + " = " + calculation-str + " = " + str(result-value)

  let formula = eval(
    formula,
    mode: "math",
    scope: scope
  )

  (scope, formula)
}

#let print-var(var) = {
  eval(
    var.name + " = " + str(var.value),
    mode: "math",
  )
}

// Пример
/*
#let scope = prepare-scope((
  Up: (
    value: 12,
    name: "U_'пиковое'",
  ),
  Ud: (
    name: "U_'действующее'",
  ),
  I: (
    name: "I_'действующее'",
  ),
))

#let (scope, formula) = equ(scope, "Ud", "UpVar / calc.sqrt(2)")
#formula

#let (scope, formula) = equ(scope, "Ud", "UpVar / calc.sqrt(3)")
#formula

#let (scope, formula) = equ(scope, "I", "UdVar / 2")
#formula

*/

