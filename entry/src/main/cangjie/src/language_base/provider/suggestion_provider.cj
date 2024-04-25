/**
 * Created on 2024/4/22
 */
package language_base.provider

from std import collection.*
import editor_kit.editorKitUtils.*

public interface SuggestionProvider {

    func getFilter(suffix:String): HashSet<String>
    func processAllLines(lines: ArrayList<LineInfo>): Unit
    func processLine(lineNumber: Int64, lineText: String): Unit
}