package editorkit.language_cj

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_cj.lexer.*

public class CJLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CJStyler(this.languageName)
    }
}