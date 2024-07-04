/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_c.lexer

public enum CTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | AUTO
    | BREAK
    | CASE
    | CONST
    | CONTINUE
    | DEFAULT
    | DO
    | ELSE
    | ENUM
    | EXTERN
    | FOR
    | GOTO
    | IF
    | REGISTER
    | SIZEOF
    | STATIC
    | STRUCT
    | SWITCH
    | TYPEDEF
    | UNION
    | VOLATILE
    | WHILE
    | RETURN
    | RESTRICT
    | ASM

    | NULL
    | TRUE
    | FALSE

    // bool char double float int size_t void ...
    | PRIMITIVE_TYPE
    // div_t ldiv_t wchar_t ...
    | TYPE_IDENTIFIER

    | LONG
    | SHORT
    | SIGNED
    | UNSIGNED
    | FUNCTION
    | TRIGRAPH

    | EQ
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | TILDA
    | LT
    | GT
    | LTLT
    | GTGT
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
    | OR
    | OROR
    | QUEST
    | COLON
    | COMMA
    | NOT
    | PLUSPLUS
    | MINUSMINUS
    | DOT
    | SEMICOLON
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | LBRACK_LBRACK
    | RBRACK_RBRACK

    // C language predefined name
    | __DATE__
    | __TIME__
    | __FILE__
    | __LINE__
    | __STDC__

    | PREPROCESSOR

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
    | EOF
    | NONE

}

public func printCTOKEN(cToken: CTOKEN) {
    match (cToken) {
        case CTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case CTOKEN.AUTO => "AUTO"
        case CTOKEN.BREAK => "BREAK"
        case CTOKEN.CASE => "CASE"
        case CTOKEN.CONST => "CONST"
        case CTOKEN.CONTINUE => "CONTINUE"
        case CTOKEN.DEFAULT => "DEFAULT"
        case CTOKEN.DO => "DO"
        case CTOKEN.ELSE => "ELSE"
        case CTOKEN.ENUM => "ENUM"
        case CTOKEN.EXTERN => "EXTERN"
        case CTOKEN.FOR => "FOR"
        case CTOKEN.GOTO => "GOTO"
        case CTOKEN.IF => "IF"
        case CTOKEN.REGISTER => "REGISTER"
        case CTOKEN.SIZEOF => "SIZEOF"
        case CTOKEN.STATIC => "STATIC"
        case CTOKEN.STRUCT => "STRUCT"
        case CTOKEN.SWITCH => "SWITCH"
        case CTOKEN.TYPEDEF => "TYPEDEF"
        case CTOKEN.UNION => "UNION"
        case CTOKEN.VOLATILE => "VOLATILE"
        case CTOKEN.WHILE => "WHILE"
        case CTOKEN.RETURN => "RETURN"
        case CTOKEN.RESTRICT => "RESTRICT"
        case CTOKEN.ASM => "ASM"
        case CTOKEN.NULL => "NULL"
        case CTOKEN.TRUE => "TRUE"
        case CTOKEN.FALSE => "FALSE"
        case CTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case CTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case CTOKEN.LONG => "LONG"
        case CTOKEN.SHORT => "SHORT"
        case CTOKEN.SIGNED => "SIGNED"
        case CTOKEN.UNSIGNED => "UNSIGNED"
        case CTOKEN.FUNCTION => "FUNCTION"
        case CTOKEN.TRIGRAPH => "TRIGRAPH"
        case CTOKEN.EQ => "EQ"
        case CTOKEN.PLUS => "PLUS"
        case CTOKEN.MINUS => "MINUS"
        case CTOKEN.MULT => "MULT"
        case CTOKEN.DIV => "DIV"
        case CTOKEN.MOD => "MOD"
        case CTOKEN.TILDA => "TILDA"
        case CTOKEN.LT => "LT"
        case CTOKEN.GT => "GT"
        case CTOKEN.LTLT => "LTLT"
        case CTOKEN.GTGT => "GTGT"
        case CTOKEN.EQEQ => "EQEQ"
        case CTOKEN.PLUSEQ => "PLUSEQ"
        case CTOKEN.MINUSEQ => "MINUSEQ"
        case CTOKEN.MULTEQ => "MULTEQ"
        case CTOKEN.DIVEQ => "DIVEQ"
        case CTOKEN.MODEQ => "MODEQ"
        case CTOKEN.ANDEQ => "ANDEQ"
        case CTOKEN.OREQ => "OREQ"
        case CTOKEN.XOREQ => "XOREQ"
        case CTOKEN.GTEQ => "GTEQ"
        case CTOKEN.LTEQ => "LTEQ"
        case CTOKEN.NOTEQ => "NOTEQ"
        case CTOKEN.GTGTEQ => "GTGTEQ"
        case CTOKEN.LTLTEQ => "LTLTEQ"
        case CTOKEN.XOR => "XOR"
        case CTOKEN.AND => "AND"
        case CTOKEN.ANDAND => "ANDAND"
        case CTOKEN.OR => "OR"
        case CTOKEN.OROR => "OROR"
        case CTOKEN.QUEST => "QUEST"
        case CTOKEN.COLON => "COLON"
        case CTOKEN.COMMA => "COMMA"
        case CTOKEN.NOT => "NOT"
        case CTOKEN.PLUSPLUS => "PLUSPLUS"
        case CTOKEN.MINUSMINUS => "MINUSMINUS"
        case CTOKEN.DOT => "DOT"
        case CTOKEN.SEMICOLON => "SEMICOLON"
        case CTOKEN.LPAREN => "LPAREN"
        case CTOKEN.RPAREN => "RPAREN"
        case CTOKEN.LBRACE => "LBRACE"
        case CTOKEN.RBRACE => "RBRACE"
        case CTOKEN.LBRACK => "LBRACK"
        case CTOKEN.RBRACK => "RBRACK"
        case CTOKEN.LBRACK_LBRACK => "LBRACK_LBRACK"
        case CTOKEN.RBRACK_RBRACK => "RBRACK_RBRACK"
        case CTOKEN.__DATE__ => "__DATE__"
        case CTOKEN.__TIME__ => "__TIME__"
        case CTOKEN.__FILE__ => "__FILE__"
        case CTOKEN.__LINE__ => "__LINE__"
        case CTOKEN.__STDC__ => "__STDC__"
        case CTOKEN.PREPROCESSOR => "PREPROCESSOR"
        case CTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case CTOKEN.COMMENT => "COMMENT"
        case CTOKEN.IDENTIFIER => "IDENTIFIER"
        case CTOKEN.WHITESPACE => "WHITESPACE"
        case CTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case CTOKEN.EOF => "EOF"
        case CTOKEN.NONE => "NONE"
    }
}