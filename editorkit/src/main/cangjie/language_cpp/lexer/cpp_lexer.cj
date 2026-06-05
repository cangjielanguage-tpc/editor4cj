/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cpp.lexer

let TRIGRAPH_ARRAY: Array<String> = ["??=", "??(", "??)", "??/", "??'", "??<", "??>", "??!", "??-"]
func isTrigraph(name: String): Bool {
    if (TRIGRAPH_ARRAY.contains(name)) {
        return true
    }
    return false
}

let TYPE_ARRAY: Array<String> = ["div_t", "ldiv_t", "size_t", "wchar_t"]
func isInternalType(name: String): Bool {
    if (TYPE_ARRAY.contains(name)) {
        return true
    }
    return false
}

let FUNCTION_ARRAY: Array<String> = ["abort" , "abs" , "acos" , "asctime" , "asin" , "assert" , "atan2" , "atan" , "atexit" , "atof" , "atoi" , "atol" , "bsearch" , "btowc" , "calloc" , "ceil" , "clearerr" , "clock" , "cosh" , "cos" , "ctime" , "difftime" , "div" , "errno" , "exit" , "exp" , "fabs" , "fclose" , "feof" , "ferror" , "fflush" , "fgetc" , "fgetpos" , "fgetwc" , "fgets" , "fgetws" , "floor" , "fmod" , "fopen" , "fprintf" , "fputc" , "fputs" , "fputwc" , "fputws" , "fread" , "free" , "freopen" , "frexp" , "fscanf" , "fseek" , "fsetpos" , "ftell" , "fwprintf" , "fwrite" , "fwscanf" , "getchar" , "getc" , "getenv" , "gets" , "getwc" , "getwchar" , "gmtime" , "isalnum" , "isalpha" , "iscntrl" , "isdigit" , "isgraph" , "islower" , "isprint" , "ispunct" , "isspace" , "isupper" , "isxdigit" , "labs" , "ldexp" , "ldiv" , "localeconv" , "localtime" , "log10" , "log" , "longjmp" , "malloc" , "mblen" , "mbrlen" , "mbrtowc" , "mbsinit" , "mbsrtowcs" , "mbstowcs" , "mbtowc" , "memchr" , "memcmp" , "memcpy" , "memmove" , "memset" , "mktime" , "modf" , "offsetof" , "perror" , "pow" , "printf" , "putchar" , "putc" , "puts" , "putwc" , "putwchar" , "qsort" , "raise" , "rand" , "realloc" , "remove" , "rename" , "rewind" , "scanf" , "setbuf" , "setjmp" , "setlocale" , "setvbuf" , "signal" , "sinh" , "sin" , "sprintf" , "sqrt" , "srand" , "sscanf" , "strcat" , "strchr" , "strcmp" , "strcoll" , "strcpy" , "strcspn" , "strerror" , "strftime" , "strlen" , "strncat" , "strncmp" , "strncpy" , "strpbrk" , "strrchr" , "strspn" , "strstr" , "strtod" , "strtok" , "strtol" , "strtoul" , "strxfrm" , "swprintf" , "swscanf" , "system" , "tanh" , "tan" , "time" , "tmpfile" , "tmpnam" , "tolower" , "toupper" , "ungetc" , "ungetwc" , "va_arg" , "va_end" , "va_start" , "vfprintf" , "vfwprintf" , "vprintf" , "vsprintf" , "vswprintf" , "vwprintf" , "wcrtomb" , "wcscat" , "wcschr" , "wcscmp" , "wcscoll" , "wcscpy" , "wcscspn" , "wcsftime" , "wcslen" , "wcsncat" , "wcsncmp" , "wcsncpy" , "wcspbrk" , "wcsrchr" , "wcsrtombs" , "wcsspn" , "wcsstr" , "wcstod" , "wcstok" , "wcstol" , "wcstombs" , "wcstoul" , "wcsxfrm" , "wctob" , "wctomb" , "wmemchr" , "wmemcmp" , "wmemcpy" , "wmemmove" , "wmemset" , "wprintf" , "wscanf"]
func isFunction(name: String): Bool {
    if (FUNCTION_ARRAY.contains(name)) {
        return true
    }
    return false
}

