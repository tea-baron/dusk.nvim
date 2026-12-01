; extends

; Color constructor definitions (`def __init__` / `def __new__`) as `@function.method`
; rather than `@constructor`, so constructor definitions share function-definition styling
; while class instantiations (`Path()`, `Semaphore()`) stay `@constructor` (type color).
((class_definition
  (block
    (function_definition
      name: (identifier) @function.method)))
  (#any-of? @function.method "__new__" "__init__")
  (#set! priority 105))
