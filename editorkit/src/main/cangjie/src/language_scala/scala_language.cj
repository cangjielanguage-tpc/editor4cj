package editorkit.language_scala

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_scala.lexer.*

public class ScalaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        ScalaStyler(this.languageName)
    }
}