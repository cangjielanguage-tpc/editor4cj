/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_rust.lexer

public enum RUSTTOKEN {
    | NUMBER_LITERAL

    | AS
    | BOX
    | BREAK
    | CONST
    | CONTINUE
    | CRATE
    | DYN
    | ELSE
    | ENUM
    | EXTERN
    | FN
    | FOR
    | IF
    | IMPL
    | IN
    | LET
    | LOOP
    | MACRO
    | MATCH
    | MOD
    | MOVE
    | MUT
    | PUB
    | REF
    | RETURN
    | CSELF
    | SELF
    | STATIC
    | STRUCT
    | SUPER
    | TRAIT
    | TYPE
    | UNSAFE
    | USE
    | WHERE
    | WHILE
    | YIELD
    | ASYNC
    | AWAIT
    | DEFAULT
    | UNION
    | TRY

    | PRIMITIVE_TYPE
    | TYPE_IDENTIFIER

    | TRUE
    | FALSE

    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | LPAREN
    | RPAREN
    | SEMICOLON
    | COMMA
    | DOT
    | ANDAND
    | OROR
    | LTLT
    | GTGT
    | LTLTEQ
    | GTGTEQ
    | GTEQ
    | LTEQ
    | DOUBLE_COLON
    | COLON
    | DOTDOT
    | DOTDOTDOT
    | DOTDOTEQ
    | EQ
    | EXCLEQ
    | EQEQ
    | EXCL
    | PLUSEQ
    | PLUS
    | MINUSEQ
    | MINUS
    | SHA
    | OREQ
    | ANDEQ
    | AND
    | OR
    | LT
    | XOREQ
    | XOR
    | MULEQ
    | MUL
    | DIVEQ
    | DIV
    | REMEQ
    | REM
    | GT
    | ARROW
    | FAT_ARROW
    | QUEST
    | TILDE
    | AT
    | DOLLAR
    | SINGLE_QUOTED
    | UNDERLINE

    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    | LINE_COMMENT
    | BLOCK_COMMENT

    | SHEBANG

    | FUNCTION

    | IDENTIFIER
    | FIELD_IDENTIFIER

    | WHITESPACE

    | BAD_CHARACTER

}

