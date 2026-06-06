/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_bash.lexer

public enum BASHTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | FOR
    | SELECT
    | IN
    | WHILE
    | UNTIL
    | DO
    | DONE
    | IF
    | THEN
    | FI
    | ELIF
    | ELSE
    | CASE
    | ESAC
    | FUNCTION
    | DECLARE
    | TYPESET
    | EXPORT
    | READONLY
    | LOCAL
    | UNSET
    | UNSETENV

    // SYMBOL
    | PLUS
    | MINUS
    | LTEQ
    | XOR
    | PLUSPLUS
    | LT
    | MULT
    | GTEQ
    | MOD
    | MINUSMINUS
    | GT
    | DIV
    | NOTEQ
    | QUEST
    | GTGT
    | NOT
    | AND
    | EQEQ
    | COLON
    | TILDA
    | OROR
    | ANDAND
    | GTGTGT
    | EQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | OREQ
    | ANDEQ
    | XOREQ
    | PLUSEQ
    | MODEQ
    | LTLTEQ
    | GTGTEQ
    | GTGTGTEQ
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | ARROW
    | AT

    // Comments include single-line comments and block comments.
    | COMMENT

    // method、commandname统一颜色
    | METHOD
    | COMMAND_NAME

    | TRUE
    | FALSE
    | NULL

    | QUANTIFIED_VARIABLES

    | QUOTED_STRING

    | SEMICOLON
    | COMMA
    | DOT
    | WHITESPACE
    | IDENTIFIER
    | BAD_CHARACTER

}