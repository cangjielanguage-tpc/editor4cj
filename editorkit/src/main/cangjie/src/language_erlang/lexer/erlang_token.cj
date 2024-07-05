/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_erlang.lexer

public enum ERLANGTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | CASE
    | IMPORT
    | BEGIN
    | EXPORT
    | RECORD
    | TRY
    | FUN
    | OF
    | AFTER
    | WHEN
    | CATCH
    | FILE
    | END
    | RECEIVE
    | IF
    | INCLUDE_LIB
    | OPTIONAL_CALLBACKS
    | BEHAVIOUR
    | IFNDEF
    | IFDEF
    | DEFINE
    | EXPORT_TYPE
    | ENDIF
    | COMPILE
    | DEPRECATED
    | ELIF
    | INCLUDE
    | FEATURE
    | TYPE
    | OTHER_KEY
    | ELSE
    | SPEC
    | MAYBE
    | MODULE
    | ARITY

    // TYPE
    | TYPE_IDENTIFIER

    // SYMBOL
    | DOT
    | MINUS
    | GTGT
    | EQ
    | ARROW
    | EQLT
    | COLON
    | EQEQ
    | SOR
    | GTEQ
    | GT
    | LT
    | EXCLAMATION
    | PLUS
    | DIVEQ
    | MULT
    | PLUSPLUS
    | LTLT
    | SDIV
    | POUND
    | COLONCOLON
    | MINUSMINUS
    | OROR
    | SARROW
    | NOT
    | AND
    | OR    
    | XOR
    | ANDALSO
    | ORELSE
    | BAND
    | BOR
    | BXOR
    | BNOT
    | BSL
    | BSR
    | DIV
    | REM
    | EQCOLONEQ
    | LTMINUS
    | LBRACK
    | DOTDOT
    | RBRACE
    | SEMICOLON
    | LTEQ
    | RPAREN
    | LBRACE
    | LPAREN
    | RBRACK
    | COLONEQ
    | EQDIVEQ
    | MINUSGT
    | COMMA
    | DOT_DOT_DOT
    | DEFAULT_VALUE
    | UNDERLINE
    | ATOM
    
    // Quoted strings include single-quoted strings
    | QUOTED_CHAR

    // Quoted strings include double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    // function
    | METHOD

    // identifier
    | IDENTIFIER
    // | WHITESPACE
    | BAD_CHARACTER

}

