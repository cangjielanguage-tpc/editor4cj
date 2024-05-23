package language_javascript

import language_base.*
import language_base.styler.*
import language_javascript.lexer.*

public class JavascriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return JavascriptStyler(this.languageName)
    }
}