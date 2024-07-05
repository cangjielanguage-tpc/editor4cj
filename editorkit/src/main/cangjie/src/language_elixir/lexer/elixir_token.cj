/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_elixir.lexer

public enum ELIXIRTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | WHEN
    | AFTER
    | CATCH
    | DO
    | ELSE
    | RESCUE
    | OTHER_KEY
    | END
    | KEY_NOT
    | KEY_OR
    | KEY_AND
    | IN
    | FN
    | QUOTE
    | NOT_IN

    | NULL
    | TRUE
    | FALSE

    // Type
    | ALIAS

    | SEMICOLON
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | LT
    | GT
    | OR
    | DIV
    | TILDA
    | LTLT
    | GTGT
    | MOD
    | AND
    | PLUS
    | MINUS
    | NOT
    | XOR
    | EQ
    | OROR
    | ANDAND
    | EQEQ
    | NOTEQ
    | LTEQ
    | GTEQ
    | PLUSPLUS
    | MINUSMINUS
    | MULT
    | DOT
    | COLON
    | DOT_DOT_DOT
    | DOT_DOT
    | TILDA_TILDA_TILDA
    | AT
    | LTMINUS
    | BACKSLASH_BACKSLASH
    | COLON_COLON
    | ARROW
    | OR_OR_OR
    | AND_AND_AND
    | EQTILDA
    | EQEQEQ
    | NOTEQEQ
    | ORGT
    | LTLTLT
    | GTGTGT
    | LTLT_TILDA
    | TILDA_GTGT
    | LT_TILDA
    | TILDA_GT
    | LT_TILDA_GT
    | LT_OR_GT
    | TRI_XOR
    | SLASH
    | PLUS_PLUS_PLUS
    | MINUS_MINUS_MINUS
    | LTGT
    | MULTMULT
    | EQGT
    | COMMA

    // attribute
    | ATOM
    | KEYWORD

    // language predefined name such as: __MODULE__
    | PREDEFINED

    // Module attributes 
    | ANNOTATION

    // Method
    | METHOD

    // Quoted strings include single-quoted strings
    | QUOTED_CHAR

    // Quoted strings include double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printElixirTOKEN(elixirToken: ELIXIRTOKEN) {
    match (elixirToken) {
        case ELIXIRTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case ELIXIRTOKEN.ALIAS => "ALIAS"
        case ELIXIRTOKEN.WHEN => "WHEN"
        case ELIXIRTOKEN.AFTER => "AFTER"
        case ELIXIRTOKEN.CATCH => "CATCH"
        case ELIXIRTOKEN.DO => "DO"
        case ELIXIRTOKEN.ELSE => "ELSE"
        case ELIXIRTOKEN.RESCUE => "RESCUE"
        case ELIXIRTOKEN.OTHER_KEY => "OTHER_KEY"
        case ELIXIRTOKEN.END => "END"
        case ELIXIRTOKEN.KEY_NOT => "KEY_NOT"
        case ELIXIRTOKEN.KEY_OR => "KEY_OR"
        case ELIXIRTOKEN.KEY_AND => "KEY_AND"
        case ELIXIRTOKEN.IN => "IN"
        case ELIXIRTOKEN.FN => "FN"
        case ELIXIRTOKEN.QUOTE => "QUOTE"
        case ELIXIRTOKEN.NOT_IN => "NOT_IN"
        case ELIXIRTOKEN.NULL => "NULL"
        case ELIXIRTOKEN.TRUE => "TRUE"
        case ELIXIRTOKEN.FALSE => "FALSE"
        case ELIXIRTOKEN.SEMICOLON => "SEMICOLON"
        case ELIXIRTOKEN.LPAREN => "LPAREN"
        case ELIXIRTOKEN.RPAREN => "RPAREN"
        case ELIXIRTOKEN.LBRACE => "LBRACE"
        case ELIXIRTOKEN.RBRACE => "RBRACE"
        case ELIXIRTOKEN.LBRACK => "LBRACK"
        case ELIXIRTOKEN.RBRACK => "RBRACK"
        case ELIXIRTOKEN.LT => "LT"
        case ELIXIRTOKEN.GT => "GT"
        case ELIXIRTOKEN.OR => "OR"
        case ELIXIRTOKEN.DIV => "DIV"
        case ELIXIRTOKEN.TILDA => "TILDA"
        case ELIXIRTOKEN.LTLT => "LTLT"
        case ELIXIRTOKEN.GTGT => "GTGT"
        case ELIXIRTOKEN.MOD => "MOD"
        case ELIXIRTOKEN.AND => "AND"
        case ELIXIRTOKEN.PLUS => "PLUS"
        case ELIXIRTOKEN.MINUS => "MINUS"
        case ELIXIRTOKEN.NOT => "NOT"
        case ELIXIRTOKEN.XOR => "XOR"
        case ELIXIRTOKEN.EQ => "EQ"
        case ELIXIRTOKEN.OROR => "OROR"
        case ELIXIRTOKEN.ANDAND => "ANDAND"
        case ELIXIRTOKEN.EQEQ => "EQEQ"
        case ELIXIRTOKEN.NOTEQ => "NOTEQ"
        case ELIXIRTOKEN.LTEQ => "LTEQ"
        case ELIXIRTOKEN.GTEQ => "GTEQ"
        case ELIXIRTOKEN.PLUSPLUS => "PLUSPLUS"
        case ELIXIRTOKEN.MINUSMINUS => "MINUSMINUS"
        case ELIXIRTOKEN.MULT => "MULT"
        case ELIXIRTOKEN.DOT => "DOT"
        case ELIXIRTOKEN.COLON => "COLON"
        case ELIXIRTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case ELIXIRTOKEN.DOT_DOT => "DOT_DOT"
        case ELIXIRTOKEN.TILDA_TILDA_TILDA => "TILDA_TILDA_TILDA"
        case ELIXIRTOKEN.AT => "AT"
        case ELIXIRTOKEN.LTMINUS => "LTMINUS"
        case ELIXIRTOKEN.BACKSLASH_BACKSLASH => "BACKSLASH_BACKSLASH"
        case ELIXIRTOKEN.COLON_COLON => "COLON_COLON"
        case ELIXIRTOKEN.ARROW => "ARROW"
        case ELIXIRTOKEN.OR_OR_OR => "OR_OR_OR"
        case ELIXIRTOKEN.AND_AND_AND => "AND_AND_AND"
        case ELIXIRTOKEN.EQTILDA => "EQTILDA"
        case ELIXIRTOKEN.EQEQEQ => "EQEQEQ"
        case ELIXIRTOKEN.NOTEQEQ => "NOTEQEQ"
        case ELIXIRTOKEN.ORGT => "ORGT"
        case ELIXIRTOKEN.LTLTLT => "LTLTLT"
        case ELIXIRTOKEN.GTGTGT => "GTGTGT"
        case ELIXIRTOKEN.LTLT_TILDA => "LTLT_TILDA"
        case ELIXIRTOKEN.TILDA_GTGT => "TILDA_GTGT"
        case ELIXIRTOKEN.LT_TILDA => "LT_TILDA"
        case ELIXIRTOKEN.TILDA_GT => "TILDA_GT"
        case ELIXIRTOKEN.LT_TILDA_GT => "LT_TILDA_GT"
        case ELIXIRTOKEN.LT_OR_GT => "LT_OR_GT"
        case ELIXIRTOKEN.TRI_XOR => "TRI_XOR"
        case ELIXIRTOKEN.SLASH => "SLASH"
        case ELIXIRTOKEN.PLUS_PLUS_PLUS => "PLUS_PLUS_PLUS"
        case ELIXIRTOKEN.MINUS_MINUS_MINUS => "MINUS_MINUS_MINUS"
        case ELIXIRTOKEN.LTGT => "LTGT"
        case ELIXIRTOKEN.MULTMULT => "MULTMULT"
        case ELIXIRTOKEN.EQGT => "EQGT"
        case ELIXIRTOKEN.COMMA => "COMMA"
        case ELIXIRTOKEN.ATOM => "ATOM"
        case ELIXIRTOKEN.KEYWORD => "KEYWORD"
        case ELIXIRTOKEN.PREDEFINED => "PREDEFINED"
        case ELIXIRTOKEN.ANNOTATION => "ANNOTATION"
        case ELIXIRTOKEN.METHOD => "METHOD"
        case ELIXIRTOKEN.QUOTED_CHAR => "QUOTED_CHAR"
        case ELIXIRTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case ELIXIRTOKEN.COMMENT => "COMMENT"
        case ELIXIRTOKEN.IDENTIFIER => "IDENTIFIER"
        case ELIXIRTOKEN.WHITESPACE => "WHITESPACE"
        case ELIXIRTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}