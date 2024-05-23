package language_base.styler

from std import collection.*
import language_base.model.*
import treesitter.*

public interface LanguageStyler {
    func execute(spansValue: String, oldTree: Tree, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult>

}