/**
 * Created on 2024/4/22
 */
package language_typescript

import language_base.provider.*
import editor_kit.editorKitUtils.*
from std import collection.*

public class TypescriptProvider <: SuggestionProvider {
    private var wordsManager: WordsManager
    private var languageName: String

    public init(languageName: String) {
        this.wordsManager = WordsManager()
        this.languageName = languageName
    }

    public func getFilter(suffix:String): HashSet<String> {
        return wordsManager.getFilter(suffix)
    }

    public func processAllLines(lines: ArrayList<LineInfo>) {
        wordsManager.processAllLines(lines)
    }

    public func processLine(lineNumber: Int64, lineText: String) {
        wordsManager.processLine(lineNumber, lineText)
    }
}