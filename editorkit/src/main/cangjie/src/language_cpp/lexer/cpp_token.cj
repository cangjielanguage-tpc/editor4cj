/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cpp.lexer

public enum CPPTOKEN {
    | NUMBER_LITERAL

    | AUTO
    | BREAK
    | CASE
    | CATCH
    | CLASS
    | CONST
    | CONST_CAST
    | CONTINUE
    | DEFAULT
    | DELETE
    | DO
    | DYNAMIC_CAST
    | ELSE
    | ENUM
    | EXPLICIT
    | EXTERN
    | FOR
    | FRIEND
    | GOTO
    | IF
    | INLINE
    | MUTABLE
    | NAMESPACE
    | NEW
    | OPERATOR
    | PRIVATE
    | PROTECTED
    | PUBLIC
    | REGISTER
    | REINTERPRET_CAST
    | SIZEOF
    | STATIC
    | STATIC_CAST
    | STRUCT
    | SWITCH
    | TEMPLATE
    | THIS
    | THROW
    | TRY
    | TYPEDEF
    | TYPEID
    | TYPENAME
    | UNION
    | USING
    | VIRTUAL
    | VOLATILE
    | WHILE
    | RETURN
    | RESTRICT
    | OPERATOR_KEYWORD
    | THREAD_LOCAL
    | NOEXCEPT
    | CONSTEXPR
    | CONSTINIT
    | CONSTEVAL
    | CONCEPT
    | CO_RETURN
    | CO_YIELD
    | CO_AWAIT
    | REQUIES
    | OVERRIDE
    | FINAL
    | STATIC_ASSERT
    | ASM
    | ALIGNAS
    | ALIGNOF
    | NORETURN
    | COMPL
    | EXTERNAL_KEYWORD

    | NULL
    | TRUE
    | FALSE

    | LONG
    | SHORT
    | SIGNED
    | UNSIGNED
    | PRIMITIVE_TYPE
    | TYPE_IDENTIFIER

    | FUNCTION

    | TRIGRAPH
    | EQ
    | PLUS
    | MINUS
    | MULT
    | DIV
    | MOD
    | TILDA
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
    | ANDEQ
    | OREQ
    | XOREQ
    | GTEQ
    | LTEQ
    | NOTEQ
    | GTGTEQ
    | LTLTEQ
    | XOR
    | AND
    | ANDAND
    | OR
    | OROR
    | QUEST
    | COLON
    | NOT
    | PLUSPLUS
    | MINUSMINUS
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | LBRACK_LBRACK
    | RBRACK_RBRACK
    | DOT_DOT_DOT
    | COLON_COLON
    | THREE_COMPARION
    | DOT_MULTI
    | ARROW
    | ARROW_MULTI
    | LRPAREN
    | LRBRACK

    | __DATE__
    | __TIME__
    | __FILE__
    | __LINE__
    | __STDC__
    | PREPROCESSOR

    | QUOTED_STRING

    | COMMENT

    | COMMA
    | DOT
    | SEMICOLON
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
}