public func printErlangTOKEN(scalaToken: ERLANGTOKEN) {
    match (scalaToken) {
        case ERLANGTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case ERLANGTOKEN.NOT => "NOT"
        case ERLANGTOKEN.BXOR => "BXOR"
        case ERLANGTOKEN.BNOT => "BNOT"
        case ERLANGTOKEN.BAND => "BAND"
        case ERLANGTOKEN.CASE => "CASE"
        case ERLANGTOKEN.AND => "AND"
        case ERLANGTOKEN.IMPORT => "IMPORT"
        case ERLANGTOKEN.ORELSE => "ORELSE"
        case ERLANGTOKEN.BEGIN => "BEGIN"
        case ERLANGTOKEN.BOR => "BOR"
        case ERLANGTOKEN.BSR => "BSR"
        case ERLANGTOKEN.EXPORT => "EXPORT"
        case ERLANGTOKEN.OR => "OR"
        case ERLANGTOKEN.RECORD => "RECORD"
        case ERLANGTOKEN.TRY => "TRY"
        case ERLANGTOKEN.ANDALSO => "ANDALSO"
        case ERLANGTOKEN.FUN => "FUN"
        case ERLANGTOKEN.OF => "OF"
        case ERLANGTOKEN.AFTER => "AFTER"
        case ERLANGTOKEN.WHEN => "WHEN"
        case ERLANGTOKEN.CATCH => "CATCH"
        case ERLANGTOKEN.FILE => "FILE"
        case ERLANGTOKEN.XOR => "XOR"
        case ERLANGTOKEN.END => "END"
        case ERLANGTOKEN.RECEIVE => "RECEIVE"
        case ERLANGTOKEN.REM => "REM"
        case ERLANGTOKEN.IF => "IF"
        case ERLANGTOKEN.DIV => "DIV"
        case ERLANGTOKEN.BSL => "BSL"
        case ERLANGTOKEN.INCLUDE_LIB => "INCLUDE_LIB"
        case ERLANGTOKEN.OPTIONAL_CALLBACKS => "OPTIONAL_CALLBACKS"
        case ERLANGTOKEN.BEHAVIOUR => "BEHAVIOUR"
        case ERLANGTOKEN.IFNDEF => "IFNDEF"
        case ERLANGTOKEN.IFDEF => "IFDEF"
        case ERLANGTOKEN.DEFINE => "DEFINE"
        case ERLANGTOKEN.EXPORT_TYPE => "EXPORT_TYPE"
        case ERLANGTOKEN.ENDIF => "ENDIF"
        case ERLANGTOKEN.COMPILE => "COMPILE"
        case ERLANGTOKEN.DEPRECATED => "DEPRECATED"
        case ERLANGTOKEN.ELIF => "ELIF"
        case ERLANGTOKEN.INCLUDE => "INCLUDE"
        case ERLANGTOKEN.FEATURE => "FEATURE"
        case ERLANGTOKEN.TYPE => "TYPE"
        case ERLANGTOKEN.OTHER_KEY => "OTHER_KEY"
        case ERLANGTOKEN.ELSE => "ELSE"
        case ERLANGTOKEN.SPEC => "SPEC"
        case ERLANGTOKEN.MAYBE => "MAYBE"
        case ERLANGTOKEN.MODULE => "MODULE"
        case ERLANGTOKEN.ARITY => "ARITY"
        case ERLANGTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case ERLANGTOKEN.METHOD => "METHOD"
        case ERLANGTOKEN.DOT => "DOT"
        case ERLANGTOKEN.MINUS => "MINUS"
        case ERLANGTOKEN.GTGT => "GTGT"
        case ERLANGTOKEN.EQ => "EQ"
        case ERLANGTOKEN.ARROW => "ARROW"
        case ERLANGTOKEN.EQLT => "EQLT"
        case ERLANGTOKEN.COLON => "COLON"
        case ERLANGTOKEN.EQEQ => "EQEQ"
        case ERLANGTOKEN.SOR => "SOR"
        case ERLANGTOKEN.GTEQ => "GTEQ"
        case ERLANGTOKEN.GT => "GT"
        case ERLANGTOKEN.LT => "LT"
        case ERLANGTOKEN.EXCLAMATION => "EXCLAMATION"
        case ERLANGTOKEN.PLUS => "PLUS"
        case ERLANGTOKEN.DIVEQ => "DIVEQ"
        case ERLANGTOKEN.MULT => "MULT"
        case ERLANGTOKEN.PLUSPLUS => "PLUSPLUS"
        case ERLANGTOKEN.LTLT => "LTLT"
        case ERLANGTOKEN.SDIV => "SDIV"
        case ERLANGTOKEN.POUND => "POUND"
        case ERLANGTOKEN.COLONCOLON => "COLONCOLON"
        case ERLANGTOKEN.MINUSMINUS => "MINUSMINUS"
        case ERLANGTOKEN.OROR => "OROR"
        case ERLANGTOKEN.SARROW => "SARROW"
        case ERLANGTOKEN.EQCOLONEQ => "EQCOLONEQ"
        case ERLANGTOKEN.LTMINUS => "LTMINUS"
        case ERLANGTOKEN.LBRACK => "LBRACK"
        case ERLANGTOKEN.DOTDOT => "DOTDOT"
        case ERLANGTOKEN.RBRACE => "RBRACE"
        case ERLANGTOKEN.SEMICOLON => "SEMICOLON"
        case ERLANGTOKEN.LTEQ => "LTEQ"
        case ERLANGTOKEN.RPAREN => "RPAREN"
        case ERLANGTOKEN.LBRACE => "LBRACE"
        case ERLANGTOKEN.LPAREN => "LPAREN"
        case ERLANGTOKEN.RBRACK => "RBRACK"
        case ERLANGTOKEN.COLONEQ => "COLONEQ"
        case ERLANGTOKEN.EQDIVEQ => "EQDIVEQ"
        case ERLANGTOKEN.MINUSGT => "MINUSGT"
        case ERLANGTOKEN.COMMA => "COMMA"
        case ERLANGTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case ERLANGTOKEN.DEFAULT_VALUE => "DEFAULT_VALUE"
        case ERLANGTOKEN.UNDERLINE => "UNDERLINE"
        case ERLANGTOKEN.ATOM => "ATOM"
        case ERLANGTOKEN.QUOTED_CHAR => "QUOTED_CHAR"
        case ERLANGTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case ERLANGTOKEN.COMMENT => "COMMENT"
        case ERLANGTOKEN.IDENTIFIER => "IDENTIFIER"
        case ERLANGTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}