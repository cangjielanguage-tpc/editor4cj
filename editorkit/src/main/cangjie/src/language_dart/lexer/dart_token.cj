/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_dart.lexer

public enum DARTTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | ABSTRACT
    | AS
    | ASYNC
    | AWAIT
    | BASE
    | CASE
    | DO
    | ELSE
    | ENUM
    | EXTERN
    | FOR
    | BREAK
    | IF
    | CONST
    | YIELD
    | STATIC
    | SYNC
    | SWITCH
    | WHILE
    | RETURN
    | COVARIANT
    | DEFERRED
    | DYNAMIC
    | EXPORT
    | FACTORY
    | FUNCTION
    | GET
    | NATIVE
    | IMPLEMENTS
    | IMPORT
    | INTERFACE
    | SEALED
    | OPERATOR
    | MIXIN
    | REQUIRED
    | SET
    | TYPEDEF
    | NEW
    | WHEN
    | DEFAULT
    | CONTINUE
    | ON
    | TRY
    | CATCH
    | FINALLY
    | IN
    | SHOW
    | HIDE
    | FINAL
    | CLASS
    | EXTENSION
    | WITH
    | THIS
    | IS
    | LATE
    | SUPER
    | LIBRARY
    | THROW
    | PART
    | EXTENDS
    | ASSERT
    | RETHROW

    | NULL
    | TRUE
    | FALSE

    // var void ...
    | VOID
    | VAR
    // String Object int ...
    | TYPE_IDENTIFIER

    | EQ
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | LT
    | GT
    | LTLT
    | GTGT
    | EQEQ
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | MODEQ
    | GTEQ
    | LTEQ
    | XOR
    | AND
    | OR
    | PLUSPLUS
    | SEMICOLON
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | COLON
    | TILDA_ESCAPE_EQ
    | LTLTEQ
    | GTGTEQ
    | GTGTGTEQ
    | ANDEQ
    | XOREQ
    | OREQ
    | GTGTGT
    | TILDA_ESCAPE
    | DOT_DOT_DOT
    | NOT
    | TILDA
    | DOT
    | DOT_DOT
    | ARROW
    | AT
    | LBRACK_RBRACK
    | LBRACK_RBRACK_EQ
    | ANDAND
    | OROR
    | QUEST
    | POUND
    | COMMA
    | DOLLAR
    | NULL_TYPE

    // annotation 
    | ANNOTATION
    
    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    | SHEBANG

    // Comments include single-line comments and block comments.
    | COMMENT

    // function
    | METHOD

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printDartTOKEN(dartToken: DARTTOKEN) {
    match (dartToken) {
        case DARTTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case DARTTOKEN.ABSTRACT => "ABSTRACT"
        case DARTTOKEN.AS => "AS"
        case DARTTOKEN.ASYNC => "ASYNC"
        case DARTTOKEN.AWAIT => "AWAIT"
        case DARTTOKEN.BASE => "BASE"
        case DARTTOKEN.CASE => "CASE"
        case DARTTOKEN.DO => "DO"
        case DARTTOKEN.ELSE => "ELSE"
        case DARTTOKEN.ENUM => "ENUM"
        case DARTTOKEN.EXTERN => "EXTERN"
        case DARTTOKEN.FOR => "FOR"
        case DARTTOKEN.BREAK => "BREAK"
        case DARTTOKEN.IF => "IF"
        case DARTTOKEN.CONST => "CONST"
        case DARTTOKEN.YIELD => "YIELD"
        case DARTTOKEN.STATIC => "STATIC"
        case DARTTOKEN.SYNC => "SYNC"
        case DARTTOKEN.SWITCH => "SWITCH"
        case DARTTOKEN.WHILE => "WHILE"
        case DARTTOKEN.RETURN => "RETURN"
        case DARTTOKEN.COVARIANT => "COVARIANT"
        case DARTTOKEN.DEFERRED => "DEFERRED"
        case DARTTOKEN.DYNAMIC => "DYNAMIC"
        case DARTTOKEN.EXPORT => "EXPORT"
        case DARTTOKEN.FACTORY => "FACTORY"
        case DARTTOKEN.FUNCTION => "FUNCTION"
        case DARTTOKEN.GET => "GET"
        case DARTTOKEN.NATIVE => "NATIVE"
        case DARTTOKEN.IMPLEMENTS => "IMPLEMENTS"
        case DARTTOKEN.IMPORT => "IMPORT"
        case DARTTOKEN.INTERFACE => "INTERFACE"
        case DARTTOKEN.SEALED => "SEALED"
        case DARTTOKEN.OPERATOR => "OPERATOR"
        case DARTTOKEN.MIXIN => "MIXIN"
        case DARTTOKEN.REQUIRED => "REQUIRED"
        case DARTTOKEN.SET => "SET"
        case DARTTOKEN.TYPEDEF => "TYPEDEF"
        case DARTTOKEN.NEW => "NEW"
        case DARTTOKEN.WHEN => "WHEN"
        case DARTTOKEN.DEFAULT => "DEFAULT"
        case DARTTOKEN.CONTINUE => "CONTINUE"
        case DARTTOKEN.ON => "ON"
        case DARTTOKEN.TRY => "TRY"
        case DARTTOKEN.CATCH => "CATCH"
        case DARTTOKEN.FINALLY => "FINALLY"
        case DARTTOKEN.IN => "IN"
        case DARTTOKEN.SHOW => "SHOW"
        case DARTTOKEN.HIDE => "HIDE"
        case DARTTOKEN.FINAL => "FINAL"
        case DARTTOKEN.CLASS => "CLASS"
        case DARTTOKEN.EXTENSION => "EXTENSION"
        case DARTTOKEN.WITH => "WITH"
        case DARTTOKEN.THIS => "THIS"
        case DARTTOKEN.IS => "IS"
        case DARTTOKEN.LATE => "LATE"
        case DARTTOKEN.SUPER => "SUPER"
        case DARTTOKEN.LIBRARY => "LIBRARY"
        case DARTTOKEN.THROW => "THROW"
        case DARTTOKEN.PART => "PART"
        case DARTTOKEN.EXTENDS => "EXTENDS"
        case DARTTOKEN.ASSERT => "ASSERT"
        case DARTTOKEN.RETHROW => "RETHROW"
        case DARTTOKEN.NULL => "NULL"
        case DARTTOKEN.TRUE => "TRUE"
        case DARTTOKEN.FALSE => "FALSE"
        case DARTTOKEN.VOID => "VOID"
        case DARTTOKEN.VAR => "VAR"
        case DARTTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case DARTTOKEN.METHOD => "METHOD"
        case DARTTOKEN.EQ => "EQ"
        case DARTTOKEN.PLUS => "PLUS"
        case DARTTOKEN.MINUS => "MINUS"
        case DARTTOKEN.MULT => "MULT"
        case DARTTOKEN.DIV => "DIV"
        case DARTTOKEN.MOD => "MOD"
        case DARTTOKEN.LT => "LT"
        case DARTTOKEN.GT => "GT"
        case DARTTOKEN.LTLT => "LTLT"
        case DARTTOKEN.GTGT => "GTGT"
        case DARTTOKEN.EQEQ => "EQEQ"
        case DARTTOKEN.PLUSEQ => "PLUSEQ"
        case DARTTOKEN.MINUSEQ => "MINUSEQ"
        case DARTTOKEN.MULTEQ => "MULTEQ"
        case DARTTOKEN.DIVEQ => "DIVEQ"
        case DARTTOKEN.MODEQ => "MODEQ"
        case DARTTOKEN.GTEQ => "GTEQ"
        case DARTTOKEN.LTEQ => "LTEQ"
        case DARTTOKEN.XOR => "XOR"
        case DARTTOKEN.AND => "AND"
        case DARTTOKEN.OR => "OR"
        case DARTTOKEN.PLUSPLUS => "PLUSPLUS"
        case DARTTOKEN.SEMICOLON => "SEMICOLON"
        case DARTTOKEN.LPAREN => "LPAREN"
        case DARTTOKEN.RPAREN => "RPAREN"
        case DARTTOKEN.LBRACE => "LBRACE"
        case DARTTOKEN.RBRACE => "RBRACE"
        case DARTTOKEN.LBRACK => "LBRACK"
        case DARTTOKEN.RBRACK => "RBRACK"
        case DARTTOKEN.COLON => "COLON"
        case DARTTOKEN.TILDA_ESCAPE_EQ => "TILDA_ESCAPE_EQ"
        case DARTTOKEN.LTLTEQ => "LTLTEQ"
        case DARTTOKEN.GTGTEQ => "GTGTEQ"
        case DARTTOKEN.GTGTGTEQ => "GTGTGTEQ"
        case DARTTOKEN.ANDEQ => "ANDEQ"
        case DARTTOKEN.XOREQ => "XOREQ"
        case DARTTOKEN.OREQ => "OREQ"
        case DARTTOKEN.GTGTGT => "GTGTGT"
        case DARTTOKEN.TILDA_ESCAPE => "TILDA_ESCAPE"
        case DARTTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case DARTTOKEN.NOT => "NOT"
        case DARTTOKEN.TILDA => "TILDA"
        case DARTTOKEN.DOT => "DOT"
        case DARTTOKEN.DOT_DOT => "DOT_DOT"
        case DARTTOKEN.ARROW => "ARROW"
        case DARTTOKEN.AT => "AT"
        case DARTTOKEN.LBRACK_RBRACK => "LBRACK_RBRACK"
        case DARTTOKEN.LBRACK_RBRACK_EQ => "LBRACK_RBRACK_EQ"
        case DARTTOKEN.ANDAND => "ANDAND"
        case DARTTOKEN.OROR => "OROR"
        case DARTTOKEN.QUEST => "QUEST"
        case DARTTOKEN.POUND => "POUND"
        case DARTTOKEN.COMMA => "COMMA"
        case DARTTOKEN.DOLLAR => "DOLLAR"
        case DARTTOKEN.NULL_TYPE => "NULL_TYPE"
        case DARTTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case DARTTOKEN.SHEBANG => "SHEBANG"
        case DARTTOKEN.ANNOTATION => "ANNOTATION"
        case DARTTOKEN.COMMENT => "COMMENT"
        case DARTTOKEN.IDENTIFIER => "IDENTIFIER"
        case DARTTOKEN.WHITESPACE => "WHITESPACE"
        case DARTTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}