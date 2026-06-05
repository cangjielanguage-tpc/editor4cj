/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_python.lexer

let PYTHON_TYPE_ARRAY: Array<String> = ["bool", "char", "div_t", "double", "float", "int", "ldiv_t", "long", "short", "signed", "size_t", "unsigned", "void", "wchar_t"]
func isPythonType(name: String): Bool {
    if (PYTHON_TYPE_ARRAY.contains(name)) {
        return true
    }
    return false
}

let PYTHON_FUNC_ARRAY: Array<String> = ["abs", "apply", "bool", "buffer", "callable", "chr", "classmethod", "cmp", "coerce", "compile", "complex", "delattr", "dict", "dir", "divmod", "enumerate", "eval", "execfile", "file", "filter", "getattr", "globals", "hasattr", "hash", "hex", "id", "input", "intern", "isinstance", "issubclass", "iter", "len", "list", "locals", "map", "max", "min", "object", "oct", "open", "ord", "pow", "property", "range", "raw_input", "reduce", "reload", "repr", "round", "setattr", "slice", "staticmethod", "str", "sum", "super", "tuple", "type", "unichr", "unicode", "vars", "xrange", "zip", "print"]
func isPythonFunction(name: String): Bool {
    if (PYTHON_FUNC_ARRAY.contains(name)) {
        return true
    }
    return false
}

func getPythonTokenFromStr(str: String, name: String): PYTHONTOKEN {
    let pythonTypeStr: String = str
    if (isPythonType(name)) {
        return PYTHONTOKEN.TYPE_IDENTIFIER
    } else if (isPythonFunction(name)) {
        return PYTHONTOKEN.FUNCTION
    }

    var token: PYTHONTOKEN = match (pythonTypeStr) {
        case "integer" | "float" => PYTHONTOKEN.NUMBER_LITERAL

        case "and" => PYTHONTOKEN.AND_KEYWORD
        case "as" => PYTHONTOKEN.AS
        case "assert" => PYTHONTOKEN.ASSERT
        case "break" => PYTHONTOKEN.BREAK
        case "class" => PYTHONTOKEN.CLASS
        case "continue" => PYTHONTOKEN.CONTINUE
        case "def" => PYTHONTOKEN.DEF
        case "del" => PYTHONTOKEN.DEL
        case "elif" => PYTHONTOKEN.ELIF
        case "else" => PYTHONTOKEN.ELSE
        case "except" => PYTHONTOKEN.EXCEPT
        case "exec" => PYTHONTOKEN.EXEC
        case "finally" => PYTHONTOKEN.FINALLY
        case "for" => PYTHONTOKEN.FOR
        case "from" => PYTHONTOKEN.FROM
        case "global" => PYTHONTOKEN.GLOBAL
        case "if" => PYTHONTOKEN.IF
        case "import" => PYTHONTOKEN.IMPORT
        case "in" => PYTHONTOKEN.IN
        case "is" => PYTHONTOKEN.IS
        case "lambda" => PYTHONTOKEN.LAMBDA
        case "not" => PYTHONTOKEN.NOT_KEYWORD
        case "or" => PYTHONTOKEN.OR_KEYWORD
        case "pass" => PYTHONTOKEN.PASS
        case "print" => PYTHONTOKEN.PRINT
        case "raise" => PYTHONTOKEN.RAISE
        case "return" => PYTHONTOKEN.RETURN
        case "try" => PYTHONTOKEN.TRY
        case "while" => PYTHONTOKEN.WHILE
        case "yield" => PYTHONTOKEN.YIELD
        case "is not" => PYTHONTOKEN.NOT_IN
        case "not in" => PYTHONTOKEN.IS_NOT
        case "async" => PYTHONTOKEN.ASYNC
        case "await" => PYTHONTOKEN.AWAIT
        case "with" => PYTHONTOKEN.WITH
        case "except*" => PYTHONTOKEN.EXCEPT_MULTI
        case "nonlocal" => PYTHONTOKEN.NONLOCAL
        case "match" => PYTHONTOKEN.MATCH
        case "case" => PYTHONTOKEN.CASE

        case "true" => PYTHONTOKEN.TRUE
        case "false" => PYTHONTOKEN.FALSE
        case "none" => PYTHONTOKEN.NONE

        case "+=" => PYTHONTOKEN.PLUSEQ
        case "-=" => PYTHONTOKEN.MINUSEQ
        case "**=" => PYTHONTOKEN.EXPEQ
        case "*=" => PYTHONTOKEN.MULTEQ
        case "@=" => PYTHONTOKEN.ATEQ
        case "//=" => PYTHONTOKEN.FLOORDIVEQ
        case "/=" => PYTHONTOKEN.DIVEQ
        case "%=" => PYTHONTOKEN.MODEQ
        case "&=" => PYTHONTOKEN.ANDEQ
        case "|=" => PYTHONTOKEN.OREQ
        case "^=" => PYTHONTOKEN.XOREQ
        case ">>=" => PYTHONTOKEN.GTGTEQ
        case "<<=" => PYTHONTOKEN.LTLTEQ
        case "<<" => PYTHONTOKEN.LTLT
        case ">>" => PYTHONTOKEN.GTGT
        case "**" => PYTHONTOKEN.EXP
        case "//" => PYTHONTOKEN.FLOORDIV
        case "<=" => PYTHONTOKEN.LTEQ
        case ">=" => PYTHONTOKEN.GTEQ
        case "==" => PYTHONTOKEN.EQEQ
        case "!=" => PYTHONTOKEN.NOTEQ
        case "<>" => PYTHONTOKEN.NOTEQ_OLD
        case "->" => PYTHONTOKEN.RARROW
        case "+" => PYTHONTOKEN.PLUS
        case "-" => PYTHONTOKEN.MINUS
        case "*" | "wildcard_import" | "keyword_separator" => PYTHONTOKEN.MULT
        case "/" => PYTHONTOKEN.DIV
        case "%" => PYTHONTOKEN.MOD
        case "&" => PYTHONTOKEN.AND
        case "|" => PYTHONTOKEN.OR
        case "^" => PYTHONTOKEN.XOR
        case "~" => PYTHONTOKEN.TILDE
        case "<" => PYTHONTOKEN.LT
        case ">" => PYTHONTOKEN.GT
        case "@" => PYTHONTOKEN.AT
        case ":" => PYTHONTOKEN.COLON
        case "`" => PYTHONTOKEN.TICK
        case "=" => PYTHONTOKEN.EQ
        case ":=" => PYTHONTOKEN.COLONEQ
        case "(" => PYTHONTOKEN.LPAREN
        case ")" => PYTHONTOKEN.RPAREN
        case "{" => PYTHONTOKEN.LBRACE
        case "}" => PYTHONTOKEN.RBRACE
        case "[" => PYTHONTOKEN.LBRACK
        case "]" => PYTHONTOKEN.RBRACK
        case ";" => PYTHONTOKEN.SEMICOLON
        case "," => PYTHONTOKEN.COMMA
        case "." => PYTHONTOKEN.DOT
        case "ellipsis" => PYTHONTOKEN.ELLIPSIS

        case "comment" => PYTHONTOKEN.COMMENT


        case "string_start" | "string_end" | "string_content" | "string" | "concatenated_string" | "_not_escape_sequence" | "type_conversion" => PYTHONTOKEN.QUOTED_STRING

        case "identifier" | "__future__" | "_" => PYTHONTOKEN.IDENTIFIER
        case "escape_sequence" => PYTHONTOKEN.WHITESPACE
        case _ => PYTHONTOKEN.BAD_CHARACTER
    }
    token
}