/*
 * Copyright (c) Huawei Technologies Co. Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_ruby.lexer

public enum RUBYTOKEN {
    // NUMBER
    | NUMBER_LITERAL

    //TYPE
    | INSTANCE_VARIABLE

    // operator
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE

    | LBRACK
    | RBRACK
    | PLUS
    | MINUS
    | MULT
    | POW
    | DIV
    | MOD
    | LT
    | GT
    | EQ
    | LTLT
    | GTGT
    | XOR
    | TILDE
    | OR
    | AND
    | LTEQ
    | GTEQ
    | EQEQ
    | NOTEQ
    | LTGT
    | COLON
    | RANGE
    | BACKTICK
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | MODEQ
    | ANDEQ
    | OREQ
    | XOREQ
    | GTGTEQ
    | LTLTEQ
    | POWEQ
    | ANDAND
    | OROR
    | NOT

    // keyword
    | ALIAS
    | SUPER
    | SELF
    | UNDEF
    | CLASS
    | DEF
    | END
    | MODULE
    | AND_KEYWORD
    | BEGIN
    | BREAK
    | DO
    | ENSURE
    | FOR
    | IN
    | NEXT
    | NOT_KEYWORD
    | OR_KEYWORD
    | REDO
    | RESCUE
    | RETRY
    | YIELD
    | UNLESS
    | WHILE
    | IF
    | CASE
    | WHEN
    | THEN
    | ELSE
    | ELSIF
    | UNTIL
    | RETURN
    | CONSTANT
    | BLOCK

    // method
    | METHOD

    // lang const
    | TRUE
    | FALSE
    | NIL

    // PREPROCESSOR
    | _ENCODING
    | _FILE
    | _LINE
    | DEFINED

    // continue
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
    | SEMICOLON
    | COMMA
    | DOT

    //STRING
    | QUOTED_STRING

    //COMMENT
    | COMMENT

    // break
    | EOF
}