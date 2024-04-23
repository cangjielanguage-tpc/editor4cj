package language_rust

import language_base.*
import language_base.styler.*
import language_rust.lexer.*

public class RustLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return RustStyler(this.languageName)
    }
}