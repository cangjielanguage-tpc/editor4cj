/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_swift.lexer

public enum SWIFTTOKEN {
    // Number literals
    | NUMBER_LITERAL

    // Keyword
    | AS
    | BREAK
    | CONTINUE
    | DO
    | ENUM
    | FOR
    | IF
    | IMPORT
    | SWITCH
    | FALLTHROUGH
    | CASE
    | GUARD
    | SELF
    | ACTOR
    | ASYNC
    | AWAIT
    | EACH
    | PROTOCOL
    | IN
    | IS
    | RETURN
    | SUPER
    | TRY
    | STRUCT
    | WHILE
    | FUNC
    | LAZY
    | REPEAT
    | SOME
    | ANY
    | CONVENIENCE
    | DYNAMIC
    | DIDSET
    | FINAL
    | GET
    | SET
    | INFIX
    | INOUT
    | MUTATING
    | NONMUTATING
    | OPTIONAL
    | OVERRIDE
    | POSTFIX
    | PREFIX
    | REQUIRED
    | WEAK
    | UNOWNED
    | WILLSET
    | CLASS
    | EXTENSION
    | INTERNAL
    | OPERATOR
    | PRIVATE
    | TYPEALIAS
    | CATCH
    | DEINIT
    | SUBSCRIPT
    | PUBLIC
    | STATIC
    | YIELD
    | THROW
    | MACRO
    | INDIRECT
    | THROWS
    | ELSE
    | PARAM
    | SETPARAM
    | DEFAULT
    | WHERE
    | NONISOLATED
    | FILEPRIVATE
    | DISTRIBUTED
    | OWNERSHIP_PARAM
    | PRECEDENCEGROUP
    | ASSOCIATEDTYPE
    | OPEN

    | TRUE
    | FALSE
    | NIL

    // Type
    | LET
    | VAR
    | EXTERNAL_TYPE
    | TYPE_IDENTIFIER

    // Symbol
    | EQEQ
    | NOTEQ
    | OROR
    | PLUSPLUS
    | MINUSMINUS
    | LT
    | LTLT
    | LTEQ
    | GT
    | GTGT
    | GTEQ
    | AND
    | ANDAND
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | MODEQ
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | EQ
    | NOT
    | TILDE
    | QUEST
    | TRIDOT
    | DOTDOTLT
    | NOTEQEQ
    | EQEQEQ
    | WILDCARD
    | BANG
    | COLON
    | PLUS
    | MINUS
    | MULT
    | DIV
    | OR
    | XOR
    | MOD
    | ARROW
    | AT

    // DEFAULT
    | SEMICOLON
    | COMMA
    | DOT



    // such as: #if
    | PREPROCESSOR

    // Quoted strings
    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    | FUNCTION

    // Comments
    | COMMENT
    // Comments    such as: #!/usr/bin/swift
    | SHEBANG

    // Identifier
    | IDENTIFIER
    | WHITESPACE
    // Bad character
    | BAD_CHARACTER
}

