/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_php.lexer

public enum PHPTOKEN {
    // INTEGER_LITERAL, FLOAT_LITERAL, DOUBLE_LITERAL,
    | NUMBER_LITERAL

    | VARIABLE_NAME

    // Keyword
    | PHP_TAG
    | ABSTRACT
    | AS
    | BREAK
    | CALLABLE
    | CASE
    | CATCH
    | CONST
    | CLASS
    | CLONE
    | CONTINUE
    | DEBUGGER
    | DEFAULT
    | DELETE
    | DO
    | EACH
    | ELSE
    | ELSEIF
    | ENUM
    | EXPORT
    | EXTENDS
    | FINAL
    | FINALLY
    | FN
    | FOR
    | FOREACH
    | FUNCTION
    | GOTO
    | GLOBAL
    | IF
    | IMPLEMENTS
    | IMPORT
    | IN
    | INCLUDE
    | INCLUDE_ONCE
    | INSTANCEOF
    | INSTEADOF
    | INTERFACE
    | LET
    | NAMESPACE
    | NATIVE
    | NEW
    | PACKAGE
    | PARENT
    | PRIVATE
    | PROTECTED
    | PUBLIC
    | READONLY
    | REQUIRE
    | REQUIRE_ONCE
    | RETURN
    | SELF
    | STATIC
    | SUPER
    | SWITCH
    | SYNCHRONIZED
    | THIS
    | THROW
    | THROWS
    | TYPEOF
    | TRAIT
    | TRANSIENT
    | TRY
    | VAR
    | VOID
    | VOLATILE
    | WHILE
    | WITH

    // Type
    | BOOLEAN
    | BYTE
    | CHAR
    | DOUBLE
    | FLOAT
    | INT
    | LONG
    | SHORT
    | STRING
    | MIXED

    // LANG_CONST
    | TRUE
    | FALSE
    | NULL
    | NAN
    | INFINITY

    // METHOD
    | ARRAY
    | DIE
    | ECHO
    | EMPTY
    | ESCAPE
    | EVAL
    | EXIT
    | LIST
    | PARSEINT
    | PARSEFLOAT
    | PRINT
    | UNESCAPE
    | UNSET
    | ISSET
    | ISNAN
    | ISFINITE
    | METHOD

    // operator
    | PLUS
    | MINUS
    | LTEQ
    | XOR
    | PLUSPLUS
    | LT
    | MULT
    | GTEQ
    | MOD
    | MINUSMINUS
    | GT
    | DIV
    | NOTEQ
    | QUEST
    | GTGT
    | NOT
    | AND
    | EQEQ
    | COLON
    | TILDA
    | OROR
    | ANDAND
    | GTGTGT
    | EQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | OREQ
    | ANDEQ
    | XOREQ
    | PLUSEQ
    | MODEQ
    | LTLTEQ
    | GTGTEQ
    | GTGTGTEQ
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | ARROW
    | AT

    // STRING
    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    // COMMENT
    | COMMENT

    // continue
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
    | SEMICOLON
    | COMMA
    | DOT

    // break
    | EOF
}

