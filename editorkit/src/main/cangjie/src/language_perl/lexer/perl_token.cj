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

    // such as: my is similar to int
    | PRIMITIVE_TYPE

    // such as: class name
    | TYPE_IDENTIFIER

    // quantified_variables 
    | QUANTIFIED_VARIABLES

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

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
}