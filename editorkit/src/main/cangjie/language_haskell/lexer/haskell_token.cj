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
    | OTHER_KEY

    | PRIMITIVE_TYPE
    | TYPE_IDENTIFIER

    | BOOL_LITERAL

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

public func printHaskellTOKEN(haskellToken: HASKELLTOKEN) {
    match (haskellToken) {
        case HASKELLTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case HASKELLTOKEN.CASE => "CASE"
        case HASKELLTOKEN.OF => "OF"
        case HASKELLTOKEN.DO => "DO"
        case HASKELLTOKEN.IF => "IF"
        case HASKELLTOKEN.ELSE => "ELSE"
        case HASKELLTOKEN.THEN => "THEN"
        case HASKELLTOKEN.MDO => "MDO"
        case HASKELLTOKEN.BY => "BY"
        case HASKELLTOKEN.OTHER_KEY => "OTHER_KEY"
        case HASKELLTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case HASKELLTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case HASKELLTOKEN.BOOL_LITERAL => "BOOL_LITERAL"
        case HASKELLTOKEN.QUANTIFIED_VARIABLES => "QUANTIFIED_VARIABLES"
        case HASKELLTOKEN.VARIABLE => "VARIABLE"
        case HASKELLTOKEN.FUNCTION => "FUNCTION"
        case HASKELLTOKEN.SPECIFIED_OPERATORS => "SPECIFIED_OPERATORS"
        case HASKELLTOKEN.SEMICOLON => "SEMICOLON"
        case HASKELLTOKEN.LBRACE => "LBRACE"
        case HASKELLTOKEN.RBRACE => "RBRACE"
        case HASKELLTOKEN.MULT => "MULT"
        case HASKELLTOKEN.DOT => "DOT"
        case HASKELLTOKEN.EQ => "EQ"
        case HASKELLTOKEN.OR => "OR"
        case HASKELLTOKEN.AT => "AT"
        case HASKELLTOKEN.NOT => "NOT"
        case HASKELLTOKEN.TILDA => "TILDA"
        case HASKELLTOKEN.MOD => "MOD"
        case HASKELLTOKEN.LPAREN => "LPAREN"
        case HASKELLTOKEN.RPAREN => "RPAREN"
        case HASKELLTOKEN.RBRACK => "RBRACK"
        case HASKELLTOKEN.COLON_COLON => "COLON_COLON"
        case HASKELLTOKEN.UNDERLINE => "UNDERLINE"
        case HASKELLTOKEN.DOT_DOT => "DOT_DOT"
        case HASKELLTOKEN.POUND => "POUND"
        case HASKELLTOKEN.ARROW => "ARROW"
        case HASKELLTOKEN.POUND_RPAREN => "POUND_RPAREN"
        case HASKELLTOKEN.ARROW_DOT => "ARROW_DOT"
        case HASKELLTOKEN.LT_MINUS => "LT_MINUS"
        case HASKELLTOKEN.LPAREN_POUND => "LPAREN_POUND"
        case HASKELLTOKEN.DOLLAR => "DOLLAR"
        case HASKELLTOKEN.DOLLAR_DOLLAR => "DOLLAR_DOLLAR"
        case HASKELLTOKEN.LBRACK => "LBRACK"
        case HASKELLTOKEN.OR_RBRACK => "OR_RBRACK"
        case HASKELLTOKEN.OROR => "OROR"
        case HASKELLTOKEN.OROR_RBRACK => "OROR_RBRACK"
        case HASKELLTOKEN.COMMA => "COMMA"
        case HASKELLTOKEN.OPERATOR => "OPERATOR"
        case HASKELLTOKEN.MINUSGT => "MINUSGT"
        case HASKELLTOKEN.SINGLEQUOTE => "SINGLEQUOTE"
        case HASKELLTOKEN.BACKTICK => "BACKTICK"
        case HASKELLTOKEN.SINGLE_SINGLE_QUOTE => "SINGLE_SINGLE_QUOTE"
        case HASKELLTOKEN.MINUS => "MINUS"
        case HASKELLTOKEN.BACKSLASH => "BACKSLASH"
        case HASKELLTOKEN.IMPORT_ID => "IMPORT_ID"
        case HASKELLTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case HASKELLTOKEN.COMMENT => "COMMENT"
        case HASKELLTOKEN.IDENTIFIER => "IDENTIFIER"
        // case HASKELLTOKEN.WHITESPACE => "WHITESPACE"
        case HASKELLTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}