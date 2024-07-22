/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_r

internal import language_base.*
internal import language_base.styler.*
internal import language_r.lexer.*

public class RLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        RStyler(this.languageName)
    }
}