public func printSwiftTOKEN(swiftToken: SWIFTTOKEN): String {
    match (swiftToken) {
        case SWIFTTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case SWIFTTOKEN.AS => "AS"
        case SWIFTTOKEN.BREAK => "BREAK"
        case SWIFTTOKEN.CONTINUE => "CONTINUE"
        case SWIFTTOKEN.DO => "DO"
        case SWIFTTOKEN.ENUM => "ENUM"
        case SWIFTTOKEN.FOR => "FOR"
        case SWIFTTOKEN.IF => "IF"
        case SWIFTTOKEN.IMPORT => "IMPORT"
        case SWIFTTOKEN.SWITCH => "SWITCH"
        case SWIFTTOKEN.FALLTHROUGH => "FALLTHROUGH"
        case SWIFTTOKEN.CASE => "CASE"
        case SWIFTTOKEN.GUARD => "GUARD"
        case SWIFTTOKEN.SELF => "SELF"
        case SWIFTTOKEN.ACTOR => "ACTOR"
        case SWIFTTOKEN.ASYNC => "ASYNC"
        case SWIFTTOKEN.AWAIT => "AWAIT"
        case SWIFTTOKEN.EACH => "EACH"
        case SWIFTTOKEN.PROTOCOL => "PROTOCOL"
        case SWIFTTOKEN.IN => "IN"
        case SWIFTTOKEN.IS => "IS"
        case SWIFTTOKEN.RETURN => "RETURN"
        case SWIFTTOKEN.SUPER => "SUPER"
        case SWIFTTOKEN.TRY => "TRY"
        case SWIFTTOKEN.STRUCT => "STRUCT"
        case SWIFTTOKEN.WHILE => "WHILE"
        case SWIFTTOKEN.LET => "LET"
        case SWIFTTOKEN.VAR => "VAR"
        case SWIFTTOKEN.EXTERNAL_TYPE => "EXTERNAL_TYPE"
        case SWIFTTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case SWIFTTOKEN.FUNC => "FUNC"
        case SWIFTTOKEN.LAZY => "LAZY"
        case SWIFTTOKEN.REPEAT => "REPEAT"
        case SWIFTTOKEN.SOME => "SOME"
        case SWIFTTOKEN.ANY => "ANY"
        case SWIFTTOKEN.CONVENIENCE => "CONVENIENCE"
        case SWIFTTOKEN.DYNAMIC => "DYNAMIC"
        case SWIFTTOKEN.DIDSET => "DIDSET"
        case SWIFTTOKEN.FINAL => "FINAL"
        case SWIFTTOKEN.GET => "GET"
        case SWIFTTOKEN.SET => "SET"
        case SWIFTTOKEN.INFIX => "INFIX"
        case SWIFTTOKEN.INOUT => "INOUT"
        case SWIFTTOKEN.MUTATING => "MUTATING"
        case SWIFTTOKEN.NONMUTATING => "NONMUTATING"
        case SWIFTTOKEN.OPTIONAL => "OPTIONAL"
        case SWIFTTOKEN.OVERRIDE => "OVERRIDE"
        case SWIFTTOKEN.POSTFIX => "POSTFIX"
        case SWIFTTOKEN.PREFIX => "PREFIX"
        case SWIFTTOKEN.REQUIRED => "REQUIRED"
        case SWIFTTOKEN.WEAK => "WEAK"
        case SWIFTTOKEN.UNOWNED => "UNOWNED"
        case SWIFTTOKEN.WILLSET => "WILLSET"
        case SWIFTTOKEN.CLASS => "CLASS"
        case SWIFTTOKEN.EXTENSION => "EXTENSION"
        case SWIFTTOKEN.INTERNAL => "INTERNAL"
        case SWIFTTOKEN.OPERATOR => "OPERATOR"
        case SWIFTTOKEN.PRIVATE => "PRIVATE"
        case SWIFTTOKEN.TYPEALIAS => "TYPEALIAS"
        case SWIFTTOKEN.CATCH => "CATCH"
        case SWIFTTOKEN.DEINIT => "DEINIT"
        case SWIFTTOKEN.SUBSCRIPT => "SUBSCRIPT"
        case SWIFTTOKEN.PUBLIC => "PUBLIC"
        case SWIFTTOKEN.STATIC => "STATIC"
        case SWIFTTOKEN.YIELD => "YIELD"
        case SWIFTTOKEN.THROW => "THROW"
        case SWIFTTOKEN.MACRO => "MACRO"
        case SWIFTTOKEN.INDIRECT => "INDIRECT"
        case SWIFTTOKEN.THROWS => "THROWS"
        case SWIFTTOKEN.ELSE => "ELSE"
        case SWIFTTOKEN.PARAM => "PARAM"
        case SWIFTTOKEN.SETPARAM => "SETPARAM"
        case SWIFTTOKEN.DEFAULT => "DEFAULT"
        case SWIFTTOKEN.WHERE => "WHERE"
        case SWIFTTOKEN.NONISOLATED => "NONISOLATED"
        case SWIFTTOKEN.FILEPRIVATE => "FILEPRIVATE"
        case SWIFTTOKEN.DISTRIBUTED => "DISTRIBUTED"
        case SWIFTTOKEN.OWNERSHIP_PARAM => "OWNERSHIP_PARAM"
        case SWIFTTOKEN.PRECEDENCEGROUP => "PRECEDENCEGROUP"
        case SWIFTTOKEN.ASSOCIATEDTYPE => "ASSOCIATEDTYPE"
        case SWIFTTOKEN.OPEN => "OPEN"
        case SWIFTTOKEN.TRUE => "TRUE"
        case SWIFTTOKEN.FALSE => "FALSE"
        case SWIFTTOKEN.NIL => "NIL"
        case SWIFTTOKEN.EQEQ => "EQEQ"
        case SWIFTTOKEN.NOTEQ => "NOTEQ"
        case SWIFTTOKEN.OROR => "OROR"
        case SWIFTTOKEN.PLUSPLUS => "PLUSPLUS"
        case SWIFTTOKEN.MINUSMINUS => "MINUSMINUS"
        case SWIFTTOKEN.LT => "LT"
        case SWIFTTOKEN.LTLT => "LTLT"
        case SWIFTTOKEN.LTEQ => "LTEQ"
        case SWIFTTOKEN.GT => "GT"
        case SWIFTTOKEN.GTGT => "GTGT"
        case SWIFTTOKEN.GTEQ => "GTEQ"
        case SWIFTTOKEN.AND => "AND"
        case SWIFTTOKEN.ANDAND => "ANDAND"
        case SWIFTTOKEN.PLUSEQ => "PLUSEQ"
        case SWIFTTOKEN.MINUSEQ => "MINUSEQ"
        case SWIFTTOKEN.MULTEQ => "MULTEQ"
        case SWIFTTOKEN.DIVEQ => "DIVEQ"
        case SWIFTTOKEN.MODEQ => "MODEQ"
        case SWIFTTOKEN.LPAREN => "LPAREN"
        case SWIFTTOKEN.RPAREN => "RPAREN"
        case SWIFTTOKEN.LBRACE => "LBRACE"
        case SWIFTTOKEN.RBRACE => "RBRACE"
        case SWIFTTOKEN.LBRACK => "LBRACK"
        case SWIFTTOKEN.RBRACK => "RBRACK"
        case SWIFTTOKEN.SEMICOLON => "SEMICOLON"
        case SWIFTTOKEN.COMMA => "COMMA"
        case SWIFTTOKEN.DOT => "DOT"
        case SWIFTTOKEN.EQ => "EQ"
        case SWIFTTOKEN.NOT => "NOT"
        case SWIFTTOKEN.TILDE => "TILDE"
        case SWIFTTOKEN.QUEST => "QUEST"
        case SWIFTTOKEN.TRIDOT => "TRIDOT"
        case SWIFTTOKEN.DOTDOTLT => "DOTDOTLT"
        case SWIFTTOKEN.NOTEQEQ => "NOTEQEQ"
        case SWIFTTOKEN.EQEQEQ => "EQEQEQ"
        case SWIFTTOKEN.WILDCARD => "WILDCARD"
        case SWIFTTOKEN.BANG => "BANG"
        case SWIFTTOKEN.SHEBANG => "SHEBANG"
        case SWIFTTOKEN.PREPROCESSOR => "PREPROCESSOR"
        case SWIFTTOKEN.COLON => "COLON"
        case SWIFTTOKEN.PLUS => "PLUS"
        case SWIFTTOKEN.MINUS => "MINUS"
        case SWIFTTOKEN.MULT => "MULT"
        case SWIFTTOKEN.DIV => "DIV"
        case SWIFTTOKEN.OR => "OR"
        case SWIFTTOKEN.XOR => "XOR"
        case SWIFTTOKEN.MOD => "MOD"
        case SWIFTTOKEN.ARROW => "ARROW"
        case SWIFTTOKEN.AT => "AT"
        case SWIFTTOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case SWIFTTOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case SWIFTTOKEN.FUNCTION => "FUNCTION "
        case SWIFTTOKEN.COMMENT => "COMMENT"
        case SWIFTTOKEN.IDENTIFIER => "IDENTIFIER"
        case SWIFTTOKEN.WHITESPACE => "WHITESPACE"
        case SWIFTTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}