/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj.lexer

func getCJTokenFromStr(str: String): CJTOKEN {
    let cjTypeStr: String = str
    var token: CJTOKEN = match (cjTypeStr) {
        case "integerLiteral" => CJTOKEN.INT_LITERAL
        case "floatLiteral" => CJTOKEN.FLOAT_LITERAL

        case "ABSTRACT" => CJTOKEN.ABSTRACT
        case "BREAK" => CJTOKEN.BREAK
        case "CASE" => CJTOKEN.CASE
        case "CATCH" => CJTOKEN.CATCH
        case "CLASS" => CJTOKEN.CLASS
        case "CONST" => CJTOKEN.CONST
        case "CONTINUE" => CJTOKEN.CONTINUE
        case "DO" => CJTOKEN.DO
        case "ELSE" => CJTOKEN.ELSE
        case "ENUM" => CJTOKEN.ENUM
        case "EXTENDS" => CJTOKEN.EXTENDS
        case "FINALLY" => CJTOKEN.FINALLY
        case "FOR" => CJTOKEN.FOR
        case "IF" => CJTOKEN.IF
        case "IMPLEMENTS" => CJTOKEN.IMPLEMENTS
        case "IMPORT" => CJTOKEN.IMPORT
        case "INTERFACE" => CJTOKEN.INTERFACE
        case "PACKAGE" => CJTOKEN.PACKAGE
        case "PRIVATE" => CJTOKEN.PRIVATE
        case "PROTECTED" => CJTOKEN.PROTECTED
        case "PUBLIC" => CJTOKEN.PUBLIC
        case "STATIC" => CJTOKEN.STATIC
        case "SUPER" => CJTOKEN.SUPER
        case "SYNCHRONIZED" => CJTOKEN.SYNCHRONIZED
        case "THIS" => CJTOKEN.THIS
        case "THROW" => CJTOKEN.THROW
        case "TRY" => CJTOKEN.TRY
        case "WHILE" => CJTOKEN.WHILE
        case "RETURN" => CJTOKEN.RETURN
        case "WHEN" => CJTOKEN.WHEN
        case "FUNC" => CJTOKEN.FUNC
        case "TYPE" => CJTOKEN.TYPE
        case "INIT" => CJTOKEN.INIT
        case "IS" => CJTOKEN.IS
        case "AS" => CJTOKEN.AS
        case "IN" => CJTOKEN.IN
        case "MATCH" => CJTOKEN.MATCH
        case "FROM" => CJTOKEN.FROM
        case "WHERE" => CJTOKEN.WHERE
        case "EXTEND" => CJTOKEN.EXTEND
        case "SPAWN" => CJTOKEN.SPAWN
        case "MACRO" => CJTOKEN.MACRO
        case "QUOTE" => CJTOKEN.QUOTE
        case "FOREIGN" => CJTOKEN.FOREIGN
        case "PROP" => CJTOKEN.PROP
        case "MUT" => CJTOKEN.MUT
        case "UNSAFE" => CJTOKEN.UNSAFE
        case "STRUCT" => CJTOKEN.STRUCT
        case "OPERATOR" => CJTOKEN.OPERATOR
        case "OVERRIDE" => CJTOKEN.OVERRIDE
        case "REDEF" => CJTOKEN.REDEF
        case "OPEN" => CJTOKEN.OPEN
        case "SEALED" => CJTOKEN.SEALED

        case "LET" => CJTOKEN.LET
        case "VAR" => CJTOKEN.VAR
        case "BOOLEAN" => CJTOKEN.BOOLEAN
        case "CHAR" => CJTOKEN.CHAR
        case "Int8" | "Int16" | "Int32" | "Int64" | "UInt8" | "UInt16" | "UInt32" | "UInt64" | "Float16" | "Float32" | "Float64" => CJTOKEN.NUMBER
        case "String" => CJTOKEN.STRING
        case "INTNATIVE" => CJTOKEN.INTNATIVE
        case "UINTNATIVE" => CJTOKEN.UINTNATIVE
        case "NOTHING" => CJTOKEN.NOTHING
        case "UNIT" => CJTOKEN.UNIT
        case "VARRAY" => CJTOKEN.VARRAY
        case "INOUT" => CJTOKEN.INOUT
        case "typeIdentifier" => CJTOKEN.TYPE_IDENTIFIER

        case "TRUE" => CJTOKEN.TRUE
        case "FALSE" => CJTOKEN.FALSE

        case "==" => CJTOKEN.EQEQ
        case "!=" => CJTOKEN.NOTEQ
        case "||" => CJTOKEN.OROR
        case "++" => CJTOKEN.PLUSPLUS
        case "--" => CJTOKEN.MINUSMINUS
        case "<" => CJTOKEN.LT
        case "<<" => CJTOKEN.LTLT
        case "<=" => CJTOKEN.LTEQ
        case "<<=" => CJTOKEN.LTLTEQ
        case ">" => CJTOKEN.GT
        case ">>" => CJTOKEN.GTGT
        case ">=" => CJTOKEN.GTEQ
        case ">>=" => CJTOKEN.GTGTEQ
        case "&" => CJTOKEN.AND
        case "&&" => CJTOKEN.ANDAND
        case "+=" => CJTOKEN.PLUSEQ
        case "-=" => CJTOKEN.MINUSEQ
        case "*=" => CJTOKEN.MULTEQ
        case "**=" => CJTOKEN.MULTMULTEQ
        case "/=" => CJTOKEN.DIVEQ
        case "&=" => CJTOKEN.ANDEQ
        case "&&=" => CJTOKEN.ANDANDEQ
        case "|=" => CJTOKEN.OREQ
        case "||=" => CJTOKEN.OROREQ
        case "^=" => CJTOKEN.XOREQ
        case "%=" => CJTOKEN.MODEQ
        case "$(" | "(" => CJTOKEN.LPAREN
        case ")" => CJTOKEN.RPAREN
        case "\${" | "{" => CJTOKEN.LBRACE
        case "}" => CJTOKEN.RBRACE
        case "[" => CJTOKEN.LBRACK
        case "]" => CJTOKEN.RBRACK
        case "," => CJTOKEN.COMMA
        case "." => CJTOKEN.DOT
        case "=" => CJTOKEN.EQ
        case "!" => CJTOKEN.NOT
        case "~" => CJTOKEN.TILDE
        case ":" => CJTOKEN.COLON
        case "+" => CJTOKEN.PLUS
        case "-" => CJTOKEN.MINUS
        case "*" => CJTOKEN.MULT
        case "/" => CJTOKEN.DIV
        case "|" => CJTOKEN.OR
        case "^" => CJTOKEN.XOR
        case "%" => CJTOKEN.MOD
        case "->" => CJTOKEN.ARROW
        case "$" => CJTOKEN.DOLLAR
        case ";" => CJTOKEN.SEMICOLON
        case "<:" => CJTOKEN.LTCOLON
        case "@" => CJTOKEN.AT
        case "**" => CJTOKEN.MULTMULT
        case "?" => CJTOKEN.QUEST
        case "??" => CJTOKEN.QUESTQUEST
        case "|>" => CJTOKEN.ORGT
        case "~>" => CJTOKEN.TILDEGT
        case "..=" => CJTOKEN.DOTDOTEQ
        case ".." => CJTOKEN.DOTDOT
        case "=>" => CJTOKEN.EQGT
        case "..." => CJTOKEN.DOTDOTDOT
        case "#" => CJTOKEN.POUND
        case "\\" => CJTOKEN.BSLASH

        case "WS" | "\"" | "b\"" | "jQuoteOpen" | "\"\"\"" | "b'" | "'" | "lineStringContent_token1" | "multilineRawStringLiteral" | "multiLineStringContent" | "lineStringContent" | "lineStringLiteral" | "multiLineStringLiteral" | "stringLiteral" => CJTOKEN.QUOTED_STRING

        case "MAIN" | "println" | "print" => CJTOKEN.FUNCTION

        case "comment" => CJTOKEN.COMMENT

        case "@CallingConv[" | "CDECL" | "_" | "`" | "varBindingPattern" | "identifier" => CJTOKEN.IDENTIFIER

        case "escapeSeq" => CJTOKEN.ESCAPE_SEQ

        case _ => CJTOKEN.BAD_CHARACTER
    }
    token
}