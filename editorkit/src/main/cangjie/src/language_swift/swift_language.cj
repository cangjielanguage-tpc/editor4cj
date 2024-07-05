package editorkit.language_swift

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_swift.lexer.*

public class SwiftLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return SwiftStyler(this.languageName)
    }
}