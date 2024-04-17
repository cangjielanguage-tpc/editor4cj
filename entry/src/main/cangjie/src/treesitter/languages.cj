/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package treesitter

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
}