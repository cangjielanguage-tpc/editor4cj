package editorkit.language_java

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_java.lexer.*

public class JavaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return JavaStyler(this.languageName)
    }
}