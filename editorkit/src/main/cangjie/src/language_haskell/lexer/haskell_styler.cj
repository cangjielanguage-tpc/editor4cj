/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell.lexer

internal import std.collection.*
internal import editorkit.language_base.model.*
internal import editorkit.language_base.styler.*
internal import editorkit.treesitter.*

public class HaskellStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let haskellProcessor = HaskellProcessor()
        haskellProcessor.execute(spansValue, oldTree)
        var lexer = haskellProcessor.getTokenList()
        return ArrayList<SyntaxHighlightResult>()
    }
}