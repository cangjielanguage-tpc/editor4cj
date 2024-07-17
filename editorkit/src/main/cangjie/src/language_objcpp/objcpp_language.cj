/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp

internal import language_base.*
internal import language_base.styler.*
internal import language_objcpp.lexer.*

public class ObjCppLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        ObjCppStyler(this.languageName)
    }
}