package language_go

import language_base.*
import language_base.styler.*
import language_go.lexer.*

public class GoLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return GoStyler(this.languageName)
    }
}