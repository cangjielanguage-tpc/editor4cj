package language_csharp

import language_base.*
import language_base.styler.*
import language_csharp.lexer.*

public class CSharpLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return CSharpStyler(this.languageName)
    }
}