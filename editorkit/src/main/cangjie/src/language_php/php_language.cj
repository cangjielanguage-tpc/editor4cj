package editorkit.language_php

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_php.lexer.*

public class PhpLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        PhpStyler(this.languageName)
    }
}