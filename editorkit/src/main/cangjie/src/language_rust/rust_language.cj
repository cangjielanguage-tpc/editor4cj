package editorkit.language_rust

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_rust.lexer.*

public class RustLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return RustStyler(this.languageName)
    }
}