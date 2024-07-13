/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package language_java

import language_base.*
import language_base.styler.*
import language_java.lexer.*

public class JavaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return JavaStyler(this.languageName)
    }
}