/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_java.lexer

public enum JAVATOKEN {
    // Number literals
    | NUMBER_LITERAL

    // Keyword
    | ABSTRACT
    | ASSERT
    | BREAK
    | CASE
    | CATCH
    | CLASS
    | CONTINUE
    | DEFAULT
    | DO
    | ELSE
    | ENUM
    | EXTENDS
    | REQUIRES
    | MODULE
    | EXPORTS
    | FINAL
    | FINALLY
    | FOR
    | IF
    | IMPLEMENTS
    | IMPORT
    | INSTANCEOF
    | INTERFACE
    | NATIVE
    | NEW
    | PACKAGE
    | PRIVATE
    | PROTECTED
    | PUBLIC
    | STATIC
    | STRICTFP
    | SEALED
    | NONSEALED
    | SUPER
    | SWITCH
    | SYNCHRONIZED
    | THIS
    | THROW
    | THROWS
    | TRANSIENT
    | TRY
    | VOID
    | VOLATILE
    | WHILE
    | RETURN
    | RECORD
    | OPEN
    | WITH
    | USES
    | PROVIDES
    | PERMITS
    | OPENS
    | YIELD

    // Type
    | BOOLEAN
    | BYTE
    | CHAR
    | DOUBLE
    | FLOAT
    | INT
    | LONG
    | SHORT
    | TYPE_IDENTIFIER

    | TRUE
    | FALSE
    | NULL

    // Symbol
    | EQEQ
    | NOTEQ
    | OROR
    | PLUSPLUS
    | MINUSMINUS
    | LT
    | LTLT
    | LTEQ
    | LTLTEQ
    | GT
    | GTGT
    | GTGTGT
    | GTEQ
    | GTGTEQ
    | AND
    | ANDAND
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | ANDEQ
    | OREQ
    | XOREQ
    | MODEQ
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
    | EQ
    | NOT
    | TILDE
    | QUEST
    | COLON
    | PLUS
    | MINUS
    | MULT
    | DIV
    | OR
    | XOR
    | MOD
    | DOUBLE_COLON
    | ARROW
    | AT
    | MOVERIGHT

    | ANNOTATION

    // Quoted strings
    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    // Comments
    | LINE_COMMENT
    | BLOCK_COMMENT

    | FUNCTION

    // Identifier
    | IDENTIFIER
    | WHITESPACE

    // Bad character
    | BAD_CHARACTER
    | EOF
}

