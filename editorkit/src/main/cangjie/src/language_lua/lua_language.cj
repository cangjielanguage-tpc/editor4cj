package editorkit.language_lua

internal import editorkit.language_base.*
internal import editorkit.language_base.styler.*
internal import editorkit.language_lua.lexer.*

public class LuaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LanguageStyler {
        LuaStyler(this.languageName)
    }
}