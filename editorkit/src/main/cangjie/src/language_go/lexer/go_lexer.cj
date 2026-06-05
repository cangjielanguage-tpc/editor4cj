/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_go.lexer

func getGoTokenFromStr(str: String): GOTOKEN {
    let goTypeStr: String = str

    var token: GOTOKEN = match (goTypeStr) {
        case "int_literal" | "float_literal" =>  GOTOKEN.NUMBER_LITERAL

        case "break" =>  GOTOKEN.BREAK
        case "case" =>  GOTOKEN.CASE
        case "chan" =>  GOTOKEN.CHAN
        case "const" =>  GOTOKEN.CONST
        case "continue" =>  GOTOKEN.CONTINUE
        case "default" =>  GOTOKEN.DEFAULT
        case "defer" =>  GOTOKEN.DEFER
        case "else" =>  GOTOKEN.ELSE
        case "fallthrough" =>  GOTOKEN.FALLTHROUGH
        case "for" =>  GOTOKEN.FOR
        case "func" =>  GOTOKEN.FUNC
        case "go" =>  GOTOKEN.GO
        case "goto" =>  GOTOKEN.GOTO
        case "if" =>  GOTOKEN.IF
        case "import" =>  GOTOKEN.IMPORT
        case "interface" =>  GOTOKEN.INTERFACE
        case "map" =>  GOTOKEN.MAP
        case "package" =>  GOTOKEN.PACKAGE
        case "range" =>  GOTOKEN.RANGE
        case "select" =>  GOTOKEN.SELECT
        case "struct" =>  GOTOKEN.STRUCT
        case "switch" =>  GOTOKEN.SWITCH
        case "type" =>  GOTOKEN.TYPE
        case "var" =>  GOTOKEN.VAR
        case "return" =>  GOTOKEN.RETURN

        case "type_identifier" => GOTOKEN.TYPE_IDENTIFIER

        case "field_identifier" =>  GOTOKEN.FIELD_IDENTIFIER

        case "true" =>  GOTOKEN.TRUE
        case "false" =>  GOTOKEN.FALSE
        case "nil" =>  GOTOKEN.NIL

        case "(" =>  GOTOKEN.LPAREN
        case ")" =>  GOTOKEN.RPAREN
        case "{" =>  GOTOKEN.LBRACE
        case "}" =>  GOTOKEN.RBRACE
        case "[" =>  GOTOKEN.LBRACK
        case "]" =>  GOTOKEN.RBRACK

        case "=" =>  GOTOKEN.EQ
        case ":=" =>  GOTOKEN.COLONEQ
        case "+" =>  GOTOKEN.PLUS
        case "-" =>  GOTOKEN.MINUS
        case "*" =>  GOTOKEN.MULT
        case "/" =>  GOTOKEN.DIV
        case "%" =>  GOTOKEN.MOD
        case "~" =>  GOTOKEN.TILDE
        case "<" =>  GOTOKEN.LT
        case "<-" =>  GOTOKEN.ARROW
        case ">" =>  GOTOKEN.GT
        case "<<" =>  GOTOKEN.GTGT
        case ">>" =>  GOTOKEN.LTLT
        case "==" =>  GOTOKEN.EQEQ
        case "+=" =>  GOTOKEN.PLUSEQ
        case "-=" =>  GOTOKEN.MINUSEQ
        case "*=" =>  GOTOKEN.MULTEQ
        case "/=" =>  GOTOKEN.DIVEQ
        case "%=" =>  GOTOKEN.MODEQ
        case "&=" =>  GOTOKEN.ANDEQ
        case "|=" =>  GOTOKEN.OREQ
        case "^=" =>  GOTOKEN.XOREQ
        case ">=" =>  GOTOKEN.GTEQ
        case "<=" =>  GOTOKEN.LTEQ
        case "!=" =>  GOTOKEN.NOTEQ
        case ">>=" =>  GOTOKEN.GTGTEQ
        case "<<=" =>  GOTOKEN.LTLTEQ
        case "^" =>  GOTOKEN.XOR
        case "&" =>  GOTOKEN.AND
        case "&&" =>  GOTOKEN.ANDAND
        case "&^" =>  GOTOKEN.ANDXOR
        case "&^=" =>  GOTOKEN.ANDXOREQ
        case "..." =>  GOTOKEN.ELLIPSIS
        case "|" =>  GOTOKEN.OR
        case "||" =>  GOTOKEN.OROR
        case "!" =>  GOTOKEN.NOT
        case "++" =>  GOTOKEN.PLUSPLUS
        case "--" =>  GOTOKEN.MINUSMINUS
        case ":" =>  GOTOKEN.COLON
        case ";" =>  GOTOKEN.SEMICOLON
        case "," =>  GOTOKEN.COMMA
        case "." =>  GOTOKEN.DOT

        case "comment" =>  GOTOKEN.COMMENT

        case "raw_string_literal" | "\"" | "interpreted_string_literal" =>  GOTOKEN.DOUBLE_QUOTED_STRING
        case "rune_literal" =>  GOTOKEN.SINGLE_QUOTED_STRING

        case "identifier" | "blank_identifier" | "package_identifier" | "label_name" | "iota" =>  GOTOKEN.IDENTIFIER
        case "\n" =>  GOTOKEN.WHITESPACE
        case _ => GOTOKEN.BAD_CHARACTER
    }
    token
}