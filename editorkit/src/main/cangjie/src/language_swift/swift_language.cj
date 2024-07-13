/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package language_swift

import language_base.*
import language_base.styler.*
import language_swift.lexer.*

public class SwiftLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return SwiftStyler(this.languageName)
    }
}