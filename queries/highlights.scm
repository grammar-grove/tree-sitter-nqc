(identifier) @variable

(macro_modifier) @attribute

((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]*$"))

"_Generic" @keyword
"break" @keyword
"case" @keyword
"const" @keyword
"__const" @keyword
"__const__" @keyword
"continue" @keyword
"default" @keyword
"do" @keyword
"else" @keyword
"enum" @keyword
"extern" @keyword
"for" @keyword
"if" @keyword
"inline" @keyword
"return" @keyword
"sizeof" @keyword
"static" @keyword
"struct" @keyword
"switch" @keyword
"typedef" @keyword
"union" @keyword
"volatile" @keyword
"__volatile" @keyword
"while" @keyword
"goto" @keyword
"typeof" @keyword
"typeof_unqual" @keyword
"__typeof__" @keyword
"__typeof" @keyword
"__typeof_unqual__" @keyword
"_BitInt" @keyword
"_Pragma" @keyword
"asm" @keyword
"__nolist" @keyword

"#define" @keyword
"#elif" @keyword
"#else" @keyword
"#endif" @keyword
"#if" @keyword
"#ifdef" @keyword
"#ifndef" @keyword
"#include" @keyword
(preproc_directive) @keyword

"=" @operator
"+=" @operator
"-=" @operator
"*=" @operator
"/=" @operator
"%=" @operator
"&=" @operator
"|=" @operator
"^=" @operator
"<<=" @operator
">>=" @operator

"++" @operator
"--" @operator

"+" @operator
"-" @operator
"*" @operator
"/" @operator
"%" @operator
"~" @operator
"&" @operator
"|" @operator
"^" @operator
"<<" @operator
">>" @operator

"!" @operator
"&&" @operator
"||" @operator

"==" @operator
"!=" @operator
"<" @operator
">" @operator
"<=" @operator
">=" @operator

"->" @operator

"?" @operator
":" @operator

"." @delimiter
";" @delimiter

(string_literal) @string
(system_lib_string) @string

(null) @constant
(number_literal) @number
(char_literal) @number

(field_identifier) @property
(statement_identifier) @label
(type_identifier) @type
(primitive_type) @type
(sized_type_specifier) @type

(call_expression
  function: (identifier) @function)
(call_expression
  function: (field_expression
    field: (field_identifier) @function))
(function_declarator
  declarator: (identifier) @function)
(preproc_function_def
  name: (identifier) @function.special)

(comment) @comment

[
  "task"
  "sub"
  "until"
  "repeat"
  "acquire"
  "monitor"
  "catch"
  "start"
  "stop"
  "__res"
] @keyword

[
  "||="
  "+-="
  "@"
  "@@"
] @operator

(task_definition
  name: (identifier) @function)

(subroutine_definition
  name: (identifier) @function)
