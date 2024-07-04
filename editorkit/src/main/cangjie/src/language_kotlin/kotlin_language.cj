package editorkit.language_kotlin

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_kotlin.lexer.*

public class KotlinLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return KotlinStyler(this.languageName)
    }
}