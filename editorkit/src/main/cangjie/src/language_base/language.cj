package editorkit.language_base

internal import editorkit.language_base.styler.*

public interface Language {
    func getStyler(): LanguageStyler
}



