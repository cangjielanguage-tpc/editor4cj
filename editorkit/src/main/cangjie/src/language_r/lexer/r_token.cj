/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_r.lexer

public enum RTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | IF
    | ELSE
    | WHILE
    | REPEAT
    | BREAK
    | KEY_FUNCTION
    | RETURN
    | FOR
    | IN
    | NEXT

    | NULL
    | TRUE
    | FALSE

    | PRIMITIVE_TYPE

    | FUNCTION

    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | EQ
    | TILDA
    | NOT
    | PLUS
    | MINUS
    | ARROW
    | OR
    | AND
    | OROR
    | ANDAND
    | LT
    | LTEQ
    | GT
    | GTEQ
    | EQEQ
    | NOTEQ
    | MULT
    | DIV
    | MULT_MULT
    | XOR
    | COLON
    | DOLLAR
    | AT
    | COLON_COLON
    | LBRACK_LBRACK
    | RBRACK_RBRACK
    | BACKSLASH
    | LT_MINUS
    | LT_LT_MINUS
    | COLON_EQ
    | MINUS_GT_GT
    | OR_GT
    | COLON_COLON_COLON
    | COMMA

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printRTOKEN(rToken: RTOKEN) {
    match (rToken) {
        case RTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case RTOKEN.IF => "IF"
        case RTOKEN.ELSE => "ELSE"
        case RTOKEN.WHILE => "WHILE"
        case RTOKEN.REPEAT => "REPEAT"
        case RTOKEN.BREAK => "BREAK"
        case RTOKEN.KEY_FUNCTION => "KEY_FUNCTION"
        case RTOKEN.RETURN => "RETURN"
        case RTOKEN.FOR => "FOR"
        case RTOKEN.IN => "IN"
        case RTOKEN.NEXT => "NEXT"
        case RTOKEN.NULL => "NULL"
        case RTOKEN.TRUE => "TRUE"
        case RTOKEN.FALSE => "FALSE"
        case RTOKEN.FUNCTION => "FUNCTION"
        case RTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case RTOKEN.LPAREN => "LPAREN"
        case RTOKEN.RPAREN => "RPAREN"
        case RTOKEN.LBRACE => "LBRACE"
        case RTOKEN.RBRACE => "RBRACE"
        case RTOKEN.LBRACK => "LBRACK"
        case RTOKEN.RBRACK => "RBRACK"
        case RTOKEN.EQ => "EQ"
        case RTOKEN.TILDA => "TILDA"
        case RTOKEN.NOT => "NOT"
        case RTOKEN.PLUS => "PLUS"
        case RTOKEN.MINUS => "MINUS"
        case RTOKEN.ARROW => "ARROW"
        case RTOKEN.OR => "OR"
        case RTOKEN.AND => "AND"
        case RTOKEN.OROR => "OROR"
        case RTOKEN.ANDAND => "ANDAND"
        case RTOKEN.LT => "LT"
        case RTOKEN.LTEQ => "LTEQ"
        case RTOKEN.GT => "GT"
        case RTOKEN.GTEQ => "GTEQ"
        case RTOKEN.EQEQ => "EQEQ"
        case RTOKEN.NOTEQ => "NOTEQ"
        case RTOKEN.MULT => "MULT"
        case RTOKEN.DIV => "DIV"
        case RTOKEN.MULT_MULT => "MULT_MULT"
        case RTOKEN.XOR => "XOR"
        case RTOKEN.COLON => "COLON"
        case RTOKEN.DOLLAR => "DOLLAR"
        case RTOKEN.AT => "AT"
        case RTOKEN.COLON_COLON => "COLON_COLON"
        case RTOKEN.LBRACK_LBRACK => "LBRACK_LBRACK"
        case RTOKEN.RBRACK_RBRACK => "RBRACK_RBRACK"
        case RTOKEN.BACKSLASH => "BACKSLASH"
        case RTOKEN.LT_MINUS => "LT_MINUS"
        case RTOKEN.LT_LT_MINUS => "LT_LT_MINUS"
        case RTOKEN.COLON_EQ => "COLON_EQ"
        case RTOKEN.MINUS_GT_GT => "MINUS_GT_GT"
        case RTOKEN.OR_GT => "OR_GT"
        case RTOKEN.COLON_COLON_COLON => "COLON_COLON_COLON"
        case RTOKEN.COMMA => "COMMA" 
        case RTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case RTOKEN.COMMENT => "COMMENT"
        case RTOKEN.IDENTIFIER => "IDENTIFIER"
        case RTOKEN.WHITESPACE => "WHITESPACE"
        case RTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}