public func printRustTOKEN(rustToken: RUSTTOKEN): String {
    match (rustToken) {
        case RUSTTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case RUSTTOKEN.AS => "AS"
        case RUSTTOKEN.BOX => "BOX"
        case RUSTTOKEN.BREAK => "BREAK"
        case RUSTTOKEN.CONST => "CONST"
        case RUSTTOKEN.CONTINUE => "CONTINUE"
        case RUSTTOKEN.CRATE => "CRATE"
        case RUSTTOKEN.DYN => "DYN"
        case RUSTTOKEN.ELSE => "ELSE"
        case RUSTTOKEN.ENUM => "ENUM"
        case RUSTTOKEN.EXTERN => "EXTERN"
        case RUSTTOKEN.FN => "FN"
        case RUSTTOKEN.FOR => "FOR"
        case RUSTTOKEN.IF => "IF"
        case RUSTTOKEN.IMPL => "IMPL"
        case RUSTTOKEN.IN => "IN"
        case RUSTTOKEN.LET => "LET"
        case RUSTTOKEN.LOOP => "LOOP"
        case RUSTTOKEN.MACRO => "MACRO"
        case RUSTTOKEN.MATCH => "MATCH"
        case RUSTTOKEN.MOD => "MOD"
        case RUSTTOKEN.MOVE => "MOVE"
        case RUSTTOKEN.MUT => "MUT"
        case RUSTTOKEN.PUB => "PUB"
        case RUSTTOKEN.REF => "REF"
        case RUSTTOKEN.RETURN => "RETURN"
        case RUSTTOKEN.CSELF => "CSELF"
        case RUSTTOKEN.SELF => "SELF"
        case RUSTTOKEN.STATIC => "STATIC"
        case RUSTTOKEN.STRUCT => "STRUCT"
        case RUSTTOKEN.SUPER => "SUPER"
        case RUSTTOKEN.TRAIT => "TRAIT"
        case RUSTTOKEN.TYPE => "TYPE"
        case RUSTTOKEN.UNSAFE => "UNSAFE"
        case RUSTTOKEN.USE => "USE"
        case RUSTTOKEN.WHERE => "WHERE"
        case RUSTTOKEN.WHILE => "WHILE"
        case RUSTTOKEN.YIELD => "YIELD"
        case RUSTTOKEN.ASYNC => "ASYNC"
        case RUSTTOKEN.AWAIT => "AWAIT"
        case RUSTTOKEN.DEFAULT => "DEFAULT"
        case RUSTTOKEN.UNION => "UNION"
        case RUSTTOKEN.TRY => "TRY"
        case RUSTTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case RUSTTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case RUSTTOKEN.TRUE => "TRUE"
        case RUSTTOKEN.FALSE => "FALSE"
        case RUSTTOKEN.LBRACE => "LBRACE"
        case RUSTTOKEN.RBRACE => "RBRACE"
        case RUSTTOKEN.LBRACK => "LBRACK"
        case RUSTTOKEN.RBRACK => "RBRACK"
        case RUSTTOKEN.LPAREN => "LPAREN"
        case RUSTTOKEN.RPAREN => "RPAREN"
        case RUSTTOKEN.SEMICOLON => "SEMICOLON"
        case RUSTTOKEN.COMMA => "COMMA"
        case RUSTTOKEN.DOT => "DOT"
        case RUSTTOKEN.ANDAND => "ANDAND"
        case RUSTTOKEN.OROR => "OROR"
        case RUSTTOKEN.LTLT => "LTLT"
        case RUSTTOKEN.GTGT => "GTGT"
        case RUSTTOKEN.LTLTEQ => "LTLTEQ"
        case RUSTTOKEN.GTGTEQ => "GTGTEQ"
        case RUSTTOKEN.GTEQ => "GTEQ"
        case RUSTTOKEN.LTEQ => "LTEQ"
        case RUSTTOKEN.DOUBLE_COLON => "DOUBLE_COLON"
        case RUSTTOKEN.COLON => "COLON"
        case RUSTTOKEN.DOTDOT => "DOTDOT"
        case RUSTTOKEN.DOTDOTDOT => "DOTDOTDOT"
        case RUSTTOKEN.DOTDOTEQ => "DOTDOTEQ"
        case RUSTTOKEN.EQ => "EQ"
        case RUSTTOKEN.EXCLEQ => "EXCLEQ"
        case RUSTTOKEN.EQEQ => "EQEQ"
        case RUSTTOKEN.EXCL => "EXCL"
        case RUSTTOKEN.PLUSEQ => "PLUSEQ"
        case RUSTTOKEN.PLUS => "PLUS"
        case RUSTTOKEN.MINUSEQ => "MINUSEQ"
        case RUSTTOKEN.MINUS => "MINUS"
        case RUSTTOKEN.SHA => "SHA"
        case RUSTTOKEN.OREQ => "OREQ"
        case RUSTTOKEN.ANDEQ => "ANDEQ"
        case RUSTTOKEN.AND => "AND"
        case RUSTTOKEN.OR => "OR"
        case RUSTTOKEN.LT => "LT"
        case RUSTTOKEN.XOREQ => "XOREQ"
        case RUSTTOKEN.XOR => "XOR"
        case RUSTTOKEN.MULEQ => "MULEQ"
        case RUSTTOKEN.MUL => "MUL"
        case RUSTTOKEN.DIVEQ => "DIVEQ"
        case RUSTTOKEN.DIV => "DIV"
        case RUSTTOKEN.REMEQ => "REMEQ"
        case RUSTTOKEN.REM => "REM"
        case RUSTTOKEN.GT => "GT"
        case RUSTTOKEN.ARROW => "ARROW"
        case RUSTTOKEN.FAT_ARROW => "FAT_ARROW"
        case RUSTTOKEN.QUEST => "QUEST"
        case RUSTTOKEN.TILDE => "TILDE"
        case RUSTTOKEN.AT => "AT"
        case RUSTTOKEN.DOLLAR => "DOLLAR"
        case RUSTTOKEN.SINGLE_QUOTED => "SINGLE_QUOTED"
        case RUSTTOKEN.UNDERLINE => "UNDERLINE"
        case RUSTTOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case RUSTTOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case RUSTTOKEN.LINE_COMMENT => "LINE_COMMENT"
        case RUSTTOKEN.BLOCK_COMMENT => "BLOCK_COMMENT"
        case RUSTTOKEN.SHEBANG => "SHEBANG"
        case RUSTTOKEN.FUNCTION => "FUNCTION"
        case RUSTTOKEN.IDENTIFIER => "IDENTIFIER"
        case RUSTTOKEN.FIELD_IDENTIFIER => "FIELD_IDENTIFIER"
        case RUSTTOKEN.WHITESPACE => "WHITESPACE"
        case RUSTTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}