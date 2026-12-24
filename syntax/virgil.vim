" Vim syntax file
" Language: Virgil (.v3)
" Latest Revision: 2026

if exists("b:current_syntax")
  finish
endif

" 1. Keywords (Declarations, Modifiers & Control Flow)
syntax keyword virgilKeyword def var class component type enum layout struct
syntax keyword virgilKeyword extends import export private new super fun
syntax keyword virgilKeyword packing descriptor describes thread
syntax keyword virgilStatement if else while for in match case return break continue

" 2. Built-in Types & Constants
syntax keyword virgilType void int byte bool short long float double string
syntax keyword virgilType Array array Ref ref Range range
syntax keyword virgilBoolean true false
syntax keyword virgilConstant null this

" Virgil supports arbitrary bit-width integers (i1..i64, u1..u64)
syntax match virgilType "\v<(i|u)([1-9]|[1-5][0-9]|6[0-4])>"

" 3. Numbers (decimal, hex, binary, floats, optional underscores and suffixes)
syntax match virgilNumber "\v<\d[0-9_]*([uU][lL]?|[lL][uU]?)?>"
syntax match virgilNumber "\v<0[xX][0-9a-fA-F][0-9a-fA-F_]*([uU][lL]?|[lL][uU]?)?>"
syntax match virgilNumber "\v<0[bB][01][01_]*([uU][lL]?|[lL][uU]?)?>"
syntax match virgilFloat "\v<\d[0-9_]*(\.\d[0-9_]*)?([eE][+-]?\d[0-9_]*)?[fFdD]>"
syntax match virgilFloat "\v<\d[0-9_]*\.\d[0-9_]*([eE][+-]?\d[0-9_]*)?[fFdD]?>"

" 4. Strings & Characters
syntax region virgilString start=/"/ skip=/\\\\\|\\"/ end=/"/ contains=virgilSpecialChar
syntax region virgilChar start=/'/ skip=/\\\\\|\\'/ end=/'/ contains=virgilSpecialChar
syntax match virgilSpecialChar "\\[nrt'\"\\]\|\\x[0-9a-fA-F]\{2\}" contained

" 5. Comments
syntax match virgilComment "//.*$" contains=virgilTodo
syntax region virgilComment start="/\*" end="\*/" contains=virgilTodo
syntax keyword virgilTodo TODO FIXME XXX contained

" 6. Link to Standard Neovim Highlight Groups
highlight default link virgilKeyword Keyword
highlight default link virgilStatement Statement
highlight default link virgilType Type
highlight default link virgilBoolean Boolean
highlight default link virgilConstant Constant
highlight default link virgilNumber Number
highlight default link virgilFloat Float
highlight default link virgilString String
highlight default link virgilChar Character
highlight default link virgilSpecialChar SpecialChar
highlight default link virgilComment Comment
highlight default link virgilTodo Todo

let b:current_syntax = "virgil"
