/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket.lexer

public enum RACKETTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | OTHER_KEY
    | QUOTED_CHAR
    | KEYWORD
    | BOOLEAN
    | POUND_LANG

    // SYMBOL
    | SINGLEQUOTE
    | DOT
    | POUND
    | POUND_SEMICOLON
    | LBRACK
    | RBRACE
    | RPAREN
    | LBRACE
    | LPAREN
    | RBRACK
    | AT

    // Whitespace such as: \n \t
    | WHITESPACE

    // Quoted strings include double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    // Function and specific characters
    | METHOD
    | POUND_AND
    | SPECIFIC_CHAR

    // identifier
    | IDENTIFIER
    // | WHITESPACE
    | BAD_CHARACTER

}

public func printRacketTOKEN(racketToken: RACKETTOKEN) {
    match (racketToken) {
        case RACKETTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case RACKETTOKEN.OTHER_KEY => "OTHER_KEY"
        case RACKETTOKEN.KEYWORD => "KEYWORD"
        case RACKETTOKEN.BOOLEAN => "BOOLEAN"
        case RACKETTOKEN.POUND_LANG => "POUND_LANG"
        case RACKETTOKEN.METHOD => "METHOD"
        case RACKETTOKEN.POUND_AND => "POUND_AND"
        case RACKETTOKEN.SPECIFIC_CHAR => "SPECIFIC_CHAR"
        case RACKETTOKEN.SINGLEQUOTE => "SINGLEQUOTE"
        case RACKETTOKEN.DOT => "DOT"
        case RACKETTOKEN.POUND => "POUND"
        case RACKETTOKEN.POUND_SEMICOLON => "POUND_SEMICOLON"
        case RACKETTOKEN.LBRACK => "LBRACK"
        case RACKETTOKEN.RBRACE => "RBRACE"
        case RACKETTOKEN.RPAREN => "RPAREN"
        case RACKETTOKEN.LBRACE => "LBRACE"
        case RACKETTOKEN.LPAREN => "LPAREN"
        case RACKETTOKEN.RBRACK => "RBRACK"
        case RACKETTOKEN.AT => "AT"
        case RACKETTOKEN.WHITESPACE => "WHITESPACE"
        case RACKETTOKEN.QUOTED_CHAR => "QUOTED_CHAR"
        case RACKETTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case RACKETTOKEN.COMMENT => "COMMENT"
        case RACKETTOKEN.IDENTIFIER => "IDENTIFIER"
        case RACKETTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}