/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_haskell.lexer.*

public class HaskellLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        HaskellStyler(this.languageName)
    }
}