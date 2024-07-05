package editorkit.language_dart

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_dart.lexer.*

public class DartLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        DartStyler(this.languageName)
    }
}