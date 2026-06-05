/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_perl.lexer

public enum PERLTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | IF
    | ELSIF
    | ELSE
    | UNLESS
    | WHILE
    | UNTIL
    | FOR
    | FOREACH
    | NEXT
    | LAST
    | REDO
    | PACKAGE
    | USE
    | REQUIRE
    | RETURN
    | GOTO
    | WHEN
    | REGEX_OPTION
    | KEYWORD
    | CONTINUE

    // such as: my is similar to int
    | PRIMITIVE_TYPE

    // such as: class name
    | TYPE_IDENTIFIER

    // quantified_variables 
    | QUANTIFIED_VARIABLES

    | TRUE
    | FALSE

    | FUNCTION

    | LPAREN
    | RPAREN
    | LTLT
    | DOT_DOT_DOT
    | ARROW
    | COLON
    | EQ
    | LBRACE
    | RBRACE
    | COLON_COLON
    | PLUSPLUS
    | MINUSMINUS
    | NOT
    | TILDA
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | DOT
    | GTGT
    | LT
    | GT
    | LTEQ
    | GTEQ
    | EQEQ
    | NOTEQ
    | THREE_WAY_COMPARE
    | AND
    | OR
    | XOR
    | ANDAND
    | OROR
    | PLUSEQ
    | MULTEQ
    | ANDEQ
    | LTLTEQ
    | MINUSEQ
    | DIVEQ
    | OREQ
    | GTGTEQ
    | MODEQ
    | XOREQ
    | LBRACK
    | RBRACK
    | AT
    | COMMA
    | MULT_MULT
    | EQ_TILDA
    | NOT_TILDA
    | SMULT
    | DOT_DOT
    | MULT_MULT_EQ
    | AND_DOT_EQ
    | AND_AND_EQ
    | OR_DOT_EQ
    | OR_OR_EQ
    | DOT_EQ
    | XOR_DOT_EQ
    | SLASH_SLASH_EQ
    | SMULTI_EQ
    | MINUS_GT_LBRACE
    | MINUS_GT_LBRACK
    | DOLLAR
    | POUND
    | SEMICOLON
    | SOPERATOR
    | FAT_COMMA
    | TILDA_TILDA
    | SLASH_SLASH
    | QUEST

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
}

