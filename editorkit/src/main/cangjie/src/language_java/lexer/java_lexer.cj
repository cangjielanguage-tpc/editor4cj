/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_java.lexer

func getJavaTokenFromStr(str: String): JAVATOKEN {
    let javaTypeStr: String = str

    var token: JAVATOKEN = match (javaTypeStr) {
        case "decimal_integer_literal" | "hex_integer_literal" | "octal_integer_literal" | "binary_integer_literal" | "decimal_floating_point_literal" | "hex_floating_point_literal" => JAVATOKEN.NUMBER_LITERAL
        case "abstract" => JAVATOKEN.ABSTRACT
        case "assert" => JAVATOKEN.ASSERT
        case "break" => JAVATOKEN.BREAK
        case "case" => JAVATOKEN.CASE
        case "catch" => JAVATOKEN.CATCH
        case "class" => JAVATOKEN.CLASS
        case "continue" => JAVATOKEN.CONTINUE
        case "default" => JAVATOKEN.DEFAULT
        case "do" => JAVATOKEN.DO
        case "else" => JAVATOKEN.ELSE
        case "enum" => JAVATOKEN.ENUM
        case "extends" => JAVATOKEN.EXTENDS
        case "requires" =>  JAVATOKEN.REQUIRES
        case "module" =>  JAVATOKEN.MODULE
        case "exports" => JAVATOKEN.EXPORTS
        case "final" => JAVATOKEN.FINAL
        case "finally" => JAVATOKEN.FINALLY
        case "for" => JAVATOKEN.FOR
        case "if" => JAVATOKEN.IF
        case "implements" => JAVATOKEN.IMPLEMENTS
        case "import" => JAVATOKEN.IMPORT
        case "instanceof" => JAVATOKEN.INSTANCEOF
        case "interface" => JAVATOKEN.INTERFACE
        case "native" => JAVATOKEN.NATIVE
        case "new" => JAVATOKEN.NEW
        case "package" => JAVATOKEN.PACKAGE
        case "private" => JAVATOKEN.PRIVATE
        case "protected" => JAVATOKEN.PROTECTED
        case "public" => JAVATOKEN.PUBLIC
        case "static" => JAVATOKEN.STATIC
        case "strictfp" => JAVATOKEN.STRICTFP
        case "sealed" => JAVATOKEN.SEALED
        case "non-sealed" => JAVATOKEN.NONSEALED
        case "super" => JAVATOKEN.SUPER
        case "switch" => JAVATOKEN.SWITCH
        case "synchronized" => JAVATOKEN.SYNCHRONIZED
        case "this" => JAVATOKEN.THIS
        case "throw" => JAVATOKEN.THROW
        case "throws" => JAVATOKEN.THROWS
        case "transient" => JAVATOKEN.TRANSIENT
        case "try" => JAVATOKEN.TRY
        case "void_type" => JAVATOKEN.VOID
        case "volatile" => JAVATOKEN.VOLATILE
        case "while" => JAVATOKEN.WHILE
        case "return" => JAVATOKEN.RETURN
        case "record" => JAVATOKEN.RECORD
        case "open" => JAVATOKEN.OPEN
        case "with" => JAVATOKEN.WITH
        case "uses" => JAVATOKEN.USES
        case "provides" => JAVATOKEN.PROVIDES
        case "permits" => JAVATOKEN.PERMITS
        case "opens" => JAVATOKEN.OPENS
        case "yield" => JAVATOKEN.YIELD
        case "true" => JAVATOKEN.TRUE
        case "false" => JAVATOKEN.FALSE
        case "null_literal" => JAVATOKEN.NULL
        case "boolean_type" => JAVATOKEN.BOOLEAN
        case "byte" => JAVATOKEN.BYTE
        case "char" => JAVATOKEN.CHAR
        case "double" => JAVATOKEN.DOUBLE
        case "float" => JAVATOKEN.FLOAT
        case "int" => JAVATOKEN.INT
        case "long" => JAVATOKEN.LONG
        case "short" => JAVATOKEN.SHORT
        case "type_identifier" => JAVATOKEN.TYPE_IDENTIFIER
        case "==" => JAVATOKEN.EQEQ
        case "!=" => JAVATOKEN.NOTEQ
        case "||" => JAVATOKEN.OROR
        case "++" => JAVATOKEN.PLUSPLUS
        case "--" => JAVATOKEN.MINUSMINUS
        case "<" => JAVATOKEN.LT
        case "<<" => JAVATOKEN.LTLT
        case "<=" => JAVATOKEN.LTEQ
        case "<<=" => JAVATOKEN.LTLTEQ
        case ">" => JAVATOKEN.GT
        case ">>" => JAVATOKEN.GTGT
        case ">>>" => JAVATOKEN.GTGTGT
        case ">=" => JAVATOKEN.GTEQ
        case ">>=" => JAVATOKEN.GTGTEQ
        case "&" => JAVATOKEN.AND
        case "&&" => JAVATOKEN.ANDAND
        case "+=" => JAVATOKEN.PLUSEQ
        case "-=" => JAVATOKEN.MINUSEQ
        case "*=" => JAVATOKEN.MULTEQ
        case "/=" => JAVATOKEN.DIVEQ
        case "&=" => JAVATOKEN.ANDEQ
        case "|=" => JAVATOKEN.OREQ
        case "^=" => JAVATOKEN.XOREQ
        case "%=" => JAVATOKEN.MODEQ
        case "(" => JAVATOKEN.LPAREN
        case ")" => JAVATOKEN.RPAREN
        case "{" => JAVATOKEN.LBRACE
        case "}" => JAVATOKEN.RBRACE
        case "[" => JAVATOKEN.LBRACK
        case "]" => JAVATOKEN.RBRACK
        case ";" => JAVATOKEN.SEMICOLON
        case "," => JAVATOKEN.COMMA
        case "." => JAVATOKEN.DOT
        case "..." => JAVATOKEN.ELLIPSIS
        case "=" => JAVATOKEN.EQ
        case "!" => JAVATOKEN.NOT
        case "~" => JAVATOKEN.TILDE
        case "?" => JAVATOKEN.QUEST
        case ":" => JAVATOKEN.COLON
        case "+" => JAVATOKEN.PLUS
        case "-" => JAVATOKEN.MINUS
        case "*" => JAVATOKEN.MULT
        case "/" => JAVATOKEN.DIV
        case "|" => JAVATOKEN.OR
        case "^" => JAVATOKEN.XOR
        case "%" => JAVATOKEN.MOD
        case "::" => JAVATOKEN.DOUBLE_COLON
        case "->" => JAVATOKEN.ARROW
        case "@" => JAVATOKEN.AT
        case ">>>=" => JAVATOKEN.MOVERIGHT
        case "annotation" | "@interface" => JAVATOKEN.ANNOTATION
        case "line_comment" => JAVATOKEN.LINE_COMMENT
        case "block_comment" => JAVATOKEN.BLOCK_COMMENT
        case "\"" | "string_fragment" | "\"\"\"" | "multiline_string_fragment" | "\\{" | "string_literal" => JAVATOKEN.DOUBLE_QUOTED_STRING
        case "character_literal" => JAVATOKEN.SINGLE_QUOTED_STRING
        case "identifier" | "underscore_pattern" => JAVATOKEN.IDENTIFIER
        case _ => JAVATOKEN.BAD_CHARACTER
    }
    token
}