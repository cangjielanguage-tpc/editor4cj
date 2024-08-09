/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_lua.lexer

public enum LUATOKEN {
    | NUMBER

    | BREAK
    | DO
    | ELSE
    | ELSEIF
    | END
    | FOR
    | FUNCTION
    | GOTO
    | IF
    | IN
    | LOCAL
    | NIL
    | REPEAT
    | RETURN
    | THEN
    | UNTIL
    | WHILE
    | AND
    | OR
    | NOT
    | METHOD

    | TRUE
    | FALSE

    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK

    | LT
    | GT
    | LTEQ
    | GTEQ
    | EQEQ
    | TILDEEQ
    | CONCAT
    | EQ
    | NOT_OPERATOR
    | TILDE
    | COLON
    | PLUS
    | MINUS
    | MULT
    | DIV
    | OR_OPERATOR
    | XOR
    | MOD
    | QUEST
    | QUOTED

    | QUOTED_STRING

    | COMMENT

    | SEMICOLON
    | COMMA
    | DOT
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER

    | EOF
}

public func printLuaTOKEN(luaToken: LUATOKEN) {
    match (luaToken) {
        case LUATOKEN.NUMBER => "NUMBER"
        case LUATOKEN.BREAK => "BREAK"
        case LUATOKEN.DO => "DO"
        case LUATOKEN.ELSE => "ELSE"
        case LUATOKEN.ELSEIF => "ELSEIF"
        case LUATOKEN.END => "END"
        case LUATOKEN.FOR => "FOR"
        case LUATOKEN.FUNCTION => "FUNCTION"
        case LUATOKEN.GOTO => "GOTO"
        case LUATOKEN.IF => "IF"
        case LUATOKEN.IN => "IN"
        case LUATOKEN.LOCAL => "LOCAL"
        case LUATOKEN.NIL => "NIL"
        case LUATOKEN.REPEAT => "REPEAT"
        case LUATOKEN.RETURN => "RETURN"
        case LUATOKEN.THEN => "THEN"
        case LUATOKEN.UNTIL => "UNTIL"
        case LUATOKEN.WHILE => "WHILE"
        case LUATOKEN.AND => "AND"
        case LUATOKEN.OR => "OR"
        case LUATOKEN.NOT => "NOT"
        case LUATOKEN.METHOD => "METHOD"
        case LUATOKEN.TRUE => "TRUE"
        case LUATOKEN.FALSE => "FALSE"
        case LUATOKEN.LPAREN => "LPAREN"
        case LUATOKEN.RPAREN => "RPAREN"
        case LUATOKEN.LBRACE => "LBRACE"
        case LUATOKEN.RBRACE => "RBRACE"
        case LUATOKEN.LBRACK => "LBRACK"
        case LUATOKEN.RBRACK => "RBRACK"
        case LUATOKEN.LT => "LT"
        case LUATOKEN.GT => "GT"
        case LUATOKEN.LTEQ => "LTEQ"
        case LUATOKEN.GTEQ => "GTEQ"
        case LUATOKEN.EQEQ => "EQEQ"
        case LUATOKEN.TILDEEQ => "TILDEEQ"
        case LUATOKEN.CONCAT => "CONCAT"
        case LUATOKEN.EQ => "EQ"
        case LUATOKEN.NOT_OPERATOR => "NOT_OPERATOR"
        case LUATOKEN.TILDE => "TILDE"
        case LUATOKEN.COLON => "COLON"
        case LUATOKEN.PLUS => "PLUS"
        case LUATOKEN.MINUS => "MINUS"
        case LUATOKEN.MULT => "MULT"
        case LUATOKEN.DIV => "DIV"
        case LUATOKEN.OR_OPERATOR => "OR_OPERATOR"
        case LUATOKEN.XOR => "XOR"
        case LUATOKEN.MOD => "MOD"
        case LUATOKEN.QUEST => "QUEST"
        case LUATOKEN.QUOTED => "QUOTED"
        case LUATOKEN.QUOTED_STRING => "QUOTED_STRING"
        case LUATOKEN.COMMENT => "COMMENT"
        case LUATOKEN.SEMICOLON => "SEMICOLON"
        case LUATOKEN.COMMA => "COMMA"
        case LUATOKEN.DOT => "DOT"
        case LUATOKEN.IDENTIFIER => "IDENTIFIER"
        case LUATOKEN.WHITESPACE => "WHITESPACE"
        case LUATOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case LUATOKEN.EOF => "EOF"
    }
}