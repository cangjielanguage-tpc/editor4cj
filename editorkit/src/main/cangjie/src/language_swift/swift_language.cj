package editorkit.language_swift

import editorkit.language_base.*
import editorkit.language_base.styler.*
import editorkit.language_swift.lexer.*

public class SwiftLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        return SwiftStyler(this.languageName)
    }
}