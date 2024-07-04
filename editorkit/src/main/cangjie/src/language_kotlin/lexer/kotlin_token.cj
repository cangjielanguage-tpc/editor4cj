/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.language_kotlin.lexer

public enum KOTLINTOKEN {
    // Number literals
    | NUMBER_LITERAL

    // Keyword
    | ABSTRACT
    | ACTUAL
    | ANNOTATION_KEYWORD
    | AS
    | AS_QUEST
    | BREAK
    | BY
    | CATCH
    | CLASS
    | COMPANION
    | CONSTRUCTOR
    | CONTINUE
    | DATA
    | DO
    | ELSE
    | ENUM
    | EXPECT
    | FINALLY
    | FOR
    | FUN
    | GET
    | IF
    | IMPLEMENTS
    | IMPORT
    | INTERFACE
    | IN
    | INFIX
    | INIT
    | INTERNAL
    | INLINE
    | IS
    | LATEINIT
    | NATIVE
    | OBJECT
    | OPEN
    | OPERATOR
    | OR_KEYWORD
    | OUT
    | OVERRIDE
    | PACKAGE
    | PRIVATE
    | PROTECTED
    | INNER
    | PUBLIC
    | EXTERNAL
    | FINAL
    | CROSSINLINE
    | NOINLINE
    | TAILREC
    | REIFIED
    | USESITETARGET
    | RETURN
    | SEALED
    | SET
    | SUPER
    | DYNAMIC
    | THIS
    | THROW
    | TRY
    | TYPEALIAS
    | VARARGS
    | WHEN
    | WHERE
    | WHILE
    | SUSPEND
    | PROPERTY_MODIFIER

    // Type
    | VAL
    | VAR
    | BACKTICK_IDENTIFIER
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
    | ELVIS
    | SAFENAV
    | ELLIPSIS
    | DOUBLE_COLON
    | ARROW
    | AT
    | DOTMULT
    | DOTDOT
    | DOLLAR
    | NOTEQUAL
    | DOUBLENOT
    | SHEBANG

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
    | SIMPLE_IDENTIFIER

    // Bad character
    | BAD_CHARACTER
}

