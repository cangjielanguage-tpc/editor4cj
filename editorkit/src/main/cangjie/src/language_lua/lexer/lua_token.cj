/*
 * Copyright (c) Huawei Technologies Co. Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_lua.lexer

public enum LUATOKEN {
    | NUMBER

    | BREAK
    | DO
    | ELSE
    | ELSEIF
    | END
    | FOR
    | FUNCTION
    | GOTO
    | IF
    | IN
    | LOCAL
    | NIL
    | REPEAT
    | RETURN
    | THEN
    | UNTIL
    | WHILE
    | AND
    | OR
    | NOT
    | METHOD

    | TRUE
    | FALSE

    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK

    | LT
    | GT
    | LTEQ
    | GTEQ
    | EQEQ
    | TILDEEQ
    | CONCAT
    | EQ
    | NOT_OPERATOR
    | TILDE
    | COLON
    | PLUS
    | MINUS
    | MULT
    | DIV
    | OR_OPERATOR
    | XOR
    | MOD
    | QUEST
    | QUOTED

    | QUOTED_STRING

    | COMMENT

    | SEMICOLON
    | COMMA
    | DOT
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

    | EOF
}