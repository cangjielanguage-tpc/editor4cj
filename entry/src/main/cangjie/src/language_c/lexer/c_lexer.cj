/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package language_c.lexer

import language_base.common.*

let cFunctionNames = [
    "abort",
    "abs",
    "acos",
    "asctime",
    "asin",
    "assert",
    "atan2",
    "atan",
    "atexit",
    "atof",
    "atoi",
    "atol",
    "bsearch",
    "btowc",
    "calloc",
    "ceil",
    "clearerr",
    "clock",
    "cosh",
    "cos",
    "ctime",
    "difftime",
    "div",
    "errno",
    "exit",
    "exp",
    "fabs",
    "fclose",
    "feof",
    "ferror",
    "fflush",
    "fgetc",
    "fgetpos",
    "fgetwc",
    "fgets",
    "fgetws",
    "floor",
    "fmod",
    "fopen",
    "fprintf",
    "fputc",
    "fputs",
    "fputwc",
    "fputws",
    "fread",
    "free",
    "freopen",
    "frexp",
    "fscanf",
    "fseek",
    "fsetpos",
    "ftell",
    "fwprintf",
    "fwrite",
    "fwscanf",
    "getchar",
    "getc",
    "getenv",
    "gets",
    "getwc",
    "getwchar",
    "gmtime",
    "isalnum",
    "isalpha",
    "iscntrl",
    "isdigit",
    "isgraph",
    "islower",
    "isprint",
    "ispunct",
    "isspace",
    "isupper",
    "isxdigit",
    "labs",
    "ldexp",
    "ldiv",
    "localeconv",
    "localtime",
    "log10",
    "log",
    "longjmp",
    "malloc",
    "mblen",
    "mbrlen",
    "mbrtowc",
    "mbsinit",
    "mbsrtowcs",
    "mbstowcs",
    "mbtowc",
    "memchr",
    "memcmp",
    "memcpy",
    "memmove",
    "memset",
    "mktime",
    "modf",
    "perror",
    "pow",
    "printf",
    "putchar",
    "putc",
    "puts",
    "putwc",
    "putwchar",
    "qsort",
    "raise",
    "rand",
    "realloc",
    "remove",
    "rename",
    "rewind",
    "scanf",
    "setbuf",
    "setjmp",
    "setlocale",
    "setvbuf",
    "setvbuf",
    "signal",
    "sinh",
    "sin",
    "sprintf",
    "sqrt",
    "srand",
    "sscanf",
    "strcat",
    "strchr",
    "strcmp",
    "strcmp",
    "strcoll",
    "strcpy",
    "strcspn",
    "strerror",
    "strftime",
    "strlen",
    "strncat",
    "strncmp",
    "strncpy",
    "strpbrk",
    "strrchr",
    "strspn",
    "strstr",
    "strtod",
    "strtok",
    "strtol",
    "strtoul",
    "strxfrm",
    "swprintf",
    "swscanf",
    "system",
    "tanh",
    "tan",
    "time",
    "tmpfile",
    "tmpnam",
    "tolower",
    "toupper",
    "ungetc",
    "ungetwc",
    "va_arg",
    "va_end",
    "va_start",
    "vfprintf",
    "vfwprintf",
    "vprintf",
    "vsprintf",
    "vswprintf",
    "vwprintf",
    "wcrtomb",
    "wcscat",
    "wcschr",
    "wcscmp",
    "wcscoll",
    "wcscpy",
    "wcscspn",
    "wcsftime",
    "wcslen",
    "wcsncat",
    "wcsncmp",
    "wcsncpy",
    "wcspbrk",
    "wcsrchr",
    "wcsrtombs",
    "wcsspn",
    "wcsstr",
    "wcstod",
    "wcstok",
    "wcstol",
    "wcstombs",
    "wcstoul",
    "wcsxfrm",
    "wctob",
    "wctomb",
    "wmemchr",
    "wmemcmp",
    "wmemcpy",
    "wmemmove",
    "wmemset",
    "wprintf",
    "wscanf"
]

func isCTRIGRAPH(str: String): Bool {
    if (str == "??=" || str == "??(" || str == "??)" || str == "??/" || str == "??'" || str == "??<" || str == "??>" || str == "??!" || str == "??-") {
        return true
    }
    return false
}

func isCFunctionNames(str: String): Bool {
    for (funcStr in cFunctionNames) {
        if (funcStr == str) {
            return true
        }
    }
    return false
}