public func printJavaTOKEN(javaToken: JAVATOKEN): String {
    match (javaToken) {
        case JAVATOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case JAVATOKEN.ABSTRACT => "ABSTRACT"
        case JAVATOKEN.ASSERT => "ASSERT"
        case JAVATOKEN.BREAK => "BREAK"
        case JAVATOKEN.CASE => "CASE"
        case JAVATOKEN.CATCH => "CATCH"
        case JAVATOKEN.CLASS => "CLASS"
        case JAVATOKEN.CONTINUE => "CONTINUE"
        case JAVATOKEN.DEFAULT => "DEFAULT"
        case JAVATOKEN.DO => "DO"
        case JAVATOKEN.ELSE => "ELSE"
        case JAVATOKEN.ENUM => "ENUM"
        case JAVATOKEN.EXTENDS => "EXTENDS"
        case JAVATOKEN.REQUIRES => "REQUIRES"
        case JAVATOKEN.MODULE => "MODULE"
        case JAVATOKEN.EXPORTS => "EXPORTS"
        case JAVATOKEN.FINAL => "FINAL"
        case JAVATOKEN.FINALLY => "FINALLY"
        case JAVATOKEN.FOR => "FOR"
        case JAVATOKEN.IF => "IF"
        case JAVATOKEN.IMPLEMENTS => "IMPLEMENTS"
        case JAVATOKEN.IMPORT => "IMPORT"
        case JAVATOKEN.INSTANCEOF => "INSTANCEOF"
        case JAVATOKEN.INTERFACE => "INTERFACE"
        case JAVATOKEN.NATIVE => "NATIVE"
        case JAVATOKEN.NEW => "NEW"
        case JAVATOKEN.PACKAGE => "PACKAGE"
        case JAVATOKEN.PRIVATE => "PRIVATE"
        case JAVATOKEN.PROTECTED => "PROTECTED"
        case JAVATOKEN.PUBLIC => "PUBLIC"
        case JAVATOKEN.STATIC => "STATIC"
        case JAVATOKEN.STRICTFP => "STRICTFP"
        case JAVATOKEN.SEALED => "SEALED"
        case JAVATOKEN.NONSEALED => "NONSEALED"
        case JAVATOKEN.SUPER => "SUPER"
        case JAVATOKEN.SWITCH => "SWITCH"
        case JAVATOKEN.SYNCHRONIZED => "SYNCHRONIZED"
        case JAVATOKEN.THIS => "THIS"
        case JAVATOKEN.THROW => "THROW"
        case JAVATOKEN.THROWS => "THROWS"
        case JAVATOKEN.TRANSIENT => "TRANSIENT"
        case JAVATOKEN.TRY => "TRY"
        case JAVATOKEN.VOID => "VOID"
        case JAVATOKEN.VOLATILE => "VOLATILE"
        case JAVATOKEN.WHILE => "WHILE"
        case JAVATOKEN.RETURN => "RETURN"
        case JAVATOKEN.RECORD => "RECORD"
        case JAVATOKEN.OPEN => "OPEN"
        case JAVATOKEN.WITH => "WITH"
        case JAVATOKEN.USES => "USES"
        case JAVATOKEN.PROVIDES => "PROVIDES"
        case JAVATOKEN.PERMITS => "PERMITS"
        case JAVATOKEN.OPENS => "OPENS"
        case JAVATOKEN.YIELD => "YIELD"
        case JAVATOKEN.BOOLEAN => "BOOLEAN"
        case JAVATOKEN.BYTE => "BYTE"
        case JAVATOKEN.CHAR => "CHAR"
        case JAVATOKEN.DOUBLE => "DOUBLE"
        case JAVATOKEN.FLOAT => "FLOAT"
        case JAVATOKEN.INT => "INT"
        case JAVATOKEN.LONG => "LONG"
        case JAVATOKEN.SHORT => "SHORT"
        case JAVATOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case JAVATOKEN.TRUE => "TRUE"
        case JAVATOKEN.FALSE => "FALSE"
        case JAVATOKEN.NULL => "NULL"
        case JAVATOKEN.EQEQ => "EQEQ"
        case JAVATOKEN.NOTEQ => "NOTEQ"
        case JAVATOKEN.OROR => "OROR"
        case JAVATOKEN.PLUSPLUS => "PLUSPLUS"
        case JAVATOKEN.MINUSMINUS => "MINUSMINUS"
        case JAVATOKEN.LT => "LT"
        case JAVATOKEN.LTLT => "LTLT"
        case JAVATOKEN.LTEQ => "LTEQ"
        case JAVATOKEN.LTLTEQ => "LTLTEQ"
        case JAVATOKEN.GT => "GT"
        case JAVATOKEN.GTGT => "GTGT"
        case JAVATOKEN.GTGTGT => "GTGTGT"
        case JAVATOKEN.GTEQ => "GTEQ"
        case JAVATOKEN.GTGTEQ => "GTGTEQ"
        case JAVATOKEN.AND => "AND"
        case JAVATOKEN.ANDAND => "ANDAND"
        case JAVATOKEN.PLUSEQ => "PLUSEQ"
        case JAVATOKEN.MINUSEQ => "MINUSEQ"
        case JAVATOKEN.MULTEQ => "MULTEQ"
        case JAVATOKEN.DIVEQ => "DIVEQ"
        case JAVATOKEN.ANDEQ => "ANDEQ"
        case JAVATOKEN.OREQ => "OREQ"
        case JAVATOKEN.XOREQ => "XOREQ"
        case JAVATOKEN.MODEQ => "MODEQ"
        case JAVATOKEN.LPAREN => "LPAREN"
        case JAVATOKEN.RPAREN => "RPAREN"
        case JAVATOKEN.LBRACE => "LBRACE"
        case JAVATOKEN.RBRACE => "RBRACE"
        case JAVATOKEN.LBRACK => "LBRACK"
        case JAVATOKEN.RBRACK => "RBRACK"
        case JAVATOKEN.SEMICOLON => "SEMICOLON"
        case JAVATOKEN.COMMA => "COMMA"
        case JAVATOKEN.DOT => "DOT"
        case JAVATOKEN.ELLIPSIS => "ELLIPSIS"
        case JAVATOKEN.EQ => "EQ"
        case JAVATOKEN.NOT => "NOT"
        case JAVATOKEN.TILDE => "TILDE"
        case JAVATOKEN.QUEST => "QUEST"
        case JAVATOKEN.COLON => "COLON"
        case JAVATOKEN.PLUS => "PLUS"
        case JAVATOKEN.MINUS => "MINUS"
        case JAVATOKEN.MULT => "MULT"
        case JAVATOKEN.DIV => "DIV"
        case JAVATOKEN.OR => "OR"
        case JAVATOKEN.XOR => "XOR"
        case JAVATOKEN.MOD => "MOD"
        case JAVATOKEN.DOUBLE_COLON => "DOUBLE_COLON"
        case JAVATOKEN.ARROW => "ARROW"
        case JAVATOKEN.AT => "AT"
        case JAVATOKEN.MOVERIGHT => "MOVERIGHT"
        case JAVATOKEN.ANNOTATION => "ANNOTATION"
        case JAVATOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case JAVATOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case JAVATOKEN.LINE_COMMENT => "LINE_COMMENT"
        case JAVATOKEN.BLOCK_COMMENT => "BLOCK_COMMENT"
        case JAVATOKEN.FUNCTION => "FUNCTION"
        case JAVATOKEN.IDENTIFIER => "IDENTIFIER"
        case JAVATOKEN.WHITESPACE => "WHITESPACE"
        case JAVATOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case JAVATOKEN.EOF => "EOF"
    }
}
