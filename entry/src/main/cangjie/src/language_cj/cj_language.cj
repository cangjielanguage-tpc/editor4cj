package language_cj

import language_base.*
import language_base.styler.*
import language_cj.lexer.*

public class CJLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CJStyler(this.languageName)
    }
}