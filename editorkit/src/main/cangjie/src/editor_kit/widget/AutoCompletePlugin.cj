/**
 * Created on 2024/4/22
 */
package editor_kit.widget

import language_base.provider.*
import editor_kit.editorKitUtils.*

public class AutoCompletePlugin {
    private var languageName: String
    private var provider: SuggestionProvider

    public init() {
        this.languageName = "c"
        this.provider = CProvider(languageName)
    }

    private func onLanguageChanged(languageName: String) {
        if (this.languageName != languageName) {
            this.languageName = languageName
            this.provider = match(languageName) {
               case "C" => CProvider(languageName)
               case "Cangjie" => CJProvider(languageName)
               case "Go" => GoProvider(languageName)
               case "Java" => JavaProvider(languageName)
               case "Kotlin" => KotlinProvider(languageName)
               case "Swift" => SwiftProvider(languageName)
               case "Python" => PythonProvider(languageName)
               case "Python3" => PythonProvider(languageName)
               case "Rust" => RustProvider(languageName)
               case "JavaScript" => JavascriptProvider(languageName)
               case "TypeScript" => TypescriptProvider(languageName)
               case "C#" => CSharpProvider(languageName)
               case "C++" => CppProvider(languageName)
               case _ => CProvider(languageName)
            }
        }
    }

    public func autoComplete(valid: Bool, runeArray: Array<Char>, languageName: String, lineStart: Int64, lineEnd: Int64,
                             suffix: String, lines: ArrayList<LineInfo>, lineNumber: Int64): HashSet<String> {
        this.onLanguageChanged(languageName)
        var completeLists = HashSet<String>()

        // 全量或增量更新lineMap
        if(lineEnd- lineStart == runeArray.size) {
            provider.processAllLines(lines)
        } else {
            provider.processLine(lineNumber, lines[lineNumber].getValue())
        }

        if(valid) {
            //进行补全项过滤
            completeLists = provider.getFilter(suffix)
        }
        return completeLists
    }
}