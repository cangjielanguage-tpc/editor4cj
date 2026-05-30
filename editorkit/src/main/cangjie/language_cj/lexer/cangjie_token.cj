/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj.lexer

public enum CJTOKEN {
    // Number literals
    | INT_LITERAL
    | FLOAT_LITERAL
    | BOOLEAN_LITERAL
    | CHAR_LITERAL
    | BYTE_LITERAL
    | UNIT_LITERAL
    | ARRAY_LITERAL

    // Keyword
    | ABSTRACT
    | BREAK
    | CASE
    | CATCH
    | CLASS
    | CONST
    | CONTINUE
    | DO
    | ELSE
    | ENUM
    | EXTENDS
    | FINALLY
    | FOR
    | IF
    | IMPLEMENTS
    | IMPORT
    | INTERFACE
    | PACKAGE
    | PRIVATE
    | PROTECTED
    | PUBLIC
    | STATIC
    | SUPER
    | SYNCHRONIZED
    | THIS
    | THROW
    | TRY
    | WHILE
    | RETURN
    | WHEN
    | FUNC
    | TYPE
    | INIT
    | IS
    | AS
    | IN
    | MATCH
    | FROM
    | WHERE
    | EXTEND
    | SPAWN
    | MACRO
    | QUOTE
    | FOREIGN
    | PROP
    | MUT
    | UNSAFE
    | STRUCT
    | OPERATOR
    | OVERRIDE
    | REDEF
    | OPEN
    | SEALED

    // Type
    | LET
    | VAR
    | BOOLEAN
    | CHAR
    | NUMBER
    | STRING
    | INTNATIVE
    | UINTNATIVE
    | NOTHING
    | UNIT
    | VARRAY
    | INOUT
    | TYPE_IDENTIFIER

    | TRUE
    | FALSE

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
    | GTEQ
    | GTGTEQ
    | AND
    | ANDAND
    | PLUSEQ
    | MINUSEQ
    | MULTEQ
    | MULTMULTEQ
    | DIVEQ
    | ANDEQ
    | ANDANDEQ
    | OREQ
    | OROREQ
    | XOREQ
    | MODEQ
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | COMMA
    | DOT
    | EQ
    | NOT
    | TILDE
    | COLON
    | PLUS
    | MINUS
    | MULT
    | DIV
    | OR
    | XOR
    | MOD
    | ARROW
    | DOLLAR
    | SEMICOLON
    | LTCOLON
    | AT
    | MULTMULT
    | QUEST
    | QUESTQUEST
    | ORGT
    | TILDEGT
    | DOTDOTEQ
    | DOTDOT
    | EQGT
    | DOTDOTDOT
    | POUND
    | BSLASH

    // Quoted strings
    | QUOTED_STRING

    | FUNCTION

    // Comments
    | COMMENT

    // Identifier
    | IDENTIFIER

    | ESCAPE_SEQ

    // Bad character
    | BAD_CHARACTER

}

