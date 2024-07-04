/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_csharp.lexer

func getCSharpTokenFromStr(str: String): CSHARPTOKEN {
    let cSharpTypeStr: String = str
    match (cSharpTypeStr) {
        case "integer_literal" | "real_literal" => CSHARPTOKEN.NUMBER_LITERAL

        case "abstract" => CSHARPTOKEN.ABSTRACT
        case "as" => CSHARPTOKEN.AS
        case "async" => CSHARPTOKEN.ASYNC
        case "await" => CSHARPTOKEN.AWAIT
        case "base" => CSHARPTOKEN.BASE
        case "break" => CSHARPTOKEN.BREAK
        case "case" => CSHARPTOKEN.CASE
        case "catch" => CSHARPTOKEN.CATCH
        case "checked" => CSHARPTOKEN.CHECKED
        case "class" => CSHARPTOKEN.CLASS
        case "const" => CSHARPTOKEN.CONST
        case "continue" => CSHARPTOKEN.CONTINUE
        case "decimal" => CSHARPTOKEN.DECIMAL
        case "default" => CSHARPTOKEN.DEFAULT
        case "delegate" => CSHARPTOKEN.DELEGATE
        case "do" => CSHARPTOKEN.DO
        case "dynamic" => CSHARPTOKEN.DYNAMIC
        case "else" => CSHARPTOKEN.ELSE
        case "enum" => CSHARPTOKEN.ENUM
        case "event" => CSHARPTOKEN.EVENT
        case "explicit" => CSHARPTOKEN.EXPLICIT
        case "extern" => CSHARPTOKEN.EXTERN
        case "finally" => CSHARPTOKEN.FINALLY
        case "fixed" => CSHARPTOKEN.FIXED
        case "for" => CSHARPTOKEN.FOR
        case "foreach" => CSHARPTOKEN.FOREACH
        case "goto" => CSHARPTOKEN.GOTO
        case "if" => CSHARPTOKEN.IF
        case "implicit" => CSHARPTOKEN.IMPLICIT
        case "in" => CSHARPTOKEN.IN
        case "interface" => CSHARPTOKEN.INTERFACE
        case "internal" => CSHARPTOKEN.INTERNAL
        case "is" => CSHARPTOKEN.IS
        case "lock" => CSHARPTOKEN.LOCK
        case "namespace" => CSHARPTOKEN.NAMESPACE
        case "new" => CSHARPTOKEN.NEW
        case "operator" => CSHARPTOKEN.OPERATOR
        case "out" => CSHARPTOKEN.OUT
        case "override" => CSHARPTOKEN.OVERRIDE
        case "params" => CSHARPTOKEN.PARAMS
        case "private" => CSHARPTOKEN.PRIVATE
        case "protected" => CSHARPTOKEN.PROTECTED
        case "public" => CSHARPTOKEN.PUBLIC
        case "readonly" => CSHARPTOKEN.READONLY
        case "ref" => CSHARPTOKEN.REF
        case "return" => CSHARPTOKEN.RETURN
        case "sealed" => CSHARPTOKEN.SEALED
        case "sizeof" => CSHARPTOKEN.SIZEOF
        case "stackalloc" => CSHARPTOKEN.STACKALLOC
        case "static" => CSHARPTOKEN.STATIC
        case "struct" => CSHARPTOKEN.STRUCT
        case "switch" => CSHARPTOKEN.SWITCH
        case "this" => CSHARPTOKEN.THIS
        case "throw" => CSHARPTOKEN.THROW
        case "typeof" => CSHARPTOKEN.TYPEOF
        case "unchecked" => CSHARPTOKEN.UNCHECKED
        case "unsafe" => CSHARPTOKEN.UNSAFE
        case "using" => CSHARPTOKEN.USING
        case "var" => CSHARPTOKEN.VAR
        case "virtual" => CSHARPTOKEN.VIRTUAL
        case "void_keyword" => CSHARPTOKEN.VOID
        case "volatile" => CSHARPTOKEN.VOLATILE
        case "while" => CSHARPTOKEN.WHILE
        case "alias" => CSHARPTOKEN.ALIAS
        case "global" => CSHARPTOKEN.GLOBAL
        case "field" => CSHARPTOKEN.FIELD
        case "method" => CSHARPTOKEN.METHOD
        case "not" | "and" | "or" => CSHARPTOKEN.RELATIONAL_KEYWORD
        case "get" | "set" | "add" | "remove" | "init" => CSHARPTOKEN.ACCESSOR_KEYWORD
        case "Cdecl" | "Stdcall" | "Thiscall" | "Fastcall" => CSHARPTOKEN.CALLING_CONVENTION
        case "parameter_modifier" => CSHARPTOKEN.PARAMETER_MODIFIER
        case "from" => CSHARPTOKEN.FROM
        case "join" => CSHARPTOKEN.JOIN
        case "on" => CSHARPTOKEN.ON
        case "equals" => CSHARPTOKEN.EQUALS
        case "ascending" => CSHARPTOKEN.ASCENDING
        case "descending" => CSHARPTOKEN.DEASCENDING
        case "group" => CSHARPTOKEN.GROUP
        case "by" => CSHARPTOKEN.BY
        case "into" => CSHARPTOKEN.INTO
        case "let" => CSHARPTOKEN.LET
        case "orderby" => CSHARPTOKEN.ORDERBY
        case "select" => CSHARPTOKEN.SELECT
        case "nameof" => CSHARPTOKEN.NAMEOF
        case "notnull" => CSHARPTOKEN.NOTNULL
        case "unmanaged" => CSHARPTOKEN.UNMANAGED
        case "when" => CSHARPTOKEN.WHEN
        case "yield" => CSHARPTOKEN.YIELD
        case "where"  => CSHARPTOKEN.WHERE
        case "record" => CSHARPTOKEN.RECORD
        case "try" => CSHARPTOKEN.TRY
        case "partial" => CSHARPTOKEN.PARTIAL
        case "required" => CSHARPTOKEN.REQUIRED
        case "property" => CSHARPTOKEN.PROPERTY
        case "param" => CSHARPTOKEN.PARAM
        case "type" => CSHARPTOKEN.TYPE
        case "managed" => CSHARPTOKEN.MANAGED
        case "discard" => CSHARPTOKEN.DISCARD
        case "nullable" => CSHARPTOKEN.NULLABLE
        case "assembly" => CSHARPTOKEN.ASSEMBLY
        case "module" => CSHARPTOKEN.MODULE
        case "with" => CSHARPTOKEN.WITH
        case "hidden" => CSHARPTOKEN.HIDDEN

        case "null_literal" => CSHARPTOKEN.NULL
        case "true" => CSHARPTOKEN.TRUE
        case "false" => CSHARPTOKEN.FALSE

        case "predefined_type" => CSHARPTOKEN.PREDEFINED_TYPE

        case "+" => CSHARPTOKEN.PLUS
        case "--" => CSHARPTOKEN.MINUSMINUS
        case "/" => CSHARPTOKEN.DIV
        case "++" => CSHARPTOKEN.PLUSPLUS
        case "%" => CSHARPTOKEN.MOD
        case "*" => CSHARPTOKEN.MULT
        case "-" => CSHARPTOKEN.MINUS

        case "+=" => CSHARPTOKEN.PLUSEQ
        case "/=" => CSHARPTOKEN.DIVEQ
        case "%=" => CSHARPTOKEN.MODEQ
        case "*=" => CSHARPTOKEN.MULTEQ
        case "-=" => CSHARPTOKEN.MINUSEQ

        case "=" => CSHARPTOKEN.EQ

        case "&" => CSHARPTOKEN.AND
        case "<<" => CSHARPTOKEN.LTLT
        case "~" => CSHARPTOKEN.TILDE
        case "|" => CSHARPTOKEN.OR
        case ">>" => CSHARPTOKEN.GTGT
        case "^" => CSHARPTOKEN.XOR

        case "&=" => CSHARPTOKEN.ANDEQ
        case "<<=" => CSHARPTOKEN.LTLTEQ
        case "|=" => CSHARPTOKEN.OREQ
        case ">>=" => CSHARPTOKEN.GTGTEQ
        case "^=" => CSHARPTOKEN.XOREQ

        case "==" => CSHARPTOKEN.EQEQ
        case ">" => CSHARPTOKEN.GT
        case ">=" => CSHARPTOKEN.GTEQ
        case "!=" => CSHARPTOKEN.NOTEQ
        case "<" => CSHARPTOKEN.LT
        case "<=" => CSHARPTOKEN.LTEQ

        case "&&" => CSHARPTOKEN.ANDAND
        case "!" => CSHARPTOKEN.NOT
        case "||" => CSHARPTOKEN.OROR

        case "(" => CSHARPTOKEN.LPAREN
        case ")" => CSHARPTOKEN.RPAREN
        case "{" => CSHARPTOKEN.LBRACE
        case "}" => CSHARPTOKEN.RBRACE
        case "[" => CSHARPTOKEN.LBRACK
        case "]" => CSHARPTOKEN.RBRACK
        case ";" => CSHARPTOKEN.SEMICOLON
        case "," => CSHARPTOKEN.COMMA
        case "." => CSHARPTOKEN.DOT
        case "?" => CSHARPTOKEN.QUEST
        case ":" => CSHARPTOKEN.COLON
        case "::" => CSHARPTOKEN.COLONCOLON
        case "??" => CSHARPTOKEN.QUESTQUEST
        case "->" | "=>" => CSHARPTOKEN.ARROW
        case ".." | "slice_pattern" => CSHARPTOKEN.DOTDOT
        case "??=" => CSHARPTOKEN.DOUBLE_QUEST_EQUAL
        case "$\"" => CSHARPTOKEN.DOLLAR_QUOTED
        case "$@\"" => CSHARPTOKEN.DOLLAR_AT_QUOTED
        case "@$\"" => CSHARPTOKEN.AT_DOLLAR_QUOTED
        case "{{" => CSHARPTOKEN.LBRACE_LBRACE

        case "endif_directive" | "error" | "warning" | "region" | "endregion" | "define" | "undef" | "preproc_string_literal" |
        "checksum" | "pragma" | "disable" | "enable" | "restore" | "annotations" | "warnings" | "line" | "preproc_integer_literal" => CSHARPTOKEN.PREPROCESSOR

        case "comment" => CSHARPTOKEN.COMMENT

        case "__makeref" | "__reftype" | "__refvalue" => CSHARPTOKEN.FUNCTION

        case "string_literal" | "\"" | "\"\"" | "preproc_message" | "interpolated_string_text" | "\"U8" | "\"u8" => CSHARPTOKEN.DOUBLE_QUOTED_STRING
        case "character_literal" | "'" => CSHARPTOKEN.SINGLE_QUOTED_STRING

        case "identifier" | "_type" => CSHARPTOKEN.IDENTIFIER
        case "escape_sequence" => CSHARPTOKEN.WHITESPACE
        case _ =>  CSHARPTOKEN.BAD_CHARACTER
    }
}