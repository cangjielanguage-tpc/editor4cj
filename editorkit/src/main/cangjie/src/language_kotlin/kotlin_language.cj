package editorkit.language_kotlin

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_kotlin.lexer.*

public class KotlinLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return KotlinStyler(this.languageName)
    }
}