package editorkit.language_go

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_go.lexer.*

public class GoLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return GoStyler(this.languageName)
    }
}