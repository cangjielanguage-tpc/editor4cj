package editorkit.language_base.styler

import std.collection.*
import editorkit.language_base.model.*
import editorkit.treesitter.*

public interface LanguageStyler {
    func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult>

}