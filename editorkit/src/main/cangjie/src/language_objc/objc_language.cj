/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objc

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_objc.lexer.*

public class ObjCLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        ObjCStyler(this.languageName)
    }
}