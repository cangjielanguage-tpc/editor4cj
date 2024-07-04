package editorkit.language_c

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_c.lexer.*

public class CLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        CStyler(this.languageName)
    }
}