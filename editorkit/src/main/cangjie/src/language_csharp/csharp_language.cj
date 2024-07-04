package editorkit.language_csharp

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_csharp.lexer.*

public class CSharpLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CSharpStyler(this.languageName)
    }
}