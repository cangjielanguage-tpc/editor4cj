/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_go.lexer

public enum GOTOKEN {
    // Number literals
    | NUMBER_LITERAL

    // Keyword
    | BREAK
    | CASE
    | CHAN
    | CONST
    | CONTINUE
    | DEFAULT
    | DEFER
    | ELSE
    | FALLTHROUGH
    | FOR
    | FUNC
    | GO
    | GOTO
    | IF
    | IMPORT
    | INTERFACE
    | MAP
    | PACKAGE
    | RANGE
    | SELECT
    | STRUCT
    | SWITCH
    | TYPE
    | VAR
    | RETURN

    // Type
    | TYPE_IDENTIFIER

    | FIELD_IDENTIFIER

    | TRUE
    | FALSE
    | NIL

    // Symbol
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | TRIGRAPH
    | EQ
    | COLONEQ
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | TILDE
    | LT
    | ARROW
    | GT
    | GTGT
    | LTLT
    | EQEQ
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | MODEQ
    | ANDEQ
    | OREQ
    | XOREQ
    | GTEQ
    | LTEQ
    | NOTEQ
    | GTGTEQ
    | LTLTEQ
    | XOR
    | AND
    | ANDAND
    | ANDXOR
    | ANDXOREQ
    | ELLIPSIS
    | OR
    | OROR
    | QUEST
    | NOT
    | PLUSPLUS
    | MINUSMINUS
    | COLON
    | SEMICOLON
    | COMMA
    | DOT

    // Quoted strings
    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    // Comments
    | COMMENT

    | FUNCTION

    // Identifier
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
    | EOF
}

public func printGoTOKEN(goToken: GOTOKEN): String {
    match (goToken) {
        case GOTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case GOTOKEN.BREAK => "BREAK"
        case GOTOKEN.CASE => "CASE"
        case GOTOKEN.CHAN => "CHAN"
        case GOTOKEN.CONST => "CONST"
        case GOTOKEN.CONTINUE => "CONTINUE"
        case GOTOKEN.DEFAULT => "DEFAULT"
        case GOTOKEN.DEFER => "DEFER"
        case GOTOKEN.ELSE => "ELSE"
        case GOTOKEN.FALLTHROUGH => "FALLTHROUGH"
        case GOTOKEN.FOR => "FOR"
        case GOTOKEN.FUNC => "FUNC"
        case GOTOKEN.GO => "GO"
        case GOTOKEN.GOTO => "GOTO"
        case GOTOKEN.IF => "IF"
        case GOTOKEN.IMPORT => "IMPORT"
        case GOTOKEN.INTERFACE => "INTERFACE"
        case GOTOKEN.MAP => "MAP"
        case GOTOKEN.PACKAGE => "PACKAGE"
        case GOTOKEN.RANGE => "RANGE"
        case GOTOKEN.SELECT => "SELECT"
        case GOTOKEN.STRUCT => "STRUCT"
        case GOTOKEN.SWITCH => "SWITCH"
        case GOTOKEN.TYPE => "TYPE"
        case GOTOKEN.VAR => "VAR"
        case GOTOKEN.RETURN => "RETURN"
        case GOTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case GOTOKEN.FIELD_IDENTIFIER => "FIELD_IDENTIFIER"
        case GOTOKEN.TRUE => "TRUE"
        case GOTOKEN.FALSE => "FALSE"
        case GOTOKEN.NIL => "NIL"
        case GOTOKEN.LPAREN => "LPAREN"
        case GOTOKEN.RPAREN => "RPAREN"
        case GOTOKEN.LBRACE => "LBRACE"
        case GOTOKEN.RBRACE => "RBRACE"
        case GOTOKEN.LBRACK => "LBRACK"
        case GOTOKEN.RBRACK => "RBRACK"
        case GOTOKEN.TRIGRAPH => "TRIGRAPH"
        case GOTOKEN.EQ => "EQ"
        case GOTOKEN.COLONEQ => "COLONEQ"
        case GOTOKEN.PLUS => "PLUS"
        case GOTOKEN.MINUS => "MINUS"
        case GOTOKEN.MULT => "MULT"
        case GOTOKEN.DIV => "DIV"
        case GOTOKEN.MOD => "MOD"
        case GOTOKEN.TILDE => "TILDE"
        case GOTOKEN.LT => "LT"
        case GOTOKEN.ARROW => "ARROW"
        case GOTOKEN.GT => "GT"
        case GOTOKEN.GTGT => "GTGT"
        case GOTOKEN.LTLT => "LTLT"
        case GOTOKEN.EQEQ => "EQEQ"
        case GOTOKEN.PLUSEQ => "PLUSEQ"
        case GOTOKEN.MINUSEQ => "MINUSEQ"
        case GOTOKEN.MULTEQ => "MULTEQ"
        case GOTOKEN.DIVEQ => "DIVEQ"
        case GOTOKEN.MODEQ => "MODEQ"
        case GOTOKEN.ANDEQ => "ANDEQ"
        case GOTOKEN.OREQ => "OREQ"
        case GOTOKEN.XOREQ => "XOREQ"
        case GOTOKEN.GTEQ => "GTEQ"
        case GOTOKEN.LTEQ => "LTEQ"
        case GOTOKEN.NOTEQ => "NOTEQ"
        case GOTOKEN.GTGTEQ => "GTGTEQ"
        case GOTOKEN.LTLTEQ => "LTLTEQ"
        case GOTOKEN.XOR => "XOR"
        case GOTOKEN.AND => "AND"
        case GOTOKEN.ANDAND => "ANDAND"
        case GOTOKEN.ANDXOR => "ANDXOR"
        case GOTOKEN.ANDXOREQ => "ANDXOREQ"
        case GOTOKEN.ELLIPSIS => "ELLIPSIS"
        case GOTOKEN.OR => "OR"
        case GOTOKEN.OROR => "OROR"
        case GOTOKEN.QUEST => "QUEST"
        case GOTOKEN.NOT => "NOT"
        case GOTOKEN.PLUSPLUS => "PLUSPLUS"
        case GOTOKEN.MINUSMINUS => "MINUSMINUS"
        case GOTOKEN.COLON => "COLON"
        case GOTOKEN.SEMICOLON => "SEMICOLON"
        case GOTOKEN.COMMA => "COMMA"
        case GOTOKEN.DOT => "DOT"
        case GOTOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case GOTOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case GOTOKEN.COMMENT => "COMMENT"
        case GOTOKEN.FUNCTION => "FUNCTION"
        case GOTOKEN.IDENTIFIER => "IDENTIFIER"
        case GOTOKEN.WHITESPACE => "WHITESPACE"
        case GOTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case GOTOKEN.EOF => "EOF"
    }
}