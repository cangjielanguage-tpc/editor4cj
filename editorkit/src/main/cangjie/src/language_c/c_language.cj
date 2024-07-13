/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package language_c

import language_base.*
import language_base.styler.*
import language_c.lexer.*

public class CLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        CStyler(this.languageName)
    }
}