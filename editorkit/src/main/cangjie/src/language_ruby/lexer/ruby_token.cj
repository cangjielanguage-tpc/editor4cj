/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_ruby.lexer

public enum RUBYTOKEN {
    // NUMBER
    | NUMBER_LITERAL

    //TYPE
    | INSTANCE_VARIABLE
    | TYPE_IDENTIFIER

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

public func printRubyTOKEN(rubyToken: RUBYTOKEN) {
    match (rubyToken) {
        case RUBYTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case RUBYTOKEN.INSTANCE_VARIABLE => "INSTANCE_VARIABLE"
        case RUBYTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case RUBYTOKEN.LPAREN => "LPAREN"
        case RUBYTOKEN.RPAREN => "RPAREN"
        case RUBYTOKEN.LBRACE => "LBRACE"
        case RUBYTOKEN.RBRACE => "RBRACE"
        case RUBYTOKEN.LBRACK => "LBRACK"
        case RUBYTOKEN.RBRACK => "RBRACK"
        case RUBYTOKEN.PLUS => "PLUS"
        case RUBYTOKEN.MINUS => "MINUS"
        case RUBYTOKEN.MULT => "MULT"
        case RUBYTOKEN.POW => "POW"
        case RUBYTOKEN.DIV => "DIV"
        case RUBYTOKEN.MOD => "MOD"
        case RUBYTOKEN.LT => "LT"
        case RUBYTOKEN.GT => "GT"
        case RUBYTOKEN.EQ => "EQ"
        case RUBYTOKEN.LTLT => "LTLT"
        case RUBYTOKEN.GTGT => "GTGT"
        case RUBYTOKEN.XOR => "XOR"
        case RUBYTOKEN.TILDE => "TILDE"
        case RUBYTOKEN.OR => "OR"
        case RUBYTOKEN.AND => "AND"
        case RUBYTOKEN.LTEQ => "LTEQ"
        case RUBYTOKEN.GTEQ => "GTEQ"
        case RUBYTOKEN.EQEQ => "EQEQ"
        case RUBYTOKEN.NOTEQ => "NOTEQ"
        case RUBYTOKEN.LTGT => "LTGT"
        case RUBYTOKEN.COLON => "COLON"
        case RUBYTOKEN.RANGE => "RANGE"
        case RUBYTOKEN.BACKTICK => "BACKTICK"
        case RUBYTOKEN.PLUSEQ => "PLUSEQ"
        case RUBYTOKEN.MINUSEQ => "MINUSEQ"
        case RUBYTOKEN.MULTEQ => "MULTEQ"
        case RUBYTOKEN.DIVEQ => "DIVEQ"
        case RUBYTOKEN.MODEQ => "MODEQ"
        case RUBYTOKEN.ANDEQ => "ANDEQ"
        case RUBYTOKEN.OREQ => "OREQ"
        case RUBYTOKEN.XOREQ => "XOREQ"
        case RUBYTOKEN.GTGTEQ => "GTGTEQ"
        case RUBYTOKEN.LTLTEQ => "LTLTEQ"
        case RUBYTOKEN.POWEQ => "POWEQ"
        case RUBYTOKEN.ANDAND => "ANDAND"
        case RUBYTOKEN.OROR => "OROR"
        case RUBYTOKEN.NOT => "NOT"
        case RUBYTOKEN.ALIAS => "ALIAS"
        case RUBYTOKEN.SUPER => "SUPER"
        case RUBYTOKEN.SELF => "SELF"
        case RUBYTOKEN.UNDEF => "UNDEF"
        case RUBYTOKEN.CLASS => "CLASS"
        case RUBYTOKEN.DEF => "DEF"
        case RUBYTOKEN.END => "END"
        case RUBYTOKEN.MODULE => "MODULE"
        case RUBYTOKEN.AND_KEYWORD => "AND_KEYWORD"
        case RUBYTOKEN.BEGIN => "BEGIN"
        case RUBYTOKEN.BREAK => "BREAK"
        case RUBYTOKEN.DO => "DO"
        case RUBYTOKEN.ENSURE => "ENSURE"
        case RUBYTOKEN.FOR => "FOR"
        case RUBYTOKEN.IN => "IN"
        case RUBYTOKEN.NEXT => "NEXT"
        case RUBYTOKEN.NOT_KEYWORD => "NOT_KEYWORD"
        case RUBYTOKEN.OR_KEYWORD => "OR_KEYWORD"
        case RUBYTOKEN.REDO => "REDO"
        case RUBYTOKEN.RESCUE => "RESCUE"
        case RUBYTOKEN.RETRY => "RETRY"
        case RUBYTOKEN.YIELD => "YIELD"
        case RUBYTOKEN.UNLESS => "UNLESS"
        case RUBYTOKEN.WHILE => "WHILE"
        case RUBYTOKEN.IF => "IF"
        case RUBYTOKEN.CASE => "CASE"
        case RUBYTOKEN.WHEN => "WHEN"
        case RUBYTOKEN.THEN => "THEN"
        case RUBYTOKEN.ELSE => "ELSE"
        case RUBYTOKEN.ELSIF => "ELSIF"
        case RUBYTOKEN.UNTIL => "UNTIL"
        case RUBYTOKEN.RETURN => "RETURN"
        case RUBYTOKEN.CONSTANT => "CONSTANT"
        case RUBYTOKEN.BLOCK => "BLOCK"
        case RUBYTOKEN.METHOD => "METHOD"
        case RUBYTOKEN.TRUE => "TRUE"
        case RUBYTOKEN.FALSE => "FALSE"
        case RUBYTOKEN.NIL => "NIL"
        case RUBYTOKEN._ENCODING => "_ENCODING"
        case RUBYTOKEN._FILE => "_FILE"
        case RUBYTOKEN._LINE => "_LINE"
        case RUBYTOKEN.DEFINED => "DEFINED"
        case RUBYTOKEN.IDENTIFIER => "IDENTIFIER"
        case RUBYTOKEN.WHITESPACE => "WHITESPACE"
        case RUBYTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case RUBYTOKEN.SEMICOLON => "SEMICOLON"
        case RUBYTOKEN.COMMA => "COMMA"
        case RUBYTOKEN.DOT => "DOT"
        case RUBYTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case RUBYTOKEN.COMMENT => "COMMENT"
        case RUBYTOKEN.EOF => "EOF"
    }
}