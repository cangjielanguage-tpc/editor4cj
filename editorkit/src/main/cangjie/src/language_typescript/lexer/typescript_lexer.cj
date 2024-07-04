/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_typescript.lexer

func getTypescriptTokenFromStr(str: String): TYPESCRIPTTOKEN {
    let typescriptTypeStr: String = str
    var token: TYPESCRIPTTOKEN = match (typescriptTypeStr) {
        case "number" => TYPESCRIPTTOKEN.NUMBER_LITERAL

        case "function" => TYPESCRIPTTOKEN.FUNC
        case "prototype" => TYPESCRIPTTOKEN.PROTOTYPE
        case "debugger" => TYPESCRIPTTOKEN.DEBUGGER
        case "super" => TYPESCRIPTTOKEN.SUPER
        case "any" => TYPESCRIPTTOKEN.ANY
        case "this" => TYPESCRIPTTOKEN.THIS
        case "async" => TYPESCRIPTTOKEN.ASYNC
        case "await" => TYPESCRIPTTOKEN.AWAIT
        case "export" => TYPESCRIPTTOKEN.EXPORT
        case "from" => TYPESCRIPTTOKEN.FROM
        case "extends" => TYPESCRIPTTOKEN.EXTENDS
        case "declare" => TYPESCRIPTTOKEN.DECLARE
        case "final" => TYPESCRIPTTOKEN.FINAL
        case "implements" => TYPESCRIPTTOKEN.IMPLEMENTS
        case "native" => TYPESCRIPTTOKEN.NATIVE
        case "private" => TYPESCRIPTTOKEN.PRIVATE
        case "protected" => TYPESCRIPTTOKEN.PROTECTED
        case "public" => TYPESCRIPTTOKEN.PUBLIC
        case "static" => TYPESCRIPTTOKEN.STATIC
        case "synchronized" => TYPESCRIPTTOKEN.SYNCHRONIZED
        case "constructor" => TYPESCRIPTTOKEN.CONSTRUCTOR
        case "throws" => TYPESCRIPTTOKEN.THROWS
        case "transient" => TYPESCRIPTTOKEN.TRANSIENT
        case "volatile" => TYPESCRIPTTOKEN.VOLATILE
        case "yield" => TYPESCRIPTTOKEN.YIELD
        case "delete" => TYPESCRIPTTOKEN.DELETE
        case "new" => TYPESCRIPTTOKEN.NEW
        case "in" => TYPESCRIPTTOKEN.IN
        case "instanceof" => TYPESCRIPTTOKEN.INSTANCEOF
        case "typeof" => TYPESCRIPTTOKEN.TYPEOF
        case "of" => TYPESCRIPTTOKEN.OF
        case "keyof" => TYPESCRIPTTOKEN.KEYOF
        case "type" => TYPESCRIPTTOKEN.TYPE
        case "with" => TYPESCRIPTTOKEN.WITH
        case "as" => TYPESCRIPTTOKEN.AS
        case "is" => TYPESCRIPTTOKEN.IS
        case "break" => TYPESCRIPTTOKEN.BREAK
        case "case" => TYPESCRIPTTOKEN.CASE
        case "catch" => TYPESCRIPTTOKEN.CATCH
        case "continue" => TYPESCRIPTTOKEN.CONTINUE
        case "default" => TYPESCRIPTTOKEN.DEFAULT
        case "do" => TYPESCRIPTTOKEN.DO
        case "else" => TYPESCRIPTTOKEN.ELSE
        case "finally" => TYPESCRIPTTOKEN.FINALLY
        case "for" => TYPESCRIPTTOKEN.FOR
        case "goto" => TYPESCRIPTTOKEN.GOTO
        case "if" => TYPESCRIPTTOKEN.IF
        case "import" => TYPESCRIPTTOKEN.IMPORT
        case "package" => TYPESCRIPTTOKEN.PACKAGE
        case "readonly" => TYPESCRIPTTOKEN.READONLY
        case "return" => TYPESCRIPTTOKEN.RETURN
        case "switch" => TYPESCRIPTTOKEN.SWITCH
        case "throw" => TYPESCRIPTTOKEN.THROW
        case "try" => TYPESCRIPTTOKEN.TRY
        case "while" => TYPESCRIPTTOKEN.WHILE
        case "get" => TYPESCRIPTTOKEN.GET
        case "set" => TYPESCRIPTTOKEN.SET
        case "namespace" => TYPESCRIPTTOKEN.NAMESPACE
        case "using" => TYPESCRIPTTOKEN.USING
        case "override" => TYPESCRIPTTOKEN.OVERRIDE
        case "abstract" => TYPESCRIPTTOKEN.ABSTRACT
        case "infer" => TYPESCRIPTTOKEN.INFER
        case "satisfies" => TYPESCRIPTTOKEN.SATISFIES

        case "class" => TYPESCRIPTTOKEN.CLASS
        case "interface" => TYPESCRIPTTOKEN.INTERFACE
        case "enum" => TYPESCRIPTTOKEN.ENUM
        case "module" => TYPESCRIPTTOKEN.MODULE
        case "bigint" => TYPESCRIPTTOKEN.BIGINT
        case "const" => TYPESCRIPTTOKEN.CONST
        case "var" => TYPESCRIPTTOKEN.VAR
        case "let" => TYPESCRIPTTOKEN.LET
        case "predefined_type" => TYPESCRIPTTOKEN.PREDEFINED_TYPE

        case "true" => TYPESCRIPTTOKEN.TRUE
        case "false" => TYPESCRIPTTOKEN.FALSE
        case "null" => TYPESCRIPTTOKEN.NULL
        case "NaN" => TYPESCRIPTTOKEN.NAN
        case "undefined" => TYPESCRIPTTOKEN.UNDEFINED

        case "==" => TYPESCRIPTTOKEN.EQEQ
        case "!=" => TYPESCRIPTTOKEN.NOTEQ
        case "||" => TYPESCRIPTTOKEN.OROR
        case "++" => TYPESCRIPTTOKEN.PLUSPLUS
        case "--" => TYPESCRIPTTOKEN.MINUSMINUS

        case "<" => TYPESCRIPTTOKEN.LT
        case "<<" => TYPESCRIPTTOKEN.LTLT
        case "<=" => TYPESCRIPTTOKEN.LTEQ
        case "<<=" => TYPESCRIPTTOKEN.LTLTEQ

        case ">" => TYPESCRIPTTOKEN.GT
        case ">>" => TYPESCRIPTTOKEN.GTGT
        case ">>>" => TYPESCRIPTTOKEN.GTGTGT
        case ">=" => TYPESCRIPTTOKEN.GTEQ
        case ">>=" => TYPESCRIPTTOKEN.GTGTEQ
        case ">>>=" => TYPESCRIPTTOKEN.GTGTGTEQ

        case "&" => TYPESCRIPTTOKEN.AND
        case "&&" => TYPESCRIPTTOKEN.ANDAND

        case "+=" => TYPESCRIPTTOKEN.PLUSEQ
        case "-=" => TYPESCRIPTTOKEN.MINUSEQ
        case "*=" => TYPESCRIPTTOKEN.MULTEQ
        case "/=" => TYPESCRIPTTOKEN.DIVEQ
        case "&=" => TYPESCRIPTTOKEN.ANDEQ
        case "|=" => TYPESCRIPTTOKEN.OREQ
        case "^=" => TYPESCRIPTTOKEN.XOREQ
        case "%=" => TYPESCRIPTTOKEN.MODEQ

        case "(" => TYPESCRIPTTOKEN.LPAREN
        case ")" => TYPESCRIPTTOKEN.RPAREN
        case "{" => TYPESCRIPTTOKEN.LBRACE
        case "}" => TYPESCRIPTTOKEN.RBRACE
        case "[" => TYPESCRIPTTOKEN.LBRACK
        case "]" => TYPESCRIPTTOKEN.RBRACK
        case ";" => TYPESCRIPTTOKEN.SEMICOLON
        case "," => TYPESCRIPTTOKEN.COMMA
        case "." => TYPESCRIPTTOKEN.DOT
        case "..." => TYPESCRIPTTOKEN.ELLIPSIS

        case "=" => TYPESCRIPTTOKEN.EQ
        case "!" => TYPESCRIPTTOKEN.NOT
        case "~" => TYPESCRIPTTOKEN.TILDE
        case "?" => TYPESCRIPTTOKEN.QUEST
        case ":" => TYPESCRIPTTOKEN.COLON
        case "+" => TYPESCRIPTTOKEN.PLUS
        case "-" => TYPESCRIPTTOKEN.MINUS
        case "*" => TYPESCRIPTTOKEN.MULT
        case "/" => TYPESCRIPTTOKEN.DIV
        case "|" => TYPESCRIPTTOKEN.OR
        case "^" => TYPESCRIPTTOKEN.XOR
        case "%" => TYPESCRIPTTOKEN.MOD
        case "=>" => TYPESCRIPTTOKEN.ARROW
        case "**=" =>  TYPESCRIPTTOKEN.MULTI_EQ
        case "&&=" =>  TYPESCRIPTTOKEN.AND_ED
        case "||=" =>  TYPESCRIPTTOKEN.OR_EQ
        case "**" =>  TYPESCRIPTTOKEN.MULTI_MULTI
        case "===" =>  TYPESCRIPTTOKEN.EQEQEQ
        case "!==" =>  TYPESCRIPTTOKEN.NOTEQEQ
        case "`" =>  TYPESCRIPTTOKEN.TICK
        case "\${" =>  TYPESCRIPTTOKEN.DOLLAR_LBRACE
        case "@" =>  TYPESCRIPTTOKEN.AT
        case "optional_chain" => TYPESCRIPTTOKEN.QUEST_DOT
        case "{|" | "|}" => TYPESCRIPTTOKEN.FLOW_TYPE

        case "require" => TYPESCRIPTTOKEN.REQUIRE

        case "hash_bang_line" => TYPESCRIPTTOKEN.SHEBANG

        case "comment" => TYPESCRIPTTOKEN.COMMENT

        case "'" | "\"" | "string_fragment" | "string" => TYPESCRIPTTOKEN.QUOTED_STRING

        case "identifier" | "property_identifier" | "<template>" | "</template>" | "target" | "_glimmer_template_content" | "regex_pattern" | "regex_flags" | "_automatic_semicolon" | "html_comment" | "type_identifier" | "global" | "shorthand_property_identifier_pattern" | "nested_identifier" | "unique symbol" => TYPESCRIPTTOKEN.IDENTIFIER
        case "escape_sequence" => TYPESCRIPTTOKEN.WHITESPACE

        case _ => TYPESCRIPTTOKEN.BAD_CHARACTER
    }
    token
}