public func printKotlinTOKEN(ktToken: KOTLINTOKEN): String {
    match (ktToken) {
        case KOTLINTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case KOTLINTOKEN.ABSTRACT => "ABSTRACT"
        case KOTLINTOKEN.ACTUAL => "ACTUAL"
        case KOTLINTOKEN.ANNOTATION_KEYWORD => "ANNOTATION_KEYWORD"
        case KOTLINTOKEN.AS => "AS"
        case KOTLINTOKEN.AS_QUEST => "AS_QUEST"
        case KOTLINTOKEN.BREAK => "BREAK"
        case KOTLINTOKEN.BY => "BY"
        case KOTLINTOKEN.CATCH => "CATCH"
        case KOTLINTOKEN.CLASS => "CLASS"
        case KOTLINTOKEN.COMPANION => "COMPANION"
        case KOTLINTOKEN.CONSTRUCTOR => "CONSTRUCTOR"
        case KOTLINTOKEN.CONTINUE => "CONTINUE"
        case KOTLINTOKEN.DATA => "DATA"
        case KOTLINTOKEN.DO => "DO"
        case KOTLINTOKEN.ELSE => "ELSE"
        case KOTLINTOKEN.ENUM => "ENUM"
        case KOTLINTOKEN.EXPECT => "EXPECT"
        case KOTLINTOKEN.FINALLY => "FINALLY"
        case KOTLINTOKEN.FOR => "FOR"
        case KOTLINTOKEN.FUN => "FUN"
        case KOTLINTOKEN.GET => "GET"
        case KOTLINTOKEN.IF => "IF"
        case KOTLINTOKEN.IMPLEMENTS => "IMPLEMENTS"
        case KOTLINTOKEN.IMPORT => "IMPORT"
        case KOTLINTOKEN.INTERFACE => "INTERFACE"
        case KOTLINTOKEN.IN => "IN"
        case KOTLINTOKEN.INFIX => "INFIX"
        case KOTLINTOKEN.INIT => "INIT"
        case KOTLINTOKEN.INTERNAL => "INTERNAL"
        case KOTLINTOKEN.INLINE => "INLINE"
        case KOTLINTOKEN.IS => "IS"
        case KOTLINTOKEN.LATEINIT => "LATEINIT"
        case KOTLINTOKEN.NATIVE => "NATIVE"
        case KOTLINTOKEN.OBJECT => "OBJECT"
        case KOTLINTOKEN.OPEN => "OPEN"
        case KOTLINTOKEN.OPERATOR => "OPERATOR"
        case KOTLINTOKEN.OR_KEYWORD => "OR_KEYWORD"
        case KOTLINTOKEN.OUT => "OUT"
        case KOTLINTOKEN.OVERRIDE => "OVERRIDE"
        case KOTLINTOKEN.PACKAGE => "PACKAGE"
        case KOTLINTOKEN.PRIVATE => "PRIVATE"
        case KOTLINTOKEN.PROTECTED => "PROTECTED"
        case KOTLINTOKEN.INNER => "INNER"
        case KOTLINTOKEN.PUBLIC => "PUBLIC"
        case KOTLINTOKEN.FINAL => "FINAL"
        case KOTLINTOKEN.CROSSINLINE => "CROSSINLINE"
        case KOTLINTOKEN.NOINLINE => "NOINLINE"
        case KOTLINTOKEN.EXTERNAL => "EXTERNAL"
        case KOTLINTOKEN.TAILREC => "TAILREC"
        case KOTLINTOKEN.REIFIED => "REIFIED"
        case KOTLINTOKEN.USESITETARGET => "USESITETARGET"
        case KOTLINTOKEN.RETURN => "RETURN"
        case KOTLINTOKEN.SEALED => "SEALED"
        case KOTLINTOKEN.SET => "SET"
        case KOTLINTOKEN.SUPER => "SUPER"
        case KOTLINTOKEN.DYNAMIC => "DYNAMIC"
        case KOTLINTOKEN.THIS => "THIS"
        case KOTLINTOKEN.THROW => "THROW"
        case KOTLINTOKEN.TRY => "TRY"
        case KOTLINTOKEN.TYPEALIAS => "TYPEALIAS"
        case KOTLINTOKEN.VAL => "VAL"
        case KOTLINTOKEN.VAR => "VAR"
        case KOTLINTOKEN.BACKTICK_IDENTIFIER => "BACKTICK_IDENTIFIER"
        case KOTLINTOKEN.VARARGS => "VARARGS"
        case KOTLINTOKEN.WHEN => "WHEN"
        case KOTLINTOKEN.WHERE => "WHERE"
        case KOTLINTOKEN.WHILE => "WHILE"
        case KOTLINTOKEN.SUSPEND => "SUSPEND"
        case KOTLINTOKEN.PROPERTY_MODIFIER => "PROPERTY_MODIFIER"
        case KOTLINTOKEN.TRUE => "TRUE"
        case KOTLINTOKEN.FALSE => "FALSE"
        case KOTLINTOKEN.NULL => "NULL"
        case KOTLINTOKEN.EQEQ => "EQEQ"
        case KOTLINTOKEN.NOTEQ => "NOTEQ"
        case KOTLINTOKEN.OROR => "OROR"
        case KOTLINTOKEN.PLUSPLUS => "PLUSPLUS"
        case KOTLINTOKEN.MINUSMINUS => "MINUSMINUS"
        case KOTLINTOKEN.LT => "LT"
        case KOTLINTOKEN.LTLT => "LTLT"
        case KOTLINTOKEN.LTEQ => "LTEQ"
        case KOTLINTOKEN.LTLTEQ => "LTLTEQ"
        case KOTLINTOKEN.GT => "GT"
        case KOTLINTOKEN.GTGT => "GTGT"
        case KOTLINTOKEN.GTGTGT => "GTGTGT"
        case KOTLINTOKEN.GTEQ => "GTEQ"
        case KOTLINTOKEN.GTGTEQ => "GTGTEQ"
        case KOTLINTOKEN.AND => "AND"
        case KOTLINTOKEN.ANDAND => "ANDAND"
        case KOTLINTOKEN.PLUSEQ => "PLUSEQ"
        case KOTLINTOKEN.MINUSEQ => "MINUSEQ"
        case KOTLINTOKEN.MULTEQ => "MULTEQ"
        case KOTLINTOKEN.DIVEQ => "DIVEQ"
        case KOTLINTOKEN.ANDEQ => "ANDEQ"
        case KOTLINTOKEN.OREQ => "OREQ"
        case KOTLINTOKEN.XOREQ => "XOREQ"
        case KOTLINTOKEN.MODEQ => "MODEQ"
        case KOTLINTOKEN.LPAREN => "LPAREN"
        case KOTLINTOKEN.RPAREN => "RPAREN"
        case KOTLINTOKEN.LBRACE => "LBRACE"
        case KOTLINTOKEN.RBRACE => "RBRACE"
        case KOTLINTOKEN.LBRACK => "LBRACK"
        case KOTLINTOKEN.RBRACK => "RBRACK"
        case KOTLINTOKEN.SEMICOLON => "SEMICOLON"
        case KOTLINTOKEN.COMMA => "COMMA"
        case KOTLINTOKEN.DOT => "DOT"
        case KOTLINTOKEN.EQ => "EQ"
        case KOTLINTOKEN.NOT => "NOT"
        case KOTLINTOKEN.TILDE => "TILDE"
        case KOTLINTOKEN.QUEST => "QUEST"
        case KOTLINTOKEN.COLON => "COLON"
        case KOTLINTOKEN.PLUS => "PLUS"
        case KOTLINTOKEN.MINUS => "MINUS"
        case KOTLINTOKEN.MULT => "MULT"
        case KOTLINTOKEN.DIV => "DIV"
        case KOTLINTOKEN.OR => "OR"
        case KOTLINTOKEN.XOR => "XOR"
        case KOTLINTOKEN.MOD => "MOD"
        case KOTLINTOKEN.ELVIS => "ELVIS"
        case KOTLINTOKEN.SAFENAV => "SAFENAV"
        case KOTLINTOKEN.ELLIPSIS => "ELLIPSIS"
        case KOTLINTOKEN.DOUBLE_COLON => "DOUBLE_COLON"
        case KOTLINTOKEN.ARROW => "ARROW"
        case KOTLINTOKEN.AT => "AT"
        case KOTLINTOKEN.DOTMULT => "DOTMULT"
        case KOTLINTOKEN.DOTDOT => "DOTDOT"
        case KOTLINTOKEN.DOLLAR => "DOLLAR"
        case KOTLINTOKEN.NOTEQUAL => "NOTEQUAL"
        case KOTLINTOKEN.DOUBLENOT => "DOUBLENOT"
        case KOTLINTOKEN.SHEBANG => "SHEBANG"
        case KOTLINTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case KOTLINTOKEN.ANNOTATION => "ANNOTATION"
        case KOTLINTOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case KOTLINTOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case KOTLINTOKEN.LINE_COMMENT => "LINE_COMMENT"
        case KOTLINTOKEN.BLOCK_COMMENT => "BLOCK_COMMENT"
        case KOTLINTOKEN.FUNCTION => "FUNCTION"
        case KOTLINTOKEN.IDENTIFIER => "IDENTIFIER"
        case KOTLINTOKEN.SIMPLE_IDENTIFIER => "SIMPLE_IDENTIFIER"
        case KOTLINTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}