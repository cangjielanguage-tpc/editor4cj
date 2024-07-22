/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

public class Languages {
    public static func C(): CPointer<Unit> {
        unsafe { tree_sitter_c() }
    }

    public static func Cangjie(): CPointer<Unit> {
        unsafe { tree_sitter_char() }
    }

    public static func Kotlin(): CPointer<Unit> {
        unsafe { tree_sitter_kotlin() }
    }

    public static func Java(): CPointer<Unit> {
        unsafe { tree_sitter_java() }
    }

    public static func Go(): CPointer<Unit> {
        unsafe { tree_sitter_go() }
    }

    public static func Swift(): CPointer<Unit> {
        unsafe { tree_sitter_swift() }
    }

    public static func Cpp(): CPointer<Unit> {
        unsafe { tree_sitter_cpp() }
    }

    public static func CSharp(): CPointer<Unit> {
        unsafe { tree_sitter_c_sharp() }
    }

    public static func Javascript(): CPointer<Unit> {
        unsafe { tree_sitter_javascript() }
    }

    public static func Typescript(): CPointer<Unit> {
        unsafe { tree_sitter_tsx() }
    }

    public static func Rust(): CPointer<Unit> {
        unsafe { tree_sitter_rust() }
    }

    public static func Python(): CPointer<Unit> {
        unsafe { tree_sitter_python() }
    }

    public static func Php(): CPointer<Unit> {
        unsafe { tree_sitter_php() }
    }

    public static func Ruby(): CPointer<Unit> {
        unsafe { tree_sitter_ruby() }
    }

    public static func Sql(): CPointer<Unit> {
        unsafe { tree_sitter_sql() }
    }

    public static func Lua(): CPointer<Unit> {
        unsafe { tree_sitter_lua() }
    }

    public static func Dart(): CPointer<Unit> {
        unsafe { tree_sitter_dart() }
    }

    public static func Elixir(): CPointer<Unit> {
        unsafe { tree_sitter_elixir() }
    }

    public static func Erlang(): CPointer<Unit> {
        unsafe { tree_sitter_erlang() }
    }

    public static func Scala(): CPointer<Unit> {
        unsafe { tree_sitter_scala() }
    }

    public static func Html(): CPointer<Unit> {
        unsafe { tree_sitter_html() }
    }

    public static func Bash(): CPointer<Unit> {
        unsafe { tree_sitter_bash() }
    }

    public static func Racket(): CPointer<Unit> {
        unsafe { tree_sitter_racket() }
    }

    public static func Objc(): CPointer<Unit> {
        unsafe { tree_sitter_objc() }
    }

    public static func Objcpp(): CPointer<Unit> {
        unsafe { tree_sitter_objcpp() }
    }

    public static func Haskell(): CPointer<Unit> {
        unsafe { tree_sitter_haskell() }
    }

    public static func Perl(): CPointer<Unit> {
        unsafe { tree_sitter_perl() }
    }

    public static func R(): CPointer<Unit> {
        unsafe { tree_sitter_r() }
    }
}