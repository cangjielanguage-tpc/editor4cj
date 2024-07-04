package editorkit.language_typescript

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_typescript.lexer.*

public class TypescriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return TypescriptStyler(this.languageName)
    }
}