/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell.lexer

public enum HASKELLTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | CASE
    | OF
    | DO
    | IF
    | ELSE
    | THEN
    | MDO
    | BY

    | PRIMITIVE_TYPE

    // quantified_variables 
    | QUANTIFIED_VARIABLES

    // function and specified operators has same color
    | FUNCTION
    | SPECIFIED_OPERATORS

    | SEMICOLON
    | LBRACE
    | RBRACE
    | MULT
    | DOT
    | EQ
    | OR
    | AT
    | NOT
    | TILDA
    | MOD
    | LPAREN
    | RPAREN
    | RBRACK
    | COLON_COLON
    | UNDERLINE
    | DOT_DOT
    | POUND
    | ARROW
    | POUND_RPAREN
    | ARROW_DOT
    | LT_MINUS
    | LPAREN_POUND
    | DOLLAR
    | DOLLAR_DOLLAR
    | LBRACK
    | OR_RBRACK
    | OROR
    | OROR_RBRACK
    | COMMA
    | OPERATOR
    | MINUSGT
    | SINGLEQUOTE
    | BACKTICK
    | SINGLE_SINGLE_QUOTE
    | MINUS
    | BACKSLASH

    // import type
    | IMPORT_ID

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    // variable is simillar to identifier
    | IDENTIFIER
    | VARIABLE

    // | WHITESPACE
    | BAD_CHARACTER

}