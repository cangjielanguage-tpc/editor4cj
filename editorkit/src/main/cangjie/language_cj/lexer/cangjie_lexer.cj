/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj.lexer

func getCJTokenFromStr(str: String): CJTOKEN {
    let cjTypeStr: String = str
    var token: CJTOKEN = match (cjTypeStr) {
        case "integerLiteral" => CJTOKEN.INT_LITERAL
        case "floatLiteral" => CJTOKEN.FLOAT_LITERAL
        case "booleanLiteral" => CJTOKEN.BOOLEAN_LITERAL
        case "runeLiteral" => CJTOKEN.CHAR_LITERAL
        case "byteLiteral" => CJTOKEN.BYTE_LITERAL
        case "unitLiteral" => CJTOKEN.UNIT_LITERAL
        case "arrayLiteral" => CJTOKEN.ARRAY_LITERAL

        case "abstract" => CJTOKEN.ABSTRACT
        case "break" => CJTOKEN.BREAK
        case "case" => CJTOKEN.CASE
        case "catch" => CJTOKEN.CATCH
        case "class" => CJTOKEN.CLASS
        case "const" => CJTOKEN.CONST
        case "continue" => CJTOKEN.CONTINUE
        case "do" => CJTOKEN.DO
        case "else" => CJTOKEN.ELSE
        case "enum" => CJTOKEN.ENUM
        case "extends" => CJTOKEN.EXTENDS
        case "finally" => CJTOKEN.FINALLY
        case "for" => CJTOKEN.FOR
        case "if" => CJTOKEN.IF
        case "implements" => CJTOKEN.IMPLEMENTS
        case "import" => CJTOKEN.IMPORT
        case "interface" => CJTOKEN.INTERFACE
        case "package" => CJTOKEN.PACKAGE
        case "private" => CJTOKEN.PRIVATE
        case "protected" => CJTOKEN.PROTECTED
        case "public" => CJTOKEN.PUBLIC
        case "static" => CJTOKEN.STATIC
        case "super" => CJTOKEN.SUPER
        case "synchronized" => CJTOKEN.SYNCHRONIZED
        case "this" => CJTOKEN.THIS
        case "throw" => CJTOKEN.THROW
        case "try" => CJTOKEN.TRY
        case "while" => CJTOKEN.WHILE
        case "return" => CJTOKEN.RETURN
        case "when" => CJTOKEN.WHEN
        case "func" => CJTOKEN.FUNC
        case "type" => CJTOKEN.TYPE
        case "init" => CJTOKEN.INIT
        case "is" => CJTOKEN.IS
        case "as" => CJTOKEN.AS
        case "in" => CJTOKEN.IN
        case "match" => CJTOKEN.MATCH
        case "from" => CJTOKEN.FROM
        case "where" => CJTOKEN.WHERE
        case "extend" => CJTOKEN.EXTEND
        case "spawn" => CJTOKEN.SPAWN
        case "macro" => CJTOKEN.MACRO
        case "quote" => CJTOKEN.QUOTE
        case "foreign" => CJTOKEN.FOREIGN
        case "prop" => CJTOKEN.PROP
        case "mut" => CJTOKEN.MUT
        case "unsafe" => CJTOKEN.UNSAFE
        case "struct" => CJTOKEN.STRUCT
        case "operator" => CJTOKEN.OPERATOR
        case "override" => CJTOKEN.OVERRIDE
        case "redef" => CJTOKEN.REDEF
        case "open" => CJTOKEN.OPEN
        case "sealed" => CJTOKEN.SEALED

        case "let" => CJTOKEN.LET
        case "var" => CJTOKEN.VAR
        case "boolean" => CJTOKEN.BOOLEAN
        case "char" => CJTOKEN.CHAR
        case "Int8" | "Int16" | "Int32" | "Int64" | "UInt8" | "UInt16" | "UInt32" | "UInt64" | "Float16" | "Float32" | "Float64" => CJTOKEN.NUMBER
        case "String" => CJTOKEN.STRING
        case "intnative" => CJTOKEN.INTNATIVE
        case "uintnative" => CJTOKEN.UINTNATIVE
        case "nothing" => CJTOKEN.NOTHING
        case "unit" => CJTOKEN.UNIT
        case "varray" => CJTOKEN.VARRAY
        case "inout" => CJTOKEN.INOUT
        case "typeIdentifier" => CJTOKEN.TYPE_IDENTIFIER

        case "true" => CJTOKEN.TRUE
        case "false" => CJTOKEN.FALSE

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

        case "main" | "println" | "print" => CJTOKEN.FUNCTION

        case "comment" | "lineComment" | "blockComment" => CJTOKEN.COMMENT

        case "className" | "enumName" | "interfaceName" | "structName" | "typeAliasName" => CJTOKEN.TYPE_IDENTIFIER

        case "funcName" | "macroName" => CJTOKEN.FUNCTION

        case "propertyName" => CJTOKEN.PROP

        case "packageName" | "paraName" | "variableName" => CJTOKEN.IDENTIFIER

        case "@CallingConv[" | "CDECL" | "_" | "`" | "varBindingPattern" | "identifier" => CJTOKEN.IDENTIFIER

        case "escapeSeq" => CJTOKEN.ESCAPE_SEQ

        case _ => CJTOKEN.BAD_CHARACTER
    }
    token
}