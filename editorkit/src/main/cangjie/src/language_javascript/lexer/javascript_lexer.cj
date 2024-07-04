/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_javascript.lexer

func getJavascriptTokenFromStr(str: String): JAVASCRIPTTOKEN {
    let javascriptTypeStr: String = str
    var token: JAVASCRIPTTOKEN = match (javascriptTypeStr) {
        case "number" =>  JAVASCRIPTTOKEN.NUMBER_LITERAL

        case "function" =>  JAVASCRIPTTOKEN.FUNC
        case "prototype" =>  JAVASCRIPTTOKEN.PROTOTYPE
        case "debugger" =>  JAVASCRIPTTOKEN.DEBUGGER
        case "super" =>  JAVASCRIPTTOKEN.SUPER
        case "this" =>  JAVASCRIPTTOKEN.THIS
        case "async" =>  JAVASCRIPTTOKEN.ASYNC
        case "await" =>  JAVASCRIPTTOKEN.AWAIT
        case "export" =>  JAVASCRIPTTOKEN.EXPORT
        case "from" =>  JAVASCRIPTTOKEN.FROM
        case "extends" =>  JAVASCRIPTTOKEN.EXTENDS
        case "final" =>  JAVASCRIPTTOKEN.FINAL
        case "implements" =>  JAVASCRIPTTOKEN.IMPLEMENTS
        case "native" =>  JAVASCRIPTTOKEN.NATIVE
        case "private" =>  JAVASCRIPTTOKEN.PRIVATE
        case "protected" =>  JAVASCRIPTTOKEN.PROTECTED
        case "public" =>  JAVASCRIPTTOKEN.PUBLIC
        case "static" =>  JAVASCRIPTTOKEN.STATIC
        case "synchronized" =>  JAVASCRIPTTOKEN.SYNCHRONIZED
        case "throws" =>  JAVASCRIPTTOKEN.THROWS
        case "transient" =>  JAVASCRIPTTOKEN.TRANSIENT
        case "volatile" =>  JAVASCRIPTTOKEN.VOLATILE
        case "yield" =>  JAVASCRIPTTOKEN.YIELD
        case "delete" =>  JAVASCRIPTTOKEN.DELETE
        case "new" =>  JAVASCRIPTTOKEN.NEW
        case "in" =>  JAVASCRIPTTOKEN.IN
        case "instanceof" =>  JAVASCRIPTTOKEN.INSTANCEOF
        case "typeof" =>  JAVASCRIPTTOKEN.TYPEOF
        case "of" =>  JAVASCRIPTTOKEN.OF
        case "with" =>  JAVASCRIPTTOKEN.WITH
        case "break" =>  JAVASCRIPTTOKEN.BREAK
        case "case" =>  JAVASCRIPTTOKEN.CASE
        case "catch" =>  JAVASCRIPTTOKEN.CATCH
        case "continue" =>  JAVASCRIPTTOKEN.CONTINUE
        case "default" =>  JAVASCRIPTTOKEN.DEFAULT
        case "do" =>  JAVASCRIPTTOKEN.DO
        case "else" =>  JAVASCRIPTTOKEN.ELSE
        case "finally" =>  JAVASCRIPTTOKEN.FINALLY
        case "for" =>  JAVASCRIPTTOKEN.FOR
        case "goto" =>  JAVASCRIPTTOKEN.GOTO
        case "if" =>  JAVASCRIPTTOKEN.IF
        case "import" =>  JAVASCRIPTTOKEN.IMPORT
        case "package" =>  JAVASCRIPTTOKEN.PACKAGE
        case "return" =>  JAVASCRIPTTOKEN.RETURN
        case "switch" =>  JAVASCRIPTTOKEN.SWITCH
        case "throw" =>  JAVASCRIPTTOKEN.THROW
        case "try" =>  JAVASCRIPTTOKEN.TRY
        case "while" =>  JAVASCRIPTTOKEN.WHILE
        case "get" =>  JAVASCRIPTTOKEN.GET
        case "set" =>  JAVASCRIPTTOKEN.SET
        case "as" =>  JAVASCRIPTTOKEN.AS
        case "static get" => JAVASCRIPTTOKEN.STATIC_GET

        case "class" =>  JAVASCRIPTTOKEN.CLASS
        case "interface" =>  JAVASCRIPTTOKEN.INTERFACE
        case "enum" =>  JAVASCRIPTTOKEN.ENUM
        case "boolean" =>  JAVASCRIPTTOKEN.BOOLEAN
        case "byte" =>  JAVASCRIPTTOKEN.BYTE
        case "char" =>  JAVASCRIPTTOKEN.CHAR
        case "double" =>  JAVASCRIPTTOKEN.DOUBLE
        case "float" =>  JAVASCRIPTTOKEN.FLOAT
        case "int" =>  JAVASCRIPTTOKEN.INT
        case "long" =>  JAVASCRIPTTOKEN.LONG
        case "short" =>  JAVASCRIPTTOKEN.SHORT
        case "void" =>  JAVASCRIPTTOKEN.VOID
        case "const" =>  JAVASCRIPTTOKEN.CONST
        case "var" =>  JAVASCRIPTTOKEN.VAR
        case "let" =>  JAVASCRIPTTOKEN.LET

        case "true" =>  JAVASCRIPTTOKEN.TRUE
        case "false" =>  JAVASCRIPTTOKEN.FALSE
        case "null" =>  JAVASCRIPTTOKEN.NULL
        case "NaN" =>  JAVASCRIPTTOKEN.NAN
        case "undefined" =>  JAVASCRIPTTOKEN.UNDEFINED

        case "==" =>  JAVASCRIPTTOKEN.EQEQ
        case "!=" =>  JAVASCRIPTTOKEN.NOTEQ
        case "||" =>  JAVASCRIPTTOKEN.OROR
        case "++" =>  JAVASCRIPTTOKEN.PLUSPLUS
        case "--" =>  JAVASCRIPTTOKEN.MINUSMINUS

        case "<" =>  JAVASCRIPTTOKEN.LT
        case "<<" =>  JAVASCRIPTTOKEN.LTLT
        case "<=" =>  JAVASCRIPTTOKEN.LTEQ
        case "<<=" =>  JAVASCRIPTTOKEN.LTLTEQ

        case ">" =>  JAVASCRIPTTOKEN.GT
        case ">>" =>  JAVASCRIPTTOKEN.GTGT
        case ">>>" =>  JAVASCRIPTTOKEN.GTGTGT
        case ">=" =>  JAVASCRIPTTOKEN.GTEQ
        case ">>=" =>  JAVASCRIPTTOKEN.GTGTEQ
        case ">>>=" =>  JAVASCRIPTTOKEN.GTGTGTEQ

        case "&" =>  JAVASCRIPTTOKEN.AND
        case "&&" =>  JAVASCRIPTTOKEN.ANDAND

        case "+=" =>  JAVASCRIPTTOKEN.PLUSEQ
        case "-=" =>  JAVASCRIPTTOKEN.MINUSEQ
        case "*=" =>  JAVASCRIPTTOKEN.MULTEQ
        case "/=" =>  JAVASCRIPTTOKEN.DIVEQ
        case "&=" =>  JAVASCRIPTTOKEN.ANDEQ
        case "|=" =>  JAVASCRIPTTOKEN.OREQ
        case "^=" =>  JAVASCRIPTTOKEN.XOREQ
        case "%=" =>  JAVASCRIPTTOKEN.MODEQ

        case "(" =>  JAVASCRIPTTOKEN.LPAREN
        case ")" =>  JAVASCRIPTTOKEN.RPAREN
        case "{" =>  JAVASCRIPTTOKEN.LBRACE
        case "}" =>  JAVASCRIPTTOKEN.RBRACE
        case "[" =>  JAVASCRIPTTOKEN.LBRACK
        case "]" =>  JAVASCRIPTTOKEN.RBRACK
        case ";" =>  JAVASCRIPTTOKEN.SEMICOLON
        case "," =>  JAVASCRIPTTOKEN.COMMA
        case "." =>  JAVASCRIPTTOKEN.DOT
        case "..." =>  JAVASCRIPTTOKEN.ELLIPSIS

        case "=" =>  JAVASCRIPTTOKEN.EQ
        case "!" =>  JAVASCRIPTTOKEN.NOT
        case "~" =>  JAVASCRIPTTOKEN.TILDE
        case "?" =>  JAVASCRIPTTOKEN.QUEST
        case ":" =>  JAVASCRIPTTOKEN.COLON
        case "+" =>  JAVASCRIPTTOKEN.PLUS
        case "-" =>  JAVASCRIPTTOKEN.MINUS
        case "*" =>  JAVASCRIPTTOKEN.MULT
        case "/" =>  JAVASCRIPTTOKEN.DIV
        case "|" =>  JAVASCRIPTTOKEN.OR
        case "^" =>  JAVASCRIPTTOKEN.XOR
        case "%" =>  JAVASCRIPTTOKEN.MOD
        case "=>" =>  JAVASCRIPTTOKEN.ARROW
        case "**=" =>  JAVASCRIPTTOKEN.MULTI_EQ
        case "&&=" =>  JAVASCRIPTTOKEN.AND_ED
        case "||=" =>  JAVASCRIPTTOKEN.OR_EQ
        case "**" =>  JAVASCRIPTTOKEN.MULTI_MULTI
        case "===" =>  JAVASCRIPTTOKEN.EQEQEQ
        case "!==" =>  JAVASCRIPTTOKEN.NOTEQEQ
        case "`" =>  JAVASCRIPTTOKEN.TICK
        case "\${" =>  JAVASCRIPTTOKEN.DOLLAR_LBRACE
        case "@" =>  JAVASCRIPTTOKEN.AT
        case "optional_chain" => JAVASCRIPTTOKEN.QUEST_DOT

        case "hash_bang_line" => JAVASCRIPTTOKEN.SHEBANG

        case "comment" =>  JAVASCRIPTTOKEN.COMMENT

        case "string" | "string_fragment" | "'" | "\"" | "html_character_reference" =>  JAVASCRIPTTOKEN.QUOTED_STRING

        case "identifier" | "property_identifier" | "html_comment" | "</" | "/>" | "<template>" | "</template>" | "regex" | "regex_pattern" | "regex_flags" | "_glimmer_template_content" | "_automatic_semicolon" | "target" =>  JAVASCRIPTTOKEN.IDENTIFIER
        case "escape_sequence" =>  JAVASCRIPTTOKEN.WHITESPACE
        case _ => JAVASCRIPTTOKEN.BAD_CHARACTER
    }
    token
}