/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package language_cpp

import language_base.*
import language_base.styler.*
import language_cpp.lexer.*

public class CppLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CppStyler(this.languageName)
    }
}