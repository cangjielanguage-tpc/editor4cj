package editorkit.language_typescript

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_typescript.lexer.*

public class TypescriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return TypescriptStyler(this.languageName)
    }
}