func getCppTokenFromStr(str: String, name: String): CPPTOKEN {
    let cppTypeStr: String = str

    if (isTrigraph(name)) {
        return CPPTOKEN.TRIGRAPH
    } else if (isInternalType(name)) {
        return CPPTOKEN.PRIMITIVE_TYPE
    } else if (isFunction(name)) {
        return CPPTOKEN.FUNCTION
    } else if(name == "__DATE__") {
        return CPPTOKEN.__DATE__
    } else if(name == "__TIME__") {
        return CPPTOKEN.__TIME__
    } else if(name == "__FILE__") {
        return CPPTOKEN.__FILE__
    } else if(name == "__LINE__") {
        return CPPTOKEN.__LINE__
    } else if(name == "__STDC__") {
        return CPPTOKEN.__STDC__
    }

    let token = match (cppTypeStr) {
        case "number_literal" => CPPTOKEN.NUMBER_LITERAL

        case "auto" => CPPTOKEN.AUTO
        case "break" => CPPTOKEN.BREAK
        case "case" => CPPTOKEN.CASE
        case "catch" => CPPTOKEN.CATCH
        case "class" => CPPTOKEN.CLASS
        case "const" => CPPTOKEN.CONST
        case "const_cast" => CPPTOKEN.CONST_CAST
        case "continue" => CPPTOKEN.CONTINUE
        case "default" => CPPTOKEN.DEFAULT
        case "delete" => CPPTOKEN.DELETE
        case "do" => CPPTOKEN.DO
        case "dynamic_cast" => CPPTOKEN.DYNAMIC_CAST
        case "else" => CPPTOKEN.ELSE
        case "enum" => CPPTOKEN.ENUM
        case "explicit" => CPPTOKEN.EXPLICIT
        case "extern" => CPPTOKEN.EXTERN
        case "for" => CPPTOKEN.FOR
        case "friend" => CPPTOKEN.FOR
        case "goto" => CPPTOKEN.GOTO
        case "if" => CPPTOKEN.IF
        case "inline" => CPPTOKEN.IF
        case "mutable" => CPPTOKEN.MUTABLE
        case "namespace" | "namespace_identifier" => CPPTOKEN.NAMESPACE
        case "new" => CPPTOKEN.NEW
        case "operator" => CPPTOKEN.OPERATOR
        case "private" => CPPTOKEN.PRIVATE
        case "protected" => CPPTOKEN.PROTECTED
        case "public" => CPPTOKEN.PUBLIC
        case "register" => CPPTOKEN.REGISTER
        case "reinterpret_cast" => CPPTOKEN.REINTERPRET_CAST
        case "sizeof" => CPPTOKEN.SIZEOF
        case "static" => CPPTOKEN.STATIC
        case "static_cast" => CPPTOKEN.STATIC_CAST
        case "struct" => CPPTOKEN.STRUCT
        case "switch" => CPPTOKEN.SWITCH
        case "template" => CPPTOKEN.TEMPLATE
        case "this" => CPPTOKEN.THIS
        case "throw" => CPPTOKEN.THROW
        case "try" => CPPTOKEN.TRY
        case "typedef" => CPPTOKEN.TYPEDEF
        case "typeid" => CPPTOKEN.TYPEID
        case "typename" => CPPTOKEN.TYPENAME
        case "union" => CPPTOKEN.UNION
        case "using" => CPPTOKEN.USING
        case "virtual" => CPPTOKEN.VIRTUAL
        case "volatile" => CPPTOKEN.VOLATILE
        case "while" => CPPTOKEN.WHILE
        case "return" => CPPTOKEN.RETURN
        case "restrict" => CPPTOKEN.RESTRICT
        case "or" | "and" | "bitor" | "xor" | "bitand" | "not_eq" | "and_eq" | "or_eq" | "xor_eq" | "not" => CPPTOKEN.OPERATOR_KEYWORD
        case "thread_local" => CPPTOKEN.THREAD_LOCAL
        case "noexcept" => CPPTOKEN.NOEXCEPT
        case "constexpr" => CPPTOKEN.CONSTEXPR
        case "constinit" => CPPTOKEN.CONSTINIT
        case "consteval" => CPPTOKEN.CONSTEVAL
        case "concept" => CPPTOKEN.CONCEPT
        case "co_return" => CPPTOKEN.CO_RETURN
        case "co_yield" => CPPTOKEN.CO_YIELD
        case "co_await" => CPPTOKEN.CO_AWAIT
        case "requires" => CPPTOKEN.REQUIES
        case "override" => CPPTOKEN.OVERRIDE
        case "final" => CPPTOKEN.FINAL
        case "static_assert" => CPPTOKEN.STATIC_ASSERT
        case "asm" | "__asm__" => CPPTOKEN.ASM
        case "alignas" => CPPTOKEN.ALIGNAS
        case "alignof" => CPPTOKEN.ALIGNOF
        case "noreturn" => CPPTOKEN.NORETURN
        case "compl" => CPPTOKEN.COMPL

        case "null" | "NULL" | "nullptr" => CPPTOKEN.NULL
        case "true" => CPPTOKEN.TRUE
        case "false" => CPPTOKEN.FALSE

        case "long" => CPPTOKEN.LONG
        case "short" => CPPTOKEN.SHORT
        case "signed" => CPPTOKEN.SIGNED
        case "unsigned" => CPPTOKEN.UNSIGNED
        case "primitive_type" => CPPTOKEN.PRIMITIVE_TYPE
        case "type_identifier" => CPPTOKEN.TYPE_IDENTIFIER

        // Compiler-dependent extension keywords colorize independently
        case "__try" | "__except" | "__finally" | "__leave" | "__unaligned" | "__inline" | "__inline__" | "__forceinline" | "__thread" | "ms_restrict_modifier" | "ms_unsigned_ptr_modifier" | "ms_signed_ptr_modifier" | "__restrict__" | "_unaligned" | "_Noreturn" => CPPTOKEN.EXTERNAL_KEYWORD

        case "=" => CPPTOKEN.EQ
        case "+" => CPPTOKEN.PLUS
        case "-" => CPPTOKEN.MINUS
        case "*" => CPPTOKEN.MULT
        case "/" => CPPTOKEN.DIV
        case "%" => CPPTOKEN.MOD
        case "~" => CPPTOKEN.TILDA
        case "<" => CPPTOKEN.LT
        case ">" => CPPTOKEN.GT
        case "<<" => CPPTOKEN.LTLT
        case ">>" => CPPTOKEN.GTGT
        case "==" => CPPTOKEN.EQEQ
        case "+=" => CPPTOKEN.PLUSEQ
        case "-=" => CPPTOKEN.MINUSEQ
        case "*=" => CPPTOKEN.MULTEQ
        case "/=" => CPPTOKEN.DIVEQ
        case "%=" => CPPTOKEN.MODEQ
        case "&=" => CPPTOKEN.ANDEQ
        case "|=" => CPPTOKEN.OREQ
        case "^=" => CPPTOKEN.XOREQ
        case ">=" => CPPTOKEN.GTEQ
        case "<=" => CPPTOKEN.LTEQ
        case "!=" => CPPTOKEN.NOTEQ
        case ">>=" => CPPTOKEN.GTGTEQ
        case "<<=" => CPPTOKEN.LTLTEQ
        case "^" => CPPTOKEN.XOR
        case "&" => CPPTOKEN.AND
        case "&&" => CPPTOKEN.ANDAND
        case "|" => CPPTOKEN.OR
        case "||" => CPPTOKEN.OROR
        case "?" => CPPTOKEN.QUEST
        case ":" => CPPTOKEN.COLON
        case "," => CPPTOKEN.COMMA
        case "!" => CPPTOKEN.NOT
        case "++" => CPPTOKEN.PLUSPLUS
        case "--" => CPPTOKEN.MINUSMINUS
        case ";" => CPPTOKEN.SEMICOLON
        case "(" => CPPTOKEN.LPAREN
        case ")" => CPPTOKEN.RPAREN
        case "{" => CPPTOKEN.LBRACE
        case "}" => CPPTOKEN.RBRACE
        case "[" => CPPTOKEN.LBRACK
        case "]" => CPPTOKEN.RBRACK
        case "[[" => CPPTOKEN.LBRACK_LBRACK
        case "]]" => CPPTOKEN.RBRACK_RBRACK
        case "..." => CPPTOKEN.DOT_DOT_DOT
        case "::" => CPPTOKEN.COLON_COLON
        case "<=>" => CPPTOKEN.THREE_COMPARION
        case "." => CPPTOKEN.DOT
        case ".*" => CPPTOKEN.DOT_MULTI
        case "->" => CPPTOKEN.ARROW
        case "->*" => CPPTOKEN.ARROW_MULTI
        case "()" => CPPTOKEN.LRPAREN
        case "[]" => CPPTOKEN.LRBRACK

        case "#include" | "#define" | "#if" | "#endif" | "#ifdef" | "#ifndef" | "#else" | "#elif" | "#elifdef" | "#elifndef" | "preproc_directive" | "defined" | "_Generic" => CPPTOKEN.PREPROCESSOR

        case "comment" => CPPTOKEN.COMMENT

        case "string_literal" | "preproc_arg" | "'" | "character" | "\"" | "string_content" | "system_lib_string" | "R\"" | "raw_string_delimiter" | "raw_string_content" | "raw_string_literal" | "L'" | "u'" | "U'" | "u8'" | "L\"" | "u\"" | "U\"" | "u8\"" | "LR\"" | "uR\"" | "UR\"" | "u8R\"" | "\"\"" => CPPTOKEN.QUOTED_STRING

        case "identifier" | "type_identifier" | "field_identifier" | "__declspec" | "__based" | "__cdecl" | "__clrcall" | "__stdcall" | "__fastcall" | "__thiscall" | "__vectorcall" | "__extension__" | "__attribute__" | "__alignof__" | "_Atomic" | "_alignof" | "__alignof" | "_Alignof" => CPPTOKEN.
            IDENTIFIER
        case "escape_sequence" | "\n" => CPPTOKEN.WHITESPACE
        case _ => CPPTOKEN.BAD_CHARACTER
    }
    token
}