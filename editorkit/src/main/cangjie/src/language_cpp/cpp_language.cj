package editorkit.language_cpp

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_cpp.lexer.*

public class CppLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CppStyler(this.languageName)
    }
}