/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_swift.lexer

var swiftTypeArr: Array<String> = ["Int", "UInt", "Float", "Double", "Bool", "String", "Character", "Optional", "Dictionay", "Set", "Array", "Any", "AnyObject"]
func isSwiftType(name: String) {
    if (swiftTypeArr.contains(name)) {
        return true
    }
    return false
}

func getSwiftTokenFromStr(str: String, name: String): SWIFTTOKEN {
    let swiftTypeStr: String = str

    if (isSwiftType(name)) {
        return SWIFTTOKEN.EXTERNAL_TYPE
    }

    var token: SWIFTTOKEN = match (swiftTypeStr) {
        case "u" | "integer_literal" | "hex_literal" | "oct_literal" | "bin_literal" | "real_literal" => SWIFTTOKEN.
            NUMBER_LITERAL

        case "as" => SWIFTTOKEN.AS
        case "do" => SWIFTTOKEN.DO
        case "enum" => SWIFTTOKEN.ENUM
        case "break" => SWIFTTOKEN.BREAK
        case "continue" => SWIFTTOKEN.CONTINUE
        case "for" => SWIFTTOKEN.FOR
        case "while" => SWIFTTOKEN.WHILE
        case "return" => SWIFTTOKEN.RETURN
        case "if" => SWIFTTOKEN.IF
        case "switch" => SWIFTTOKEN.SWITCH
        case "fallthrough" => SWIFTTOKEN.FALLTHROUGH
        case "case" => SWIFTTOKEN.CASE
        case "guard" => SWIFTTOKEN.GUARD
        case "self" => SWIFTTOKEN.SELF
        case "actor" => SWIFTTOKEN.ACTOR
        case "async" => SWIFTTOKEN.ASYNC
        case "await" => SWIFTTOKEN.AWAIT
        case "each" => SWIFTTOKEN.EACH
        case "protocol" => SWIFTTOKEN.PROTOCOL
        case "import" => SWIFTTOKEN.IMPORT
        case "in" => SWIFTTOKEN.IN
        case "is" => SWIFTTOKEN.IS
        case "super" => SWIFTTOKEN.SUPER
        case "try" => SWIFTTOKEN.TRY
        case "struct" => SWIFTTOKEN.STRUCT
        case "let" => SWIFTTOKEN.LET
        case "var" => SWIFTTOKEN.VAR
        case "func" => SWIFTTOKEN.FUNC
        case "lazy" => SWIFTTOKEN.LAZY
        case "repeat" => SWIFTTOKEN.REPEAT
        case "some" => SWIFTTOKEN.SOME
        case "any" => SWIFTTOKEN.ANY
        case "convenience" => SWIFTTOKEN.CONVENIENCE
        case "dynamic" => SWIFTTOKEN.DYNAMIC
        case "didSet" => SWIFTTOKEN.DIDSET
        case "final" => SWIFTTOKEN.FINAL
        case "get" => SWIFTTOKEN.GET
        case "set" => SWIFTTOKEN.SET
        case "infix" => SWIFTTOKEN.INFIX
        case "inout" => SWIFTTOKEN.INOUT
        case "mutating" => SWIFTTOKEN.MUTATING
        case "nonmutating" => SWIFTTOKEN.NONMUTATING
        case "optional" => SWIFTTOKEN.OPTIONAL
        case "override" => SWIFTTOKEN.OVERRIDE
        case "postfix" => SWIFTTOKEN.POSTFIX
        case "prefix" => SWIFTTOKEN.PREFIX
        case "required" => SWIFTTOKEN.REQUIRED
        case "unowned" | "unowned(safe)" | "unowned(unsafe)" => SWIFTTOKEN.UNOWNED
        case "weak" => SWIFTTOKEN.WEAK
        case "willSet" => SWIFTTOKEN.WILLSET
        case "class" => SWIFTTOKEN.CLASS
        case "extension" => SWIFTTOKEN.EXTENSION
        case "internal" => SWIFTTOKEN.INTERNAL
        case "operator" => SWIFTTOKEN.OPERATOR
        case "private" => SWIFTTOKEN.PRIVATE
        case "typealias" => SWIFTTOKEN.TYPEALIAS
        case "catch_keyword" => SWIFTTOKEN.CATCH
        case "deinit" => SWIFTTOKEN.DEINIT
        case "subscript" => SWIFTTOKEN.SUBSCRIPT
        case "public" => SWIFTTOKEN.PUBLIC
        case "static" => SWIFTTOKEN.STATIC
        case "yield" => SWIFTTOKEN.YIELD
        case "throw_keyword" => SWIFTTOKEN.THROW
        case "macro" => SWIFTTOKEN.MACRO
        case "indirect" => SWIFTTOKEN.INDIRECT
        case "throws" | "_throws_keyword" | "_rethrows_keyword" => SWIFTTOKEN.THROWS
        case "else" => SWIFTTOKEN.ELSE
        case "param" => SWIFTTOKEN.PARAM
        case "setparam" => SWIFTTOKEN.SETPARAM
        case "default_keyword" => SWIFTTOKEN.DEFAULT
        case "where_keyword" => SWIFTTOKEN.WHERE
        case "nonisolated" => SWIFTTOKEN.NONISOLATED
        case "fileprivate" => SWIFTTOKEN.FILEPRIVATE
        case "distributed" => SWIFTTOKEN.DISTRIBUTED
        case "borrowing" | "consuming" | "property" | "receiver" | "delegate" | "@escaping" | "@autoclosure" => SWIFTTOKEN.OWNERSHIP_PARAM
        case "precedencegroup" => SWIFTTOKEN.PRECEDENCEGROUP
        case "associatedtype" => SWIFTTOKEN.ASSOCIATEDTYPE

        case "open" => SWIFTTOKEN.OPEN
        case "true" => SWIFTTOKEN.TRUE
        case "false" => SWIFTTOKEN.FALSE
        case "nil" => SWIFTTOKEN.NIL
        case "==" => SWIFTTOKEN.EQEQ
        case "!=" => SWIFTTOKEN.NOTEQ
        case "||" => SWIFTTOKEN.OROR
        case "++" => SWIFTTOKEN.PLUSPLUS
        case "--" => SWIFTTOKEN.MINUSMINUS
        case "<" => SWIFTTOKEN.LT
        case "<<" => SWIFTTOKEN.LTLT
        case "<=" => SWIFTTOKEN.LTEQ
        case ">" => SWIFTTOKEN.GT
        case ">>" => SWIFTTOKEN.GTGT
        case ">=" => SWIFTTOKEN.GTEQ
        case "&" => SWIFTTOKEN.AND
        case "&&" => SWIFTTOKEN.ANDAND
        case "+=" => SWIFTTOKEN.PLUSEQ
        case "-=" => SWIFTTOKEN.MINUSEQ
        case "*=" => SWIFTTOKEN.MULTEQ
        case "/=" => SWIFTTOKEN.DIVEQ
        case "%=" => SWIFTTOKEN.MODEQ
        case "(" | "\\(" => SWIFTTOKEN.LPAREN
        case ")" => SWIFTTOKEN.RPAREN
        case "{" | "^{" => SWIFTTOKEN.LBRACE
        case "}" => SWIFTTOKEN.RBRACE
        case "[" => SWIFTTOKEN.LBRACK
        case "]" => SWIFTTOKEN.RBRACK
        case ";" => SWIFTTOKEN.SEMICOLON
        case "," => SWIFTTOKEN.COMMA
        case "." => SWIFTTOKEN.DOT
        case "=" => SWIFTTOKEN.EQ
        case "!" => SWIFTTOKEN.NOT
        case "~" => SWIFTTOKEN.TILDE
        case ":" => SWIFTTOKEN.COLON
        case "+" => SWIFTTOKEN.PLUS
        case "-" => SWIFTTOKEN.MINUS
        case "*" => SWIFTTOKEN.MULT
        case "/" => SWIFTTOKEN.DIV
        case "|" => SWIFTTOKEN.OR
        case "^" => SWIFTTOKEN.XOR
        case "%" => SWIFTTOKEN.MOD
        case "->" => SWIFTTOKEN.ARROW
        case "@" => SWIFTTOKEN.AT
        case "?" | "??" | "as?" | "as!" | "try?" | "try!" => SWIFTTOKEN.QUEST
        case "..." => SWIFTTOKEN.TRIDOT
        case "..<" => SWIFTTOKEN.DOTDOTLT
        case "custom_operator" => SWIFTTOKEN.NOTEQEQ
        case "===" => SWIFTTOKEN.EQEQEQ
        case "wildcard_pattern" => SWIFTTOKEN.WILDCARD
        case "bang" => SWIFTTOKEN.BANG

        case "type_identifier" => SWIFTTOKEN.TYPE_IDENTIFIER

        case "shebang_line" => SWIFTTOKEN.SHEBANG

        case "#selector" | "#file" | "#fileID" | "#filePath" | "#line" | "#column" | "#function" | "#dsohandle" | "#colorLiteral" | "#fileLiteral" | "#imageLiteral" | "#keyPath" | "#available" | "#unavailable" | "#externalMacro" => SWIFTTOKEN.PREPROCESSOR

        case "line_string_literal" | "\"" | "\"\"\"" | "raw_str_interpolation_start" | "raw_str_end_part" | "line_str_text" | "multi_line_str_text" | "raw_str_part" | "raw_str_continuing_indicator" => SWIFTTOKEN.DOUBLE_QUOTED_STRING
        case "rune_literal" => SWIFTTOKEN.SINGLE_QUOTED_STRING

        case "comment" | "multiline_comment" => SWIFTTOKEN.COMMENT
        case "init" => SWIFTTOKEN.FUNCTION

        case "identifier" | "raw_string_literal" | "field_identifier" | "getter:" | "setter:" | "package_identifier" | "label_name" | "simple_identifier" | "_modify" => SWIFTTOKEN.IDENTIFIER

        case "escape_sequence" | "\\" | "_escaped_identifier" => SWIFTTOKEN.WHITESPACE
        case _ => SWIFTTOKEN.BAD_CHARACTER
    }
    token
}
