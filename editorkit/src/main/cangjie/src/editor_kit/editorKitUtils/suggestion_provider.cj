package editorkit.editor_kit.editorKitUtils

internal import std.collection.*

public class SuggestionProvider {
    private var wordsManager: WordsManager

    public init() {
        this.wordsManager = WordsManager()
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