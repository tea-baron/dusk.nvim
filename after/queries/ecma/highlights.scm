; extends

; Color JS/TS `constructor()` method definitions as `@function.method` rather than `@constructor`,
; so constructor definitions share function-definition styling while `new Foo()` stays `@constructor`.
((method_definition
  name: (property_identifier) @function.method)
  (#eq? @function.method "constructor")
  (#set! priority 105))