//public func printCTOKEN(cToken: CTOKEN) {
//    match (cToken) {
//        case CTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
//        case CTOKEN.AUTO => "AUTO"
//        case CTOKEN.BREAK => "BREAK"
//        case CTOKEN.CASE => "CASE"
//        case CTOKEN.CONST => "CONST"
//        case CTOKEN.CONTINUE => "CONTINUE"
//        case CTOKEN.DEFAULT => "DEFAULT"
//        case CTOKEN.DO => "DO"
//        case CTOKEN.ELSE => "ELSE"
//        case CTOKEN.ENUM => "ENUM"
//        case CTOKEN.EXTERN => "EXTERN"
//        case CTOKEN.FOR => "FOR"
//        case CTOKEN.GOTO => "GOTO"
//        case CTOKEN.IF => "IF"
//        case CTOKEN.REGISTER => "REGISTER"
//        case CTOKEN.SIZEOF => "SIZEOF"
//        case CTOKEN.STATIC => "STATIC"
//        case CTOKEN.STRUCT => "STRUCT"
//        case CTOKEN.SWITCH => "SWITCH"
//        case CTOKEN.TYPEDEF => "TYPEDEF"
//        case CTOKEN.UNION => "UNION"
//        case CTOKEN.VOLATILE => "VOLATILE"
//        case CTOKEN.WHILE => "WHILE"
//        case CTOKEN.RETURN => "RETURN"
//        case CTOKEN.RESTRICT => "RESTRICT"
//        case CTOKEN.ASM => "ASM"
//        case CTOKEN.NULL => "NULL"
//        case CTOKEN.TRUE => "TRUE"
//        case CTOKEN.FALSE => "FALSE"
//        case CTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
//        case CTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
//        case CTOKEN.LONG => "LONG"
//        case CTOKEN.SHORT => "SHORT"
//        case CTOKEN.SIGNED => "SIGNED"
//        case CTOKEN.UNSIGNED => "UNSIGNED"
//        case CTOKEN.FUNCTION => "FUNCTION"
//        case CTOKEN.TRIGRAPH => "TRIGRAPH"
//        case CTOKEN.EQ => "EQ"
//        case CTOKEN.PLUS => "PLUS"
//        case CTOKEN.MINUS => "MINUS"
//        case CTOKEN.MULT => "MULT"
//        case CTOKEN.DIV => "DIV"
//        case CTOKEN.MOD => "MOD"
//        case CTOKEN.TILDA => "TILDA"
//        case CTOKEN.LT => "LT"
//        case CTOKEN.GT => "GT"
//        case CTOKEN.LTLT => "LTLT"
//        case CTOKEN.GTGT => "GTGT"
//        case CTOKEN.EQEQ => "EQEQ"
//        case CTOKEN.PLUSEQ => "PLUSEQ"
//        case CTOKEN.MINUSEQ => "MINUSEQ"
//        case CTOKEN.MULTEQ => "MULTEQ"
//        case CTOKEN.DIVEQ => "DIVEQ"
//        case CTOKEN.MODEQ => "MODEQ"
//        case CTOKEN.ANDEQ => "ANDEQ"
//        case CTOKEN.OREQ => "OREQ"
//        case CTOKEN.XOREQ => "XOREQ"
//        case CTOKEN.GTEQ => "GTEQ"
//        case CTOKEN.LTEQ => "LTEQ"
//        case CTOKEN.NOTEQ => "NOTEQ"
//        case CTOKEN.GTGTEQ => "GTGTEQ"
//        case CTOKEN.LTLTEQ => "LTLTEQ"
//        case CTOKEN.XOR => "XOR"
//        case CTOKEN.AND => "AND"
//        case CTOKEN.ANDAND => "ANDAND"
//        case CTOKEN.OR => "OR"
//        case CTOKEN.OROR => "OROR"
//        case CTOKEN.QUEST => "QUEST"
//        case CTOKEN.COLON => "COLON"
//        case CTOKEN.COMMA => "COMMA"
//        case CTOKEN.NOT => "NOT"
//        case CTOKEN.PLUSPLUS => "PLUSPLUS"
//        case CTOKEN.MINUSMINUS => "MINUSMINUS"
//        case CTOKEN.DOT => "DOT"
//        case CTOKEN.SEMICOLON => "SEMICOLON"
//        case CTOKEN.LPAREN => "LPAREN"
//        case CTOKEN.RPAREN => "RPAREN"
//        case CTOKEN.LBRACE => "LBRACE"
//        case CTOKEN.RBRACE => "RBRACE"
//        case CTOKEN.LBRACK => "LBRACK"
//        case CTOKEN.RBRACK => "RBRACK"
//        case CTOKEN.LBRACK_LBRACK => "LBRACK_LBRACK"
//        case CTOKEN.RBRACK_RBRACK => "RBRACK_RBRACK"
//        case CTOKEN.__DATE__ => "__DATE__"
//        case CTOKEN.__TIME__ => "__TIME__"
//        case CTOKEN.__FILE__ => "__FILE__"
//        case CTOKEN.__LINE__ => "__LINE__"
//        case CTOKEN.__STDC__ => "__STDC__"
//        case CTOKEN.PREPROCESSOR => "PREPROCESSOR"
//        case CTOKEN.QUOTED_STRING => "QUOTED_STRING"
//        case CTOKEN.COMMENT => "COMMENT"
//        case CTOKEN.IDENTIFIER => "IDENTIFIER"
//        case CTOKEN.WHITESPACE => "WHITESPACE"
//        case CTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
//        case CTOKEN.EOF => "EOF"
//        case CTOKEN.NONE => "NONE"
//    }
//}