public func printPerlTOKEN(perlToken: PERLTOKEN) {
    match (perlToken) {
        case PERLTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case PERLTOKEN.IF => "IF"
        case PERLTOKEN.ELSIF => "ELSIF"
        case PERLTOKEN.ELSE => "ELSE"
        case PERLTOKEN.UNLESS => "UNLESS"
        case PERLTOKEN.WHILE => "WHILE"
        case PERLTOKEN.UNTIL => "UNTIL"
        case PERLTOKEN.FOR => "FOR"
        case PERLTOKEN.FOREACH => "FOREACH"
        case PERLTOKEN.NEXT => "NEXT"
        case PERLTOKEN.LAST => "LAST"
        case PERLTOKEN.REDO => "REDO"
        case PERLTOKEN.PACKAGE => "PACKAGE"
        case PERLTOKEN.USE => "USE"
        case PERLTOKEN.REQUIRE => "REQUIRE"
        case PERLTOKEN.RETURN => "RETURN"
        case PERLTOKEN.GOTO => "GOTO"
        case PERLTOKEN.WHEN => "WHEN"
        case PERLTOKEN.REGEX_OPTION => "REGEX_OPTION"
        case PERLTOKEN.KEYWORD => "KEYWORD"
        case PERLTOKEN.CONTINUE => "CONTINUE"
        case PERLTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case PERLTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case PERLTOKEN.QUANTIFIED_VARIABLES => "QUANTIFIED_VARIABLES"
        case PERLTOKEN.TRUE => "TRUE"
        case PERLTOKEN.FALSE => "FALSE"
        case PERLTOKEN.FUNCTION => "FUNCTION"
        case PERLTOKEN.LPAREN => "LPAREN"
        case PERLTOKEN.RPAREN => "RPAREN"
        case PERLTOKEN.LTLT => "LTLT"
        case PERLTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case PERLTOKEN.ARROW => "ARROW"
        case PERLTOKEN.COLON => "COLON"
        case PERLTOKEN.EQ => "EQ"
        case PERLTOKEN.LBRACE => "LBRACE"
        case PERLTOKEN.RBRACE => "RBRACE"
        case PERLTOKEN.COLON_COLON => "COLON_COLON"
        case PERLTOKEN.PLUSPLUS => "PLUSPLUS"
        case PERLTOKEN.MINUSMINUS => "MINUSMINUS"
        case PERLTOKEN.NOT => "NOT"
        case PERLTOKEN.TILDA => "TILDA"
        case PERLTOKEN.PLUS => "PLUS"
        case PERLTOKEN.MINUS => "MINUS"
        case PERLTOKEN.MULT => "MULT"
        case PERLTOKEN.DIV => "DIV"
        case PERLTOKEN.MOD => "MOD"
        case PERLTOKEN.DOT => "DOT"
        case PERLTOKEN.GTGT => "GTGT"
        case PERLTOKEN.LT => "LT"
        case PERLTOKEN.GT => "GT"
        case PERLTOKEN.LTEQ => "LTEQ"
        case PERLTOKEN.GTEQ => "GTEQ"
        case PERLTOKEN.EQEQ => "EQEQ"
        case PERLTOKEN.NOTEQ => "NOTEQ"
        case PERLTOKEN.THREE_WAY_COMPARE => "THREE_WAY_COMPARE"
        case PERLTOKEN.AND => "AND"
        case PERLTOKEN.OR => "OR"
        case PERLTOKEN.XOR => "XOR"
        case PERLTOKEN.ANDAND => "ANDAND"
        case PERLTOKEN.OROR => "OROR"
        case PERLTOKEN.PLUSEQ => "PLUSEQ"
        case PERLTOKEN.MULTEQ => "MULTEQ"
        case PERLTOKEN.ANDEQ => "ANDEQ"
        case PERLTOKEN.LTLTEQ => "LTLTEQ"
        case PERLTOKEN.MINUSEQ => "MINUSEQ"
        case PERLTOKEN.DIVEQ => "DIVEQ"
        case PERLTOKEN.OREQ => "OREQ"
        case PERLTOKEN.GTGTEQ => "GTGTEQ"
        case PERLTOKEN.MODEQ => "MODEQ"
        case PERLTOKEN.XOREQ => "XOREQ"
        case PERLTOKEN.LBRACK => "LBRACK"
        case PERLTOKEN.RBRACK => "RBRACK"
        case PERLTOKEN.AT => "AT"
        case PERLTOKEN.COMMA => "COMMA"
        case PERLTOKEN.MULT_MULT => "MULT_MULT"
        case PERLTOKEN.EQ_TILDA => "EQ_TILDA"
        case PERLTOKEN.NOT_TILDA => "NOT_TILDA"
        case PERLTOKEN.SMULT => "SMULT"
        case PERLTOKEN.DOT_DOT => "DOT_DOT"
        case PERLTOKEN.MULT_MULT_EQ => "MULT_MULT_EQ"
        case PERLTOKEN.AND_DOT_EQ => "AND_DOT_EQ"
        case PERLTOKEN.AND_AND_EQ => "AND_AND_EQ"
        case PERLTOKEN.OR_DOT_EQ => "OR_DOT_EQ"
        case PERLTOKEN.OR_OR_EQ => "OR_OR_EQ"
        case PERLTOKEN.DOT_EQ => "DOT_EQ"
        case PERLTOKEN.XOR_DOT_EQ => "XOR_DOT_EQ"
        case PERLTOKEN.SLASH_SLASH_EQ => "SLASH_SLASH_EQ"
        case PERLTOKEN.SMULTI_EQ => "SMULTI_EQ"
        case PERLTOKEN.MINUS_GT_LBRACE => "MINUS_GT_LBRACE"
        case PERLTOKEN.MINUS_GT_LBRACK => "MINUS_GT_LBRACK"
        case PERLTOKEN.DOLLAR => "DOLLAR"
        case PERLTOKEN.POUND => "POUND"
        case PERLTOKEN.SEMICOLON => "SEMICOLON"
        case PERLTOKEN.SOPERATOR => "SOPERATOR"
        case PERLTOKEN.FAT_COMMA => "FAT_COMMA"
        case PERLTOKEN.TILDA_TILDA => "TILDA_TILDA"
        case PERLTOKEN.SLASH_SLASH => "SLASH_SLASH"
        case PERLTOKEN.QUEST => "QUEST"
        case PERLTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case PERLTOKEN.COMMENT => "COMMENT"
        case PERLTOKEN.IDENTIFIER => "IDENTIFIER"
        case PERLTOKEN.WHITESPACE => "WHITESPACE"
        case PERLTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}