public func printCppTOKEN(cppToken: CPPTOKEN): String {
    match (cppToken) {
        case CPPTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case CPPTOKEN.AUTO => "AUTO"
        case CPPTOKEN.BREAK => "BREAK"
        case CPPTOKEN.CASE => "CASE"
        case CPPTOKEN.CATCH => "CATCH"
        case CPPTOKEN.CLASS => "CLASS"
        case CPPTOKEN.CONST => "CONST"
        case CPPTOKEN.CONST_CAST => "CONST_CAST"
        case CPPTOKEN.CONTINUE => "CONTINUE"
        case CPPTOKEN.DEFAULT => "DEFAULT"
        case CPPTOKEN.DELETE => "DELETE"
        case CPPTOKEN.DO => "DO"
        case CPPTOKEN.DYNAMIC_CAST => "DYNAMIC_CAST"
        case CPPTOKEN.ELSE => "ELSE"
        case CPPTOKEN.ENUM => "ENUM"
        case CPPTOKEN.EXPLICIT => "EXPLICIT"
        case CPPTOKEN.EXTERN => "EXTERN"
        case CPPTOKEN.FOR => "FOR"
        case CPPTOKEN.FRIEND => "FRIEND"
        case CPPTOKEN.GOTO => "GOTO"
        case CPPTOKEN.IF => "IF"
        case CPPTOKEN.INLINE => "INLINE"
        case CPPTOKEN.MUTABLE => "MUTABLE"
        case CPPTOKEN.NAMESPACE => "NAMESPACE"
        case CPPTOKEN.NEW => "NEW"
        case CPPTOKEN.OPERATOR => "OPERATOR"
        case CPPTOKEN.PRIVATE => "PRIVATE"
        case CPPTOKEN.PROTECTED => "PROTECTED"
        case CPPTOKEN.PUBLIC => "PUBLIC"
        case CPPTOKEN.REGISTER => "REGISTER"
        case CPPTOKEN.REINTERPRET_CAST => "REINTERPRET_CAST"
        case CPPTOKEN.SIZEOF => "SIZEOF"
        case CPPTOKEN.STATIC => "STATIC"
        case CPPTOKEN.STATIC_CAST => "STATIC_CAST"
        case CPPTOKEN.STRUCT => "STRUCT"
        case CPPTOKEN.SWITCH => "SWITCH"
        case CPPTOKEN.TEMPLATE => "TEMPLATE"
        case CPPTOKEN.THIS => "THIS"
        case CPPTOKEN.THROW => "THROW"
        case CPPTOKEN.TRY => "TRY"
        case CPPTOKEN.TYPEDEF => "TYPEDEF"
        case CPPTOKEN.TYPEID => "TYPEID"
        case CPPTOKEN.TYPENAME => "TYPENAME"
        case CPPTOKEN.UNION => "UNION"
        case CPPTOKEN.USING => "USING"
        case CPPTOKEN.VIRTUAL => "VIRTUAL"
        case CPPTOKEN.VOLATILE => "VOLATILE"
        case CPPTOKEN.WHILE => "WHILE"
        case CPPTOKEN.RETURN => "RETURN"
        case CPPTOKEN.RESTRICT => "RESTRICT"
        case CPPTOKEN.NULL => "NULL"
        case CPPTOKEN.TRUE => "TRUE"
        case CPPTOKEN.FALSE => "FALSE"
        case CPPTOKEN.LONG => "LONG"
        case CPPTOKEN.SHORT => "SHORT"
        case CPPTOKEN.SIGNED => "SIGNED"
        case CPPTOKEN.UNSIGNED => "UNSIGNED"
        case CPPTOKEN.PRIMITIVE_TYPE => "PRIMITIVE_TYPE"
        case CPPTOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case CPPTOKEN.OPERATOR_KEYWORD => "OPERATOR_KEYWORD"
        case CPPTOKEN.THREAD_LOCAL => "THREAD_LOCAL"
        case CPPTOKEN.NOEXCEPT => "NOEXCEPT"
        case CPPTOKEN.CONSTEXPR => "CONSTEXPR"
        case CPPTOKEN.CONSTINIT => "CONSTINIT"
        case CPPTOKEN.CONSTEVAL => "CONSTEVAL"
        case CPPTOKEN.CONCEPT => "CONCEPT"
        case CPPTOKEN.CO_RETURN => "CO_RETURN"
        case CPPTOKEN.CO_YIELD => "CO_YIELD"
        case CPPTOKEN.CO_AWAIT => "CO_AWAIT"
        case CPPTOKEN.REQUIES => "REQUIES"
        case CPPTOKEN.OVERRIDE => "OVERRIDE"
        case CPPTOKEN.FINAL => "FINAL"
        case CPPTOKEN.STATIC_ASSERT => "STATIC_ASSERT"
        case CPPTOKEN.ASM => "ASM"
        case CPPTOKEN.ALIGNAS => "ALIGNAS"
        case CPPTOKEN.ALIGNOF => "ALIGNOF"
        case CPPTOKEN.NORETURN => "NORETURN"
        case CPPTOKEN.COMPL => "COMPL"
        case CPPTOKEN.EXTERNAL_KEYWORD => "EXTERNAL_KEYWORD"
        case CPPTOKEN.FUNCTION => "FUNCTION"
        case CPPTOKEN.TRIGRAPH => "TRIGRAPH"
        case CPPTOKEN.EQ => "EQ"
        case CPPTOKEN.PLUS => "PLUS"
        case CPPTOKEN.MINUS => "MINUS"
        case CPPTOKEN.MULT => "MULT"
        case CPPTOKEN.DIV => "DIV"
        case CPPTOKEN.MOD => "MOD"
        case CPPTOKEN.TILDA => "TILDA"
        case CPPTOKEN.LT => "LT"
        case CPPTOKEN.GT => "GT"
        case CPPTOKEN.LTLT => "LTLT"
        case CPPTOKEN.GTGT => "GTGT"
        case CPPTOKEN.EQEQ => "EQEQ"
        case CPPTOKEN.PLUSEQ => "PLUSEQ"
        case CPPTOKEN.MINUSEQ => "MINUSEQ"
        case CPPTOKEN.MULTEQ => "MULTEQ"
        case CPPTOKEN.DIVEQ => "DIVEQ"
        case CPPTOKEN.MODEQ => "MODEQ"
        case CPPTOKEN.ANDEQ => "ANDEQ"
        case CPPTOKEN.OREQ => "OREQ"
        case CPPTOKEN.XOREQ => "XOREQ"
        case CPPTOKEN.GTEQ => "GTEQ"
        case CPPTOKEN.LTEQ => "LTEQ"
        case CPPTOKEN.NOTEQ => "NOTEQ"
        case CPPTOKEN.GTGTEQ => "GTGTEQ"
        case CPPTOKEN.LTLTEQ => "LTLTEQ"
        case CPPTOKEN.XOR => "XOR"
        case CPPTOKEN.AND => "AND"
        case CPPTOKEN.ANDAND => "ANDAND"
        case CPPTOKEN.OR => "OR"
        case CPPTOKEN.OROR => "OROR"
        case CPPTOKEN.QUEST => "QUEST"
        case CPPTOKEN.COLON => "COLON"
        case CPPTOKEN.COMMA => "COMMA"
        case CPPTOKEN.NOT => "NOT"
        case CPPTOKEN.PLUSPLUS => "PLUSPLUS"
        case CPPTOKEN.MINUSMINUS => "MINUSMINUS"
        case CPPTOKEN.DOT => "DOT"
        case CPPTOKEN.SEMICOLON => "SEMICOLON"
        case CPPTOKEN.LPAREN => "LPAREN"
        case CPPTOKEN.RPAREN => "RPAREN"
        case CPPTOKEN.LBRACE => "LBRACE"
        case CPPTOKEN.RBRACE => "RBRACE"
        case CPPTOKEN.LBRACK => "LBRACK"
        case CPPTOKEN.RBRACK => "RBRACK"
        case CPPTOKEN.LBRACK_LBRACK => "LBRACK_LBRACK"
        case CPPTOKEN.RBRACK_RBRACK => "RBRACK_RBRACK"
        case CPPTOKEN.DOT_DOT_DOT => "DOT_DOT_DOT"
        case CPPTOKEN.COLON_COLON => "COLON_COLON"
        case CPPTOKEN.THREE_COMPARION => "THREE_COMPARION"
        case CPPTOKEN.DOT_MULTI => "DOT_MULTI"
        case CPPTOKEN.ARROW => "ARROW"
        case CPPTOKEN.ARROW_MULTI => "ARROW_MULTI"
        case CPPTOKEN.LRPAREN => "LRPAREN"
        case CPPTOKEN.LRBRACK => "LRBRACK"
        case CPPTOKEN.__DATE__ => "__DATE__"
        case CPPTOKEN.__TIME__ => "__TIME__"
        case CPPTOKEN.__FILE__ => "__FILE__"
        case CPPTOKEN.__LINE__ => "__LINE__"
        case CPPTOKEN.__STDC__ => "__STDC__"
        case CPPTOKEN.PREPROCESSOR => "PREPROCESSOR"
        case CPPTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case CPPTOKEN.COMMENT => "COMMENT"
        case CPPTOKEN.IDENTIFIER => "IDENTIFIER"
        case CPPTOKEN.WHITESPACE => "WHITESPACE"
        case CPPTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}
