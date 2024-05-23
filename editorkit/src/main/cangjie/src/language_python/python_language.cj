package language_python

import language_base.*
import language_base.styler.*
import language_python.lexer.*

public class PythonLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return PythonStyler(this.languageName)
    }
}