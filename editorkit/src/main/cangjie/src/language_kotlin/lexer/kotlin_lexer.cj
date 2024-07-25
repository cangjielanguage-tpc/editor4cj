/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_kotlin.lexer

func getKotlinTokenFromStr(str: String): KOTLINTOKEN {
    let ktTypeStr: String = str

    var token: KOTLINTOKEN = match (ktTypeStr) {
        case "real_literal" | "integer_literal" | "hex_literal" | "bin_literal" | "unsigned_literal" | "long_literal" | "L" => KOTLINTOKEN.NUMBER_LITERAL
        case "abstract" => KOTLINTOKEN.ABSTRACT
        case "actual" => KOTLINTOKEN.ACTUAL
        case "annotation" => KOTLINTOKEN.ANNOTATION_KEYWORD
        case "as" => KOTLINTOKEN.AS
        case "as?" => KOTLINTOKEN.AS_QUEST
        case "break" | "break@" => KOTLINTOKEN.BREAK
        case "by" => KOTLINTOKEN.BY
        case "catch" => KOTLINTOKEN.CATCH
        case "class" => KOTLINTOKEN.CLASS
        case "companion" => KOTLINTOKEN.COMPANION
        case "constructor" => KOTLINTOKEN.CONSTRUCTOR
        case "continue" | "continue@" => KOTLINTOKEN.CONTINUE
        case "data" => KOTLINTOKEN.DATA
        case "do" => KOTLINTOKEN.DO
        case "else" => KOTLINTOKEN.ELSE
        case "enum" => KOTLINTOKEN.ENUM
        case "expect" => KOTLINTOKEN.EXPECT
        case "finally" => KOTLINTOKEN.FINALLY
        case "for" => KOTLINTOKEN.FOR
        case "fun" => KOTLINTOKEN.FUN
        case "get" => KOTLINTOKEN.GET
        case "if" => KOTLINTOKEN.IF
        case "import" => KOTLINTOKEN.IMPORT
        case "interface" => KOTLINTOKEN.INTERFACE
        case "in" | "!in" => KOTLINTOKEN.IN
        case "infix" => KOTLINTOKEN.INFIX
        case "init" => KOTLINTOKEN.INIT
        case "internal" => KOTLINTOKEN.INTERNAL
        case "inline" => KOTLINTOKEN.INLINE
        case "is" | "!is" => KOTLINTOKEN.IS
        case "lateinit" => KOTLINTOKEN.LATEINIT
        case "object" => KOTLINTOKEN.OBJECT
        case "open" => KOTLINTOKEN.OPEN
        case "operator" => KOTLINTOKEN.OPERATOR
        case "out" => KOTLINTOKEN.OUT
        case "override" => KOTLINTOKEN.OVERRIDE
        case "package" => KOTLINTOKEN.PACKAGE
        case "private" => KOTLINTOKEN.PRIVATE
        case "protected" => KOTLINTOKEN.PROTECTED
        case "inner" => KOTLINTOKEN.INNER
        case "public" => KOTLINTOKEN.PUBLIC
        case "external" => KOTLINTOKEN.EXTERNAL
        case "final" => KOTLINTOKEN.FINAL
        case "reification_modifier" => KOTLINTOKEN.REIFIED
        case "field" | "property" | "receiver" | "param" | "setparam" | "delegate" => KOTLINTOKEN.USESITETARGET
        case "crossinline" => KOTLINTOKEN.CROSSINLINE
        case "noinline" => KOTLINTOKEN.NOINLINE
        case "tailrec" => KOTLINTOKEN.TAILREC
        case "return" | "return@" => KOTLINTOKEN.RETURN
        case "sealed" => KOTLINTOKEN.SEALED
        case "set" => KOTLINTOKEN.SET
        case "super" => KOTLINTOKEN.SUPER
        case "dynamic" => KOTLINTOKEN.DYNAMIC
        case "this" => KOTLINTOKEN.THIS
        case "throw" => KOTLINTOKEN.THROW
        case "try" => KOTLINTOKEN.TRY
        case "typealias" => KOTLINTOKEN.TYPEALIAS
        case "val" => KOTLINTOKEN.VAL
        case "var" => KOTLINTOKEN.VAR
        case "_backtick_identifier" => KOTLINTOKEN.BACKTICK_IDENTIFIER
        case "vararg" => KOTLINTOKEN.VARARGS
        case "when" => KOTLINTOKEN.WHEN
        case "where" => KOTLINTOKEN.WHERE
        case "while" => KOTLINTOKEN.WHILE
        case "suspend" => KOTLINTOKEN.SUSPEND
        case "property_modifier" => KOTLINTOKEN.PROPERTY_MODIFIER
        case "true" => KOTLINTOKEN.TRUE
        case "false" => KOTLINTOKEN.FALSE
        case "null" => KOTLINTOKEN.NULL
        case "==" => KOTLINTOKEN.EQEQ
        case "!=" => KOTLINTOKEN.NOTEQ
        case "||" => KOTLINTOKEN.OROR
        case "++" => KOTLINTOKEN.PLUSPLUS
        case "--" => KOTLINTOKEN.MINUSMINUS
        case "<" => KOTLINTOKEN.LT
        case "<=" => KOTLINTOKEN.LTEQ
        case ">" => KOTLINTOKEN.GT
        case ">=" => KOTLINTOKEN.GTEQ
        case "&" => KOTLINTOKEN.AND
        case "&&" => KOTLINTOKEN.ANDAND
        case "+=" => KOTLINTOKEN.PLUSEQ
        case "-=" => KOTLINTOKEN.MINUSEQ
        case "*=" => KOTLINTOKEN.MULTEQ
        case "/=" => KOTLINTOKEN.DIVEQ
        case "%=" => KOTLINTOKEN.MODEQ
        case "(" => KOTLINTOKEN.LPAREN
        case ")" => KOTLINTOKEN.RPAREN
        case "{" | "\${" => KOTLINTOKEN.LBRACE
        case "}" => KOTLINTOKEN.RBRACE
        case "[" => KOTLINTOKEN.LBRACK
        case "]" => KOTLINTOKEN.RBRACK
        case ";" => KOTLINTOKEN.SEMICOLON
        case "," => KOTLINTOKEN.COMMA
        case "." => KOTLINTOKEN.DOT
        case "=" => KOTLINTOKEN.EQ
        case "!" => KOTLINTOKEN.NOT
        case ":" => KOTLINTOKEN.COLON
        case "+" => KOTLINTOKEN.PLUS
        case "-" => KOTLINTOKEN.MINUS
        case "*" => KOTLINTOKEN.MULT
        case "/" => KOTLINTOKEN.DIV
        case "%" => KOTLINTOKEN.MOD
        case "?:" => KOTLINTOKEN.ELVIS
        case "?." => KOTLINTOKEN.SAFENAV
        case "::" => KOTLINTOKEN.DOUBLE_COLON
        case "->" => KOTLINTOKEN.ARROW
        case "@" => KOTLINTOKEN.AT
        case ".*" => KOTLINTOKEN.DOTMULT
        case ".." => KOTLINTOKEN.DOTDOT
        case "\$" | "interpolated_identifier" => KOTLINTOKEN.DOLLAR
        case "!==" => KOTLINTOKEN.NOTEQUAL
        case "!!" => KOTLINTOKEN.DOUBLENOT
        case "#!" | "shebang_line_token1" | "shebang_line" => KOTLINTOKEN.SHEBANG
        case "type_identifier" => KOTLINTOKEN.TYPE_IDENTIFIER
        case "file" => KOTLINTOKEN.ANNOTATION
        case "string_literal" => KOTLINTOKEN.DOUBLE_QUOTED_STRING
        case "'" | "\\u" => KOTLINTOKEN.SINGLE_QUOTED_STRING
        case "line_comment" => KOTLINTOKEN.LINE_COMMENT
        case "multiline_comment" => KOTLINTOKEN.BLOCK_COMMENT
        case "identifier" | "label" => KOTLINTOKEN.IDENTIFIER
        case "simple_identifier" => KOTLINTOKEN.SIMPLE_IDENTIFIER
        case _ => KOTLINTOKEN.BAD_CHARACTER
    }
    token
}