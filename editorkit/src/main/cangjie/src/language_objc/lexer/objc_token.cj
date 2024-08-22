/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objc.lexer

public enum OBJCTOKEN {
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
    | IMPORT
    | OTHER_KEY
    

    | NULL
    | TRUE
    | FALSE

    // int char
    | PRIMITIVE_TYPE
    // div_t ldiv_t wchar_t ...
    | TYPE_IDENTIFIER

    | FUNCTION
    // | TRIGRAPH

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

    | PREPROCESSOR

    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    // platfrom version 2_0 color such as: red
    | PLATFORM_VERSION

    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

}

public func printObjCTOKEN(objcToken: OBJCTOKEN) {
    match (objcToken) {
        case OBJCTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case OBJCTOKEN.TYPEDEF => "TYPEDEF"
        case OBJCTOKEN.EXTERN => "EXTERN"
        case OBJCTOKEN.STATIC => "STATIC"
        case OBJCTOKEN.AUTO => "AUTO"
        case OBJCTOKEN.REGISTER => "REGISTER"
        case OBJCTOKEN.CONST => "CONST"
        case OBJCTOKEN.VOLATILE => "VOLATILE"
        case OBJCTOKEN.RESTRICT => "RESTRICT"
        case OBJCTOKEN.ENUM => "ENUM"
        case OBJCTOKEN.STRUCT => "STRUCT"
        case OBJCTOKEN.UNION => "UNION"
        case OBJCTOKEN.IF => "IF"
        case OBJCTOKEN.ELSE => "ELSE"
        case OBJCTOKEN.SWITCH => "SWITCH"
        case OBJCTOKEN.CASE => "CASE"
        case OBJCTOKEN.DEFAULT => "DEFAULT"
        case OBJCTOKEN.WHILE => "WHILE"
        case OBJCTOKEN.DO => "DO"
        case OBJCTOKEN.FOR => "FOR"
        case OBJCTOKEN.RETURN => "RETURN"
        case OBJCTOKEN.BREAK => "BREAK"
        case OBJCTOKEN.CONTINUE => "CONTINUE"
        case OBJCTOKEN.GOTO => "GOTO"
        case OBJCTOKEN.SIZEOF => "SIZEOF"
        case OBJCTOKEN.OPTIONAL => "OPTIONAL"
        case OBJCTOKEN.REQUIRED => "REQUIRED"
        case OBJCTOKEN.TRY => "TRY"
        case OBJCTOKEN.CATCH => "CATCH"
        case OBJCTOKEN.FINALLY => "FINALLY"
        case OBJCTOKEN.THROW => "THROW"
        case OBJCTOKEN.AUTORELEASEPOOL => "AUTORELEASEPOOL"
        case OBJCTOKEN.SYNCCHRONIZED => "SYNCCHRONIZED"
        case OBJCTOKEN.IMPORT => "IMPORT"
        case OBJCTOKEN.OTHER_KEY => "OTHER_KEY"
        case OBJCTOKEN.NULL => "NULL"
        case OBJCTOKEN.TRUE => "TRUE"
        case OBJCTOKEN.FALSE => "FALSE"
        case OBJCTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case OBJCTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case OBJCTOKEN.FUNCTION => "FUNCTION"
        case OBJCTOKEN.NOT => "NOT"
        case OBJCTOKEN.TILDA => "TILDA"
        case OBJCTOKEN.MINUS => "MINUS"
        case OBJCTOKEN.PLUS => "PLUS"
        case OBJCTOKEN.MULT => "MULT"
        case OBJCTOKEN.DIV => "DIV"
        case OBJCTOKEN.MOD => "MOD"
        case OBJCTOKEN.OROR => "OROR"
        case OBJCTOKEN.ANDAND => "ANDAND"
        case OBJCTOKEN.OR => "OR"
        case OBJCTOKEN.XOR => "XOR"
        case OBJCTOKEN.AND => "AND"
        case OBJCTOKEN.EQEQ => "EQEQ"
        case OBJCTOKEN.NOTEQ => "NOTEQ"
        case OBJCTOKEN.GT => "GT"
        case OBJCTOKEN.GTEQ => "GTEQ"
        case OBJCTOKEN.LTEQ => "LTEQ"
        case OBJCTOKEN.LT => "LT"
        case OBJCTOKEN.LTLT => "LTLT"
        case OBJCTOKEN.GTGT => "GTGT"
        case OBJCTOKEN.SEMICOLON => "SEMICOLON"
        case OBJCTOKEN.LBRACE => "LBRACE"
        case OBJCTOKEN.RBRACE => "RBRACE"
        case OBJCTOKEN.LBRACK => "LBRACK"
        case OBJCTOKEN.RBRACK => "RBRACK"
        case OBJCTOKEN.EQ => "EQ"
        case OBJCTOKEN.MULTEQ => "MULTEQ"
        case OBJCTOKEN.DIVEQ => "DIVEQ"
        case OBJCTOKEN.MODEQ => "MODEQ"
        case OBJCTOKEN.PLUSEQ => "PLUSEQ"
        case OBJCTOKEN.MINUSEQ => "MINUSEQ"
        case OBJCTOKEN.LTLTEQ => "LTLTEQ"
        case OBJCTOKEN.GTGTEQ => "GTGTEQ"
        case OBJCTOKEN.ANDEQ => "ANDEQ"
        case OBJCTOKEN.XOREQ => "XOREQ"
        case OBJCTOKEN.OREQ => "OREQ"
        case OBJCTOKEN.MINUSMINUS => "MINUSMINUS"
        case OBJCTOKEN.PLUSPLUS => "PLUSPLUS"
        case OBJCTOKEN.LPAREN => "LPAREN"
        case OBJCTOKEN.RPAREN => "RPAREN"
        case OBJCTOKEN.DOT => "DOT"
        case OBJCTOKEN.COLON => "COLON"
        case OBJCTOKEN.ARROW => "ARROW"
        case OBJCTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case OBJCTOKEN.COMMA => "COMMA"
        case OBJCTOKEN.AT => "AT"
        case OBJCTOKEN.PREPROCESSOR => "PREPROCESSOR"
        case OBJCTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case OBJCTOKEN.COMMENT => "COMMENT"
        case OBJCTOKEN.PLATFORM_VERSION => "PLATFORM_VERSION"
        case OBJCTOKEN.IDENTIFIER => "IDENTIFIER"
        case OBJCTOKEN.WHITESPACE => "WHITESPACE"
        case OBJCTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}