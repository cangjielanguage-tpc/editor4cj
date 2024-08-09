/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_python.lexer

public enum PYTHONTOKEN {
    | NUMBER_LITERAL

    | AND_KEYWORD
    | AS
    | ASSERT
    | BREAK
    | CLASS
    | CONTINUE
    | DEF
    | DEL
    | ELIF
    | ELSE
    | EXCEPT
    | EXEC
    | FINALLY
    | FOR
    | FROM
    | GLOBAL
    | IF
    | IMPORT
    | IN
    | IS
    | LAMBDA
    | NOT_KEYWORD
    | OR_KEYWORD
    | PASS
    | PRINT
    | RAISE
    | RETURN
    | TRY
    | WHILE
    | YIELD
    | NOT_IN
    | IS_NOT
    | ASYNC
    | AWAIT
    | WITH
    | EXCEPT_MULTI
    | NONLOCAL
    | MATCH
    | CASE
    | OTHER_KEY

    | FUNCTION

    | TRUE
    | FALSE
    | NONE

    | PLUSEQ
    | MINUSEQ
    | EXPEQ
    | MULTEQ
    | ATEQ
    | FLOORDIVEQ
    | DIVEQ
    | MODEQ
    | ANDEQ
    | OREQ
    | XOREQ
    | GTGTEQ
    | LTLTEQ
    | LTLT
    | GTGT
    | EXP
    | FLOORDIV
    | LTEQ
    | GTEQ
    | EQEQ
    | NOTEQ
    | NOTEQ_OLD
    | RARROW
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | AND
    | OR
    | XOR
    | TILDE
    | LT
    | GT
    | AT
    | COLON
    | TICK
    | EQ
    | COLONEQ

    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | SEMICOLON
    | COMMA
    | DOT
    | ELLIPSIS

    // TYPE
    | TYPE_IDENTIFIER