public func printCJTOKEN(cjToken: CJTOKEN): String {
    match (cjToken) {
        case CJTOKEN.INT_LITERAL => "INT_LITERAL"
        case CJTOKEN.FLOAT_LITERAL => "FLOAT_LITERAL"
        case CJTOKEN.BOOLEAN_LITERAL => "BOOLEAN_LITERAL"
        case CJTOKEN.CHAR_LITERAL => "CHAR_LITERAL"
        case CJTOKEN.BYTE_LITERAL => "BYTE_LITERAL"
        case CJTOKEN.UNIT_LITERAL => "UNIT_LITERAL"
        case CJTOKEN.ARRAY_LITERAL => "ARRAY_LITERAL"
        case CJTOKEN.ABSTRACT => "ABSTRACT"
        case CJTOKEN.BREAK => "BREAK"
        case CJTOKEN.CASE => "CASE"
        case CJTOKEN.CATCH => "CATCH"
        case CJTOKEN.CLASS => "CLASS"
        case CJTOKEN.CONST => "CONST"
        case CJTOKEN.CONTINUE => "CONTINUE"
        case CJTOKEN.DO => "DO"
        case CJTOKEN.ELSE => "ELSE"
        case CJTOKEN.ENUM => "ENUM"
        case CJTOKEN.EXTENDS => "EXTENDS"
        case CJTOKEN.FINALLY => "FINALLY"
        case CJTOKEN.FOR => "FOR"
        case CJTOKEN.IF => "IF"
        case CJTOKEN.IMPLEMENTS => "IMPLEMENTS"
        case CJTOKEN.IMPORT => "IMPORT"
        case CJTOKEN.INTERFACE => "INTERFACE"
        case CJTOKEN.PACKAGE => "PACKAGE"
        case CJTOKEN.PRIVATE => "PRIVATE"
        case CJTOKEN.PROTECTED => "PROTECTED"
        case CJTOKEN.PUBLIC => "PUBLIC"
        case CJTOKEN.STATIC => "STATIC"
        case CJTOKEN.SUPER => "SUPER"
        case CJTOKEN.SYNCHRONIZED => "SYNCHRONIZED"
        case CJTOKEN.THIS => "THIS"
        case CJTOKEN.THROW => "THROW"
        case CJTOKEN.TRY => "TRY"
        case CJTOKEN.WHILE => "WHILE"
        case CJTOKEN.RETURN => "RETURN"
        case CJTOKEN.WHEN => "WHEN"
        case CJTOKEN.FUNC => "FUNC"
        case CJTOKEN.TYPE => "TYPE"
        case CJTOKEN.INIT => "INIT"
        case CJTOKEN.IS => "IS"
        case CJTOKEN.AS => "AS"
        case CJTOKEN.IN => "IN"
        case CJTOKEN.MATCH => "MATCH"
        case CJTOKEN.FROM => "FROM"
        case CJTOKEN.WHERE => "WHERE"
        case CJTOKEN.EXTEND => "EXTEND"
        case CJTOKEN.SPAWN => "SPAWN"
        case CJTOKEN.MACRO => "MACRO"
        case CJTOKEN.QUOTE => "QUOTE"
        case CJTOKEN.FOREIGN => "FOREIGN"
        case CJTOKEN.PROP => "PROP"
        case CJTOKEN.MUT => "MUT"
        case CJTOKEN.UNSAFE => "UNSAFE"
        case CJTOKEN.STRUCT => "STRUCT"
        case CJTOKEN.OPERATOR => "OPERATOR"
        case CJTOKEN.OVERRIDE => "OVERRIDE"
        case CJTOKEN.REDEF => "REDEF"
        case CJTOKEN.OPEN => "OPEN"
        case CJTOKEN.SEALED => "SEALED"
        case CJTOKEN.LET => "LET"
        case CJTOKEN.VAR => "VAR"
        case CJTOKEN.BOOLEAN => "BOOLEAN"
        case CJTOKEN.CHAR => "CHAR"
        case CJTOKEN.NUMBER => "NUMBER"
        case CJTOKEN.STRING => "STRING"
        case CJTOKEN.INTNATIVE => "INTNATIVE"
        case CJTOKEN.UINTNATIVE => "UINTNATIVE"
        case CJTOKEN.NOTHING => "NOTHING"
        case CJTOKEN.UNIT => "UNIT"
        case CJTOKEN.VARRAY => "VARRAY"
        case CJTOKEN.INOUT => "INOUT"
        case CJTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case CJTOKEN.TRUE => "TRUE"
        case CJTOKEN.FALSE => "FALSE"
        case CJTOKEN.EQEQ => "EQEQ"
        case CJTOKEN.NOTEQ => "NOTEQ"
        case CJTOKEN.OROR => "OROR"
        case CJTOKEN.PLUSPLUS => "PLUSPLUS"
        case CJTOKEN.MINUSMINUS => "MINUSMINUS"
        case CJTOKEN.LT => "LT"
        case CJTOKEN.LTLT => "LTLT"
        case CJTOKEN.LTEQ => "LTEQ"
        case CJTOKEN.LTLTEQ => "LTLTEQ"
        case CJTOKEN.GT => "GT"
        case CJTOKEN.GTGT => "GTGT"
        case CJTOKEN.GTEQ => "GTEQ"
        case CJTOKEN.GTGTEQ => "GTGTEQ"
        case CJTOKEN.AND => "AND"
        case CJTOKEN.ANDAND => "ANDAND"
        case CJTOKEN.PLUSEQ => "PLUSEQ"
        case CJTOKEN.MINUSEQ => "MINUSEQ"
        case CJTOKEN.MULTEQ => "MULTEQ"
        case CJTOKEN.MULTMULTEQ => "MULTMULTEQ"
        case CJTOKEN.DIVEQ => "DIVEQ"
        case CJTOKEN.ANDEQ => "ANDEQ"
        case CJTOKEN.ANDANDEQ => "ANDANDEQ"
        case CJTOKEN.OREQ => "OREQ"
        case CJTOKEN.OROREQ => "OROREQ"
        case CJTOKEN.XOREQ => "XOREQ"
        case CJTOKEN.MODEQ => "MODEQ"
        case CJTOKEN.LPAREN => "LPAREN"
        case CJTOKEN.RPAREN => "RPAREN"
        case CJTOKEN.LBRACE => "LBRACE"
        case CJTOKEN.RBRACE => "RBRACE"
        case CJTOKEN.LBRACK => "LBRACK"
        case CJTOKEN.RBRACK => "RBRACK"
        case CJTOKEN.COMMA => "COMMA"
        case CJTOKEN.DOT => "DOT"
        case CJTOKEN.EQ => "EQ"
        case CJTOKEN.NOT => "NOT"
        case CJTOKEN.TILDE => "TILDE"
        case CJTOKEN.COLON => "COLON"
        case CJTOKEN.PLUS => "PLUS"
        case CJTOKEN.MINUS => "MINUS"
        case CJTOKEN.MULT => "MULT"
        case CJTOKEN.DIV => "DIV"
        case CJTOKEN.OR => "OR"
        case CJTOKEN.XOR => "XOR"
        case CJTOKEN.MOD => "MOD"
        case CJTOKEN.ARROW => "ARROW"
        case CJTOKEN.DOLLAR => "DOLLAR"
        case CJTOKEN.SEMICOLON => "SEMICOLON"
        case CJTOKEN.LTCOLON => "LTCOLON"
        case CJTOKEN.AT => "AT"
        case CJTOKEN.MULTMULT => "MULTMULT"
        case CJTOKEN.QUEST => "QUEST"
        case CJTOKEN.QUESTQUEST => "QUESTQUEST"
        case CJTOKEN.ORGT => "ORGT"
        case CJTOKEN.TILDEGT => "TILDEGT"
        case CJTOKEN.DOTDOTEQ => "DOTDOTEQ"
        case CJTOKEN.DOTDOT => "DOTDOT"
        case CJTOKEN.EQGT => "EQGT"
        case CJTOKEN.DOTDOTDOT => "DOTDOTDOT"
        case CJTOKEN.POUND => "POUND"
        case CJTOKEN.BSLASH => "BSLASH"
        case CJTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case CJTOKEN.FUNCTION => "FUNCTION"
        case CJTOKEN.COMMENT => "COMMENT"
        case CJTOKEN.IDENTIFIER => "IDENTIFIER"
        case CJTOKEN.ESCAPE_SEQ => "ESCAPE_SEQ"
        case CJTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}