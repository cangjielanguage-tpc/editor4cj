package editorkit.language_javascript

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_javascript.lexer.*

public class JavascriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return JavascriptStyler(this.languageName)
    }
}