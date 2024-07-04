package editorkit.language_go

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_go.lexer.*

public class GoLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return GoStyler(this.languageName)
    }
}