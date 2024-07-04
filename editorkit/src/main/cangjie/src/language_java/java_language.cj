package editorkit.language_java

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_java.lexer.*

public class JavaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return JavaStyler(this.languageName)
    }
}