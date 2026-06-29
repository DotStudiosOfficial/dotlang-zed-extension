; ============================================
; Dotlang - Syntax Highlighting Rules
; ============================================

; --- KEYWORDS DI SISTEMA E FLUSSO ---
[
  "let"
  "const"
  "type"
] @keyword

[
  "if"
  "else"
] @keyword.conditional

[
  "do"
  "while"
] @keyword.repeat

"fn" @keyword.function
"return" @keyword.return

; --- IL MODIFICATORE MUT ---
(mut_modifier) @keyword.modifier

; --- SIGILLI DI MEMORIA (@heap, @stack) ---
(memory_sigil) @attribute

; --- TIPI (Built-in, Generici e Custom) ---
(primitive_type) @type.builtin

; Quando definiamo un alias (type x = ...), colora 'x' come un tipo
(type_alias name: (identifier) @type)

; Quando usiamo un tipo generico (Array<...>), colora 'Array' come un tipo
(generic_type (identifier) @type)

; Quando passiamo un parametro (x: string), colora 'string' come un tipo
(parameter type: (identifier) @type)

; Quando dichiariamo una variabile (let x: string), colora 'string' come un tipo
(variable_declaration type: (identifier) @type)

; --- FUNZIONI ---
(function_definition name: (identifier) @function)
(function_call function: (identifier) @function.call)

; --- VARIABILI E PARAMETRI ---
(parameter name: (identifier) @variable.parameter)
(variable_declaration name: (identifier) @variable)
(identifier) @variable

; --- VALORI COSTANTI ---
(number) @number
(string) @string
(boolean) @boolean

; --- OPERATORI E PUNTEGGIATURA ---
[
  "+" "-" "*" "/" "=" "<" ">" "==" "->" "&"
] @operator

[
  "(" ")" "{" "}" "[" "]"
] @punctuation.bracket

[
  "," ":" ";"
] @punctuation.delimiter

; --- COMMENTI ---
(line_comment) @comment
(block_comment) @comment