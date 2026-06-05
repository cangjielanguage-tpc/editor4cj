/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_rust.lexer

func getRustTokenFromStr(str: String): RUSTTOKEN {
    let rustTypeStr: String = str
    var token: RUSTTOKEN = match (rustTypeStr) {
        case "integer_literal" | "float_literal" => RUSTTOKEN.NUMBER_LITERAL

        case "as" => RUSTTOKEN.AS
        case "box" => RUSTTOKEN.BOX
        case "break" => RUSTTOKEN.BREAK
        case "const" => RUSTTOKEN.CONST
        case "continue" => RUSTTOKEN.CONTINUE
        case "crate" => RUSTTOKEN.CRATE
        case "dyn" => RUSTTOKEN.DYN
        case "else" => RUSTTOKEN.ELSE
        case "enum" => RUSTTOKEN.ENUM
        case "extern" => RUSTTOKEN.EXTERN
        case "fn" => RUSTTOKEN.FN
        case "for" => RUSTTOKEN.FOR
        case "if" => RUSTTOKEN.IF
        case "impl" => RUSTTOKEN.IMPL
        case "in" => RUSTTOKEN.IN
        case "let" => RUSTTOKEN.LET
        case "loop" => RUSTTOKEN.LOOP
        case "macro" => RUSTTOKEN.MACRO
        case "match" => RUSTTOKEN.MATCH
        case "mod" => RUSTTOKEN.MOD
        case "move" => RUSTTOKEN.MOVE
        case "mut"| "mutable_specifier" => RUSTTOKEN.MUT
        case "pub" => RUSTTOKEN.PUB
        case "ref" => RUSTTOKEN.REF
        case "return" => RUSTTOKEN.RETURN
        case "Self" => RUSTTOKEN.CSELF
        case "self" => RUSTTOKEN.SELF
        case "static" => RUSTTOKEN.STATIC
        case "struct" => RUSTTOKEN.STRUCT
        case "super" => RUSTTOKEN.SUPER
        case "trait" => RUSTTOKEN.TRAIT
        case "type" => RUSTTOKEN.TYPE
        case "unsafe" => RUSTTOKEN.UNSAFE
        case "use" => RUSTTOKEN.USE
        case "where" => RUSTTOKEN.WHERE
        case "while" => RUSTTOKEN.WHILE
        case "yield" => RUSTTOKEN.YIELD
        case "async" => RUSTTOKEN.ASYNC
        case "await" => RUSTTOKEN.AWAIT
        case "default" => RUSTTOKEN.DEFAULT
        case "union" => RUSTTOKEN.UNION
        case "try" => RUSTTOKEN.TRY

        case "true" => RUSTTOKEN.TRUE
        case "false" => RUSTTOKEN.FALSE

        case "{" => RUSTTOKEN.LBRACE
        case "}" => RUSTTOKEN.RBRACE
        case "[" => RUSTTOKEN.LBRACK
        case "]" => RUSTTOKEN.RBRACK
        case "(" => RUSTTOKEN.LPAREN
        case ")" => RUSTTOKEN.RPAREN
        case "::" => RUSTTOKEN.DOUBLE_COLON
        case ":" => RUSTTOKEN.COLON
        case ".." => RUSTTOKEN.DOTDOT
        case "..." => RUSTTOKEN.DOTDOTDOT
        case "..=" => RUSTTOKEN.DOTDOTEQ
        case "=" => RUSTTOKEN.EQ
        case "!=" => RUSTTOKEN.EXCLEQ
        case "==" => RUSTTOKEN.EQEQ
        case "!" => RUSTTOKEN.EXCL
        case "+=" => RUSTTOKEN.PLUSEQ
        case "+" => RUSTTOKEN.PLUS
        case "-=" => RUSTTOKEN.MINUSEQ
        case "-" => RUSTTOKEN.MINUS
        case "#" => RUSTTOKEN.SHA
        case "|=" => RUSTTOKEN.OREQ
        case "&=" => RUSTTOKEN.ANDEQ
        case "&" => RUSTTOKEN.AND
        case "|" => RUSTTOKEN.OR
        case "<" => RUSTTOKEN.LT
        case "^=" => RUSTTOKEN.XOREQ
        case "^" => RUSTTOKEN.XOR
        case "*=" => RUSTTOKEN.MULEQ
        case "*" => RUSTTOKEN.MUL
        case "/=" => RUSTTOKEN.DIVEQ
        case "/" => RUSTTOKEN.DIV
        case "%=" => RUSTTOKEN.REMEQ
        case "%" => RUSTTOKEN.REM
        case ">" => RUSTTOKEN.GT
        case "->" => RUSTTOKEN.ARROW
        case "=>" => RUSTTOKEN.FAT_ARROW
        case "?" => RUSTTOKEN.QUEST
        case "~" => RUSTTOKEN.TILDE
        case "@" => RUSTTOKEN.AT
        case "$" => RUSTTOKEN.DOLLAR
        case ";" => RUSTTOKEN.SEMICOLON
        case "," => RUSTTOKEN.COMMA
        case "." => RUSTTOKEN.DOT
        case "&&" => RUSTTOKEN.ANDAND
        case "||" => RUSTTOKEN.OROR
        case "<<" => RUSTTOKEN.LTLT
        case ">>" => RUSTTOKEN.GTGT
        case "<<=" => RUSTTOKEN.LTLTEQ
        case ">>=" => RUSTTOKEN.GTGTEQ
        case ">=" => RUSTTOKEN.GTEQ
        case "<=" => RUSTTOKEN.LTEQ
        case "'" => RUSTTOKEN.SINGLE_QUOTED
        case "_" => RUSTTOKEN.UNDERLINE

        case "primitive_type" => RUSTTOKEN.PRIMITIVE_TYPE
        case "type_identifier" => RUSTTOKEN.TYPE_IDENTIFIER

        case "string_literal" | "string_content" | "\"" | "raw_string_literal" | "_raw_string_literal_start" | "_raw_string_literal_end"=> RUSTTOKEN.DOUBLE_QUOTED_STRING
        case "char_literal"  => RUSTTOKEN.SINGLE_QUOTED_STRING

        case "line_comment" => RUSTTOKEN.LINE_COMMENT
        case "block_comment" | "doc_comment" | "inner_doc_comment_marker" | "outer_doc_comment_marker" | "/*" | "*/" | "//" | "_block_comment_content" => RUSTTOKEN.BLOCK_COMMENT

        case "shebang" => RUSTTOKEN.SHEBANG

        case "identifier" | "metavariable" | "ident" | "macro_rules!" => RUSTTOKEN.IDENTIFIER
        case "field_identifier" => RUSTTOKEN.FIELD_IDENTIFIER

        case "escape_sequence" => RUSTTOKEN.WHITESPACE

        case _ => RUSTTOKEN.BAD_CHARACTER
    }
    token
}