func getCTokenFromStr(str: String, name: String): CTOKEN {
    let cNameStr: String = name
    let cTypeStr: String = str

    var token: CTOKEN = match (cTypeStr) {
        // NUMBER
        case "number_literal" => CTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "auto" => CTOKEN.AUTO
        case "break" => CTOKEN.BREAK
        case "case" => CTOKEN.CASE
        case "const" => CTOKEN.CONST
        case "continue" => CTOKEN.CONTINUE
        case "default" => CTOKEN.DEFAULT
        case "do" => CTOKEN.DO
        case "else" => CTOKEN.ELSE
        case "enum" => CTOKEN.ENUM
        case "extern" => CTOKEN.EXTERN
        case "for" => CTOKEN.FOR
        case "goto" => CTOKEN.GOTO
        case "if" => CTOKEN.IF
        case "register" => CTOKEN.REGISTER
        case "sizeof" => CTOKEN.SIZEOF
        case "static" => CTOKEN.STATIC
        case "struct" => CTOKEN.STRUCT
        case "switch" => CTOKEN.SWITCH
        case "typedef" => CTOKEN.TYPEDEF
        case "union" => CTOKEN.UNION
        case "volatile" => CTOKEN.VOLATILE
        case "while" => CTOKEN.WHILE
        case "return" => CTOKEN.RETURN
        case "restrict" => CTOKEN.RESTRICT
        case "asm" => CTOKEN.ASM

        case "NULL" => CTOKEN.NULL
        case "true" => CTOKEN.TRUE
        case "false" => CTOKEN.FALSE

        // TYPE
        case "long" => CTOKEN.LONG
        case "short" => CTOKEN.SHORT
        case "signed" => CTOKEN.SIGNED
        case "unsigned" => CTOKEN.UNSIGNED
        case "primitive_type" => CTOKEN.PRIMITIVE_TYPE
        case "type_identifier" => CTOKEN.TYPE_IDENTIFIER

        case "=" => CTOKEN.EQ
        case "+" => CTOKEN.PLUS
        case "-" => CTOKEN.MINUS
        case "*" => CTOKEN.MULT
        case "/" => CTOKEN.DIV
        case "%" => CTOKEN.MOD
        case "~" => CTOKEN.TILDA
        case "<" => CTOKEN.LT
        case ">" => CTOKEN.GT
        case "<<" => CTOKEN.LTLT
        case ">>" => CTOKEN.GTGT
        case "==" => CTOKEN.EQEQ
        case "+=" => CTOKEN.PLUSEQ
        case "-=" => CTOKEN.MINUSEQ
        case "*=" => CTOKEN.MULTEQ
        case "/=" => CTOKEN.DIVEQ
        case "%=" => CTOKEN.MODEQ
        case "&=" => CTOKEN.ANDEQ
        case "|=" => CTOKEN.OREQ
        case "^=" => CTOKEN.XOREQ
        case ">=" => CTOKEN.GTEQ
        case "<=" => CTOKEN.LTEQ
        case "!=" => CTOKEN.NOTEQ
        case ">>=" => CTOKEN.GTGTEQ
        case "<<=" => CTOKEN.LTLTEQ
        case "^" => CTOKEN.XOR
        case "&" => CTOKEN.AND
        case "&&" => CTOKEN.ANDAND
        case "|" => CTOKEN.OR
        case "||" => CTOKEN.OROR
        case "?" => CTOKEN.QUEST
        case ":" => CTOKEN.COLON
        case "," => CTOKEN.COMMA
        case "!" => CTOKEN.NOT
        case "++" => CTOKEN.PLUSPLUS
        case "--" => CTOKEN.MINUSMINUS
        case "." => CTOKEN.DOT
        case ";" => CTOKEN.SEMICOLON
        case "(" => CTOKEN.LPAREN
        case ")" => CTOKEN.RPAREN
        case "{" => CTOKEN.LBRACE
        case "}" => CTOKEN.RBRACE
        case "[" => CTOKEN.LBRACK
        case "]" => CTOKEN.RBRACK
        case "[[" => CTOKEN.LBRACK_LBRACK
        case "]]" => CTOKEN.RBRACK_RBRACK

        case "#include" | "#define" | "#if" | "#endif" | "#ifdef" | "#ifndef" | "#else" | "#elif" | "#elifdef" | "#elifndef" | "preproc_directive" | "defined" => CTOKEN.PREPROCESSOR

        case "comment" => CTOKEN.COMMENT

        case "preproc_include_token2" | "preproc_arg" | "'" | "character" | "\"" | "string_content" | "system_lib_string" | "char_literal" | "concatenated_string" | "string_literal" => CTOKEN.QUOTED_STRING

        case "\n" | "escape_sequence" => CTOKEN.WHITESPACE

        case "__attribute__" | "__declspec" | "__based" | "__cdecl" | "__clrcall" | "__stdcall" | "__fastcall" | "__thiscall" | "__vectorcall" | "__try" | "__except" | "__finally" | "__leave" | "__alignof__" | "__alignof" | "_alignof" | "_Alignof" | "_Generic" | "field_identifier" => CTOKEN.IDENTIFIER

        case "offsetof" => CTOKEN.FUNCTION

        case _ => CTOKEN.NONE
    }

    match (token) {
        case CTOKEN.NONE => {
            => if (isCFunctionNames(cNameStr)) {
                return CTOKEN.FUNCTION
            } else if (isCTRIGRAPH(cNameStr)) {
                return CTOKEN.TRIGRAPH
            } else if (cNameStr == "__DATE__") {
                return CTOKEN.__DATE__
            } else if (cNameStr == "__TIME__") {
                return CTOKEN.__TIME__
            } else if (cNameStr == "__FILE__") {
                return CTOKEN.__FILE__
            } else if (cNameStr == "__LINE__") {
                return CTOKEN.__LINE__
            } else if (cNameStr == "__STDC__") {
                return CTOKEN.__STDC__
            } else if (cNameStr == "EOF") {
                return CTOKEN.EOF
            } else if (cTypeStr == "identifier") {
                return CTOKEN.IDENTIFIER
            } else {
                return CTOKEN.BAD_CHARACTER
            }
        }()
        case _ => token
    }
}