    | QUOTED_STRING

    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printPythonTOKEN(pythonToken: PYTHONTOKEN): String {
    match (pythonToken) {
        case PYTHONTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case PYTHONTOKEN.AND_KEYWORD => "AND_KEYWORD"
        case PYTHONTOKEN.AS => "AS"
        case PYTHONTOKEN.ASSERT => "ASSERT"
        case PYTHONTOKEN.BREAK => "BREAK"
        case PYTHONTOKEN.CLASS => "CLASS"
        case PYTHONTOKEN.CONTINUE => "CONTINUE"
        case PYTHONTOKEN.DEF => "DEF"
        case PYTHONTOKEN.DEL => "DEL"
        case PYTHONTOKEN.ELIF => "ELIF"
        case PYTHONTOKEN.ELSE => "ELSE"
        case PYTHONTOKEN.EXCEPT => "EXCEPT"
        case PYTHONTOKEN.EXEC => "EXEC"
        case PYTHONTOKEN.FINALLY => "FINALLY"
        case PYTHONTOKEN.FOR => "FOR"
        case PYTHONTOKEN.FROM => "FROM"
        case PYTHONTOKEN.GLOBAL => "GLOBAL"
        case PYTHONTOKEN.IF => "IF"
        case PYTHONTOKEN.IMPORT => "IMPORT"
        case PYTHONTOKEN.IN => "IN"
        case PYTHONTOKEN.IS => "IS"
        case PYTHONTOKEN.LAMBDA => "LAMBDA"
        case PYTHONTOKEN.NOT_KEYWORD => "NOT_KEYWORD"
        case PYTHONTOKEN.OR_KEYWORD => "OR_KEYWORD"
        case PYTHONTOKEN.PASS => "PASS"
        case PYTHONTOKEN.PRINT => "PRINT"
        case PYTHONTOKEN.RAISE => "RAISE"
        case PYTHONTOKEN.RETURN => "RETURN"
        case PYTHONTOKEN.TRY => "TRY"
        case PYTHONTOKEN.WHILE => "WHILE"
        case PYTHONTOKEN.YIELD => "YIELD"
        case PYTHONTOKEN.NOT_IN => "NOT_IN"
        case PYTHONTOKEN.IS_NOT => "IS_NOT"
        case PYTHONTOKEN.ASYNC => "ASYNC"
        case PYTHONTOKEN.AWAIT => "AWAIT"
        case PYTHONTOKEN.WITH => "WITH"
        case PYTHONTOKEN.EXCEPT_MULTI => "EXCEPT_MULTI"
        case PYTHONTOKEN.NONLOCAL => "NONLOCAL"
        case PYTHONTOKEN.MATCH => "MATCH"
        case PYTHONTOKEN.CASE => "CASE"
        case PYTHONTOKEN.OTHER_KEY => "OTHER_KEY"
        case PYTHONTOKEN.FUNCTION => "FUNCTION"
        case PYTHONTOKEN.TRUE => "TRUE"
        case PYTHONTOKEN.FALSE => "FALSE"
        case PYTHONTOKEN.NONE => "NONE"
        case PYTHONTOKEN.PLUSEQ => "PLUSEQ"
        case PYTHONTOKEN.MINUSEQ => "MINUSEQ"
        case PYTHONTOKEN.EXPEQ => "EXPEQ"
        case PYTHONTOKEN.MULTEQ => "MULTEQ"
        case PYTHONTOKEN.ATEQ => "ATEQ"
        case PYTHONTOKEN.FLOORDIVEQ => "FLOORDIVEQ"
        case PYTHONTOKEN.DIVEQ => "DIVEQ"
        case PYTHONTOKEN.MODEQ => "MODEQ"
        case PYTHONTOKEN.ANDEQ => "ANDEQ"
        case PYTHONTOKEN.OREQ => "OREQ"
        case PYTHONTOKEN.XOREQ => "XOREQ"
        case PYTHONTOKEN.GTGTEQ => "GTGTEQ"
        case PYTHONTOKEN.LTLTEQ => "LTLTEQ"
        case PYTHONTOKEN.LTLT => "LTLT"
        case PYTHONTOKEN.GTGT => "GTGT"
        case PYTHONTOKEN.EXP => "EXP"
        case PYTHONTOKEN.FLOORDIV => "FLOORDIV"
        case PYTHONTOKEN.LTEQ => "LTEQ"
        case PYTHONTOKEN.GTEQ => "GTEQ"
        case PYTHONTOKEN.EQEQ => "EQEQ"
        case PYTHONTOKEN.NOTEQ => "NOTEQ"
        case PYTHONTOKEN.NOTEQ_OLD => "NOTEQ_OLD"
        case PYTHONTOKEN.RARROW => "RARROW"
        case PYTHONTOKEN.PLUS => "PLUS"
        case PYTHONTOKEN.MINUS => "MINUS"
        case PYTHONTOKEN.MULT => "MULT"
        case PYTHONTOKEN.DIV => "DIV"
        case PYTHONTOKEN.MOD => "MOD"
        case PYTHONTOKEN.AND => "AND"
        case PYTHONTOKEN.OR => "OR"
        case PYTHONTOKEN.XOR => "XOR"
        case PYTHONTOKEN.TILDE => "TILDE"
        case PYTHONTOKEN.LT => "LT"
        case PYTHONTOKEN.GT => "GT"
        case PYTHONTOKEN.AT => "AT"
        case PYTHONTOKEN.COLON => "COLON"
        case PYTHONTOKEN.TICK => "TICK"
        case PYTHONTOKEN.EQ => "EQ"
        case PYTHONTOKEN.COLONEQ => "COLONEQ"
        case PYTHONTOKEN.LPAREN => "LPAREN"
        case PYTHONTOKEN.RPAREN => "RPAREN"
        case PYTHONTOKEN.LBRACE => "LBRACE"
        case PYTHONTOKEN.RBRACE => "RBRACE"
        case PYTHONTOKEN.LBRACK => "LBRACK"
        case PYTHONTOKEN.RBRACK => "RBRACK"
        case PYTHONTOKEN.SEMICOLON => "SEMICOLON"
        case PYTHONTOKEN.COMMA => "COMMA"
        case PYTHONTOKEN.DOT => "DOT"
        case PYTHONTOKEN.ELLIPSIS => "ELLIPSIS"
        case PYTHONTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case PYTHONTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case PYTHONTOKEN.COMMENT => "COMMENT"
        case PYTHONTOKEN.IDENTIFIER => "IDENTIFIER"
        case PYTHONTOKEN.WHITESPACE => "WHITESPACE"
        case PYTHONTOKEN.BAD_CHARACTER => "BAD_CHARACTER"

    }
}