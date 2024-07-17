/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket

internal import language_base.*
internal import language_base.styler.*
internal import language_racket.lexer.*

public class RacketLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        RacketStyler(this.languageName)
    }
}