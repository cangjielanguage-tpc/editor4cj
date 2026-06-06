/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp.lexer

public enum OBJCPPTOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | TYPEDEF
    | EXTERN
    | STATIC
    | AUTO
    | REGISTER
    | CONST
    | VOLATILE
    | RESTRICT
    | ENUM
    | STRUCT
    | UNION
    | IF
    | ELSE
    | SWITCH
    | CASE
    | DEFAULT
    | WHILE
    | DO
    | FOR
    | RETURN
    | BREAK
    | CONTINUE
    | GOTO
    | SIZEOF
    | OPTIONAL
    | REQUIRED
    | TRY
    | CATCH
    | FINALLY
    | THROW
    | AUTORELEASEPOOL
    | SYNCCHRONIZED
    | NEW
    | DELETE
    | USING
    | PROGRAMA
    | OTHER_KEY

    | NULL
    | TRUE
    | FALSE

    // int char
    | PRIMITIVE_TYPE
    // div_t ldiv_t wchar_t ...
    | TYPE_IDENTIFIER

    | FUNCTION

    | NOT
    | TILDA
    | MINUS
    | PLUS
    | MULT
    | DIV
    | MOD
    | OROR
    | ANDAND
    | OR
    | XOR
    | AND
    | EQEQ
    | NOTEQ
    | GT
    | GTEQ
    | LTEQ
    | LT
    | LTLT
    | GTGT
    | SEMICOLON
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | EQ
    | MULTEQ
    | DIVEQ
    | MODEQ
    | PLUSEQ
    | MINUSEQ
    | LTLTEQ
    | GTGTEQ
    | ANDEQ
    | XOREQ
    | OREQ
    | MINUSMINUS
    | PLUSPLUS
    | LPAREN
    | RPAREN
    | DOT
    | COLON
    | ARROW
    | DOT_DOT_DOT
    | COMMA
    | AT
    | DOT_MULT
    | ARROW_MULT
    | LPAREN_RPAREN
    | LBRACK_RBRACK
    | COLON_COLON
    | LBRACK_LBRACK
    | RBRACK_RBRACK
    | SOR
    | SAND
    | SBITOR
    | SXOR
    | SBITAND
    | SNOT_EQ
    | SAND_EQ
    | SOR_EQ
    | SXOR_EQ
    | SNOT
    | THREE_WAY_COMPARE

    | PREPROCESSOR

    // platfrom version 2_0 color such as: red
    | PLATFORM_VERSION

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printObjCppTOKEN(objcppToken: OBJCPPTOKEN) {
    match (objcppToken) {
        case OBJCPPTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case OBJCPPTOKEN.TYPEDEF => "TYPEDEF"
        case OBJCPPTOKEN.EXTERN => "EXTERN"
        case OBJCPPTOKEN.STATIC => "STATIC"
        case OBJCPPTOKEN.AUTO => "AUTO"
        case OBJCPPTOKEN.REGISTER => "REGISTER"
        case OBJCPPTOKEN.CONST => "CONST"
        case OBJCPPTOKEN.VOLATILE => "VOLATILE"
        case OBJCPPTOKEN.RESTRICT => "RESTRICT"
        case OBJCPPTOKEN.ENUM => "ENUM"
        case OBJCPPTOKEN.STRUCT => "STRUCT"
        case OBJCPPTOKEN.UNION => "UNION"
        case OBJCPPTOKEN.IF => "IF"
        case OBJCPPTOKEN.ELSE => "ELSE"
        case OBJCPPTOKEN.SWITCH => "SWITCH"
        case OBJCPPTOKEN.CASE => "CASE"
        case OBJCPPTOKEN.DEFAULT => "DEFAULT"
        case OBJCPPTOKEN.WHILE => "WHILE"
        case OBJCPPTOKEN.DO => "DO"
        case OBJCPPTOKEN.FOR => "FOR"
        case OBJCPPTOKEN.RETURN => "RETURN"
        case OBJCPPTOKEN.BREAK => "BREAK"
        case OBJCPPTOKEN.CONTINUE => "CONTINUE"
        case OBJCPPTOKEN.GOTO => "GOTO"
        case OBJCPPTOKEN.SIZEOF => "SIZEOF"
        case OBJCPPTOKEN.OPTIONAL => "OPTIONAL"
        case OBJCPPTOKEN.REQUIRED => "REQUIRED"
        case OBJCPPTOKEN.TRY => "TRY"
        case OBJCPPTOKEN.CATCH => "CATCH"
        case OBJCPPTOKEN.FINALLY => "FINALLY"
        case OBJCPPTOKEN.THROW => "THROW"
        case OBJCPPTOKEN.AUTORELEASEPOOL => "AUTORELEASEPOOL"
        case OBJCPPTOKEN.SYNCCHRONIZED => "SYNCCHRONIZED"
        case OBJCPPTOKEN.NEW => "NEW"
        case OBJCPPTOKEN.DELETE => "DELETE"
        case OBJCPPTOKEN.USING => "USING"
        case OBJCPPTOKEN.PROGRAMA => "PROGRAMA"
        case OBJCPPTOKEN.OTHER_KEY => "OTHER_KEY"
        case OBJCPPTOKEN.SOR => "SOR"
        case OBJCPPTOKEN.SAND => "SAND"
        case OBJCPPTOKEN.SBITOR => "SBITOR"
        case OBJCPPTOKEN.SXOR => "SXOR"
        case OBJCPPTOKEN.SBITAND => "SBITAND"
        case OBJCPPTOKEN.SNOT_EQ => "SNOT_EQ"
        case OBJCPPTOKEN.SAND_EQ => "SAND_EQ"
        case OBJCPPTOKEN.SOR_EQ => "SOR_EQ"
        case OBJCPPTOKEN.SXOR_EQ => "SXOR_EQ"
        case OBJCPPTOKEN.SNOT => "SNOT"
        case OBJCPPTOKEN.THREE_WAY_COMPARE => "THREE_WAY_COMPARE"
        case OBJCPPTOKEN.NULL => "NULL"
        case OBJCPPTOKEN.TRUE => "TRUE"
        case OBJCPPTOKEN.FALSE => "FALSE"
        case OBJCPPTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case OBJCPPTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case OBJCPPTOKEN.FUNCTION => "FUNCTION"
        case OBJCPPTOKEN.NOT => "NOT"
        case OBJCPPTOKEN.TILDA => "TILDA"
        case OBJCPPTOKEN.MINUS => "MINUS"
        case OBJCPPTOKEN.PLUS => "PLUS"
        case OBJCPPTOKEN.MULT => "MULT"
        case OBJCPPTOKEN.DIV => "DIV"
        case OBJCPPTOKEN.MOD => "MOD"
        case OBJCPPTOKEN.OROR => "OROR"
        case OBJCPPTOKEN.ANDAND => "ANDAND"
        case OBJCPPTOKEN.OR => "OR"
        case OBJCPPTOKEN.XOR => "XOR"
        case OBJCPPTOKEN.AND => "AND"
        case OBJCPPTOKEN.EQEQ => "EQEQ"
        case OBJCPPTOKEN.NOTEQ => "NOTEQ"
        case OBJCPPTOKEN.GT => "GT"
        case OBJCPPTOKEN.GTEQ => "GTEQ"
        case OBJCPPTOKEN.LTEQ => "LTEQ"
        case OBJCPPTOKEN.LT => "LT"
        case OBJCPPTOKEN.LTLT => "LTLT"
        case OBJCPPTOKEN.GTGT => "GTGT"
        case OBJCPPTOKEN.SEMICOLON => "SEMICOLON"
        case OBJCPPTOKEN.LBRACE => "LBRACE"
        case OBJCPPTOKEN.RBRACE => "RBRACE"
        case OBJCPPTOKEN.LBRACK => "LBRACK"
        case OBJCPPTOKEN.RBRACK => "RBRACK"
        case OBJCPPTOKEN.EQ => "EQ"
        case OBJCPPTOKEN.MULTEQ => "MULTEQ"
        case OBJCPPTOKEN.DIVEQ => "DIVEQ"
        case OBJCPPTOKEN.MODEQ => "MODEQ"
        case OBJCPPTOKEN.PLUSEQ => "PLUSEQ"
        case OBJCPPTOKEN.MINUSEQ => "MINUSEQ"
        case OBJCPPTOKEN.LTLTEQ => "LTLTEQ"
        case OBJCPPTOKEN.GTGTEQ => "GTGTEQ"
        case OBJCPPTOKEN.ANDEQ => "ANDEQ"
        case OBJCPPTOKEN.XOREQ => "XOREQ"
        case OBJCPPTOKEN.OREQ => "OREQ"
        case OBJCPPTOKEN.MINUSMINUS => "MINUSMINUS"
        case OBJCPPTOKEN.PLUSPLUS => "PLUSPLUS"
        case OBJCPPTOKEN.LPAREN => "LPAREN"
        case OBJCPPTOKEN.RPAREN => "RPAREN"
        case OBJCPPTOKEN.DOT => "DOT"
        case OBJCPPTOKEN.COLON => "COLON"
        case OBJCPPTOKEN.ARROW => "ARROW"
        case OBJCPPTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case OBJCPPTOKEN.COMMA => "COMMA"
        case OBJCPPTOKEN.AT => "AT"
        case OBJCPPTOKEN.DOT_MULT => "DOT_MULT"
        case OBJCPPTOKEN.ARROW_MULT => "ARROW_MULT"
        case OBJCPPTOKEN.LPAREN_RPAREN => "LPAREN_RPAREN"
        case OBJCPPTOKEN.LBRACK_RBRACK => "LBRACK_RBRACK"
        case OBJCPPTOKEN.COLON_COLON => "COLON_COLON"
        case OBJCPPTOKEN.LBRACK_LBRACK => "LBRACK_LBRACK"
        case OBJCPPTOKEN.RBRACK_RBRACK => "RBRACK_RBRACK"
        case OBJCPPTOKEN.PREPROCESSOR => "PREPROCESSOR"
        case OBJCPPTOKEN.PLATFORM_VERSION => "PLATFORM_VERSION"
        case OBJCPPTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case OBJCPPTOKEN.COMMENT => "COMMENT"
        case OBJCPPTOKEN.IDENTIFIER => "IDENTIFIER"
        case OBJCPPTOKEN.WHITESPACE => "WHITESPACE"
        case OBJCPPTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}