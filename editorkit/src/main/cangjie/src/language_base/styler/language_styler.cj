/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.styler

internal import std.collection.*
internal import editorkit.language_base.model.*
internal import editorkit.treesitter.*

public interface LanguageStyler {
    func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult>

}