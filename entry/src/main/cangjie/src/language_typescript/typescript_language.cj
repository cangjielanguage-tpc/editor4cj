package language_typescript

import language_base.*
import language_base.styler.*
import language_typescript.lexer.*

public class TypescriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return TypescriptStyler(this.languageName)
    }
}