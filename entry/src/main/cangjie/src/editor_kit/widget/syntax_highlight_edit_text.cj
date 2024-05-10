package editor_kit.widget

import language_base.model.*
import language_base.*
import language_c.*
import language_cj.*
import language_go.*
import language_java.*
import language_kotlin.*
import language_swift.*
import language_python.*
import language_rust.*
import language_cpp.*
import language_csharp.*
import language_javascript.*
import language_typescript.*
import editor_kit.utils.*
from std import collection.*
from std import time.*
from std import core.Future
from ohos import base.*
from ohos import component.*
from ohos import concurrency.*
import treesitter.*

public class SyntaxHighlightEditText {
    private var languageName: String
    private var language: Language
    private var themeName: String
    private var editorTheme: EditorTheme
    private var task: Future<Unit>

    public init() {
        this.languageName = "C"
        this.language = CLanguage(languageName)
        this.themeName = "DARCULA"
        this.editorTheme = EditorTheme(themeName)
        this.task = spawn { => }
    }

    private func onEditorThemeChanged(themeName: String) {
        if (this.themeName != themeName) {
            this.themeName = themeName
            this.editorTheme = EditorTheme(themeName)
        }
    }

    private func onLanguageChanged(languageName: String) {
        if (this.languageName != languageName) {
            this.languageName = languageName
            this.language = match(languageName) {
               case "C" => CLanguage(languageName)
               case "Cangjie" => CJLanguage(languageName)
               case "Go" => GoLanguage(languageName)
               case "Java" => JavaLanguage(languageName)
               case "Kotlin" => KotlinLanguage(languageName)
               case "Swift" => SwiftLanguage(languageName)
               case "Python" => PythonLanguage(languageName)
               case "Python3" => PythonLanguage(languageName)
               case "Rust" => RustLanguage(languageName)
               case "JavaScript" => JavascriptLanguage(languageName)
               case "TypeScript" => TypescriptLanguage(languageName)
               case "C#" => CSharpLanguage(languageName)
               case "C++" => CppLanguage(languageName)
               case _ => CLanguage(languageName)
            }
        }
    }

    private func updateSyntaxHighlighting(controller: RichEditorController, themeName: String, fontSize: Length, spanValue: String, processedHighlightResults: ArrayList<TokenColorInfo>, lineRange: (Int64, Int64)) {
        let lineStart = lineRange[0]
        let lineEnd = lineRange[1]
        if (lineEnd - lineStart <= 0) {
            return
        }

        controller.updateSpanStyle(
            start: Int32(lineStart),
            end: Int32(lineEnd),
            textStyle: RichEditorTextStyle(
                fontSize: fontSize,
                fontColor: Color(UInt32(0X000000)),
            )
        )

        for (item in processedHighlightResults) {
            controller.updateSpanStyle(
                start: item.getStart(),
                end: item.getEnd(),
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: Color(item.getColor()),
                )
            )
        }
    }

    private func isRemovePlaceholders(spanValue: String, start: Int32, end: Int32): Bool {
        if (start >= end) {
            return true
        }

        var runeArr = spanValue.toRuneArray()
        for (i in Int64(start)..Int64(end)) {
            if (runeArr[i] == ' ' || runeArr[i] == '\n') {
                continue
            } else {
                return false
            }
        }

        return true
    }

    private func processHighlightResults(spanValue: String, syntaxHighlightResults: ArrayList<SyntaxHighlightResult>): ArrayList<TokenColorInfo> {
    	var tokenColorArr = ArrayList<TokenColorInfo>()
        for(syntaxHighlightResult in syntaxHighlightResults) {
            var textColor: Int32 = match(syntaxHighlightResult.tokenType) {
                                        case TokenType.NUMBER => editorTheme.numberColor
                                        case TokenType.OPERATOR => editorTheme.operatorColor
                                        case TokenType.KEYWORD => editorTheme.keywordColor
                                        case TokenType.TYPE => editorTheme.typeColor
                                        case TokenType.LANG_CONST => editorTheme.langConstColor
                                        case TokenType.PREPROCESSOR => editorTheme.preprocessorColor
                                        case TokenType.VARIABLE => editorTheme.variableColor
                                        case TokenType.METHOD => editorTheme.methodColor
                                        case TokenType.STRING => editorTheme.stringColor
                                        case TokenType.COMMENT => editorTheme.commentColor
                                        case TokenType.TAG => editorTheme.tagColor
                                        case TokenType.TAG_NAME => editorTheme.tagNameColor
                                        case TokenType.ATTR_NAME => editorTheme.attrNameColor
                                        case TokenType.ATTR_VALUE => editorTheme.attrValueColor
                                        case TokenType.ENTITY_REF => editorTheme.entityRefColor
                                        case TokenType.DEFAULT => 0X000000
            }
            if (textColor != 0X000000 && syntaxHighlightResult.end - syntaxHighlightResult.start > 0) {
                tokenColorArr.append(TokenColorInfo(Int32(syntaxHighlightResult.start), Int32(syntaxHighlightResult.end), UInt32(textColor)))
            }

        }

        tokenColorArr.sortBy(stable: true) {
            lhs: TokenColorInfo, rhs: TokenColorInfo =>
            if (lhs.getEnd() < rhs.getEnd()) { Ordering.LT }
            else if (lhs.getEnd() > rhs.getEnd()) { Ordering.GT }
            return Ordering.EQ
        }

        var newColorArr = ArrayList<TokenColorInfo>()
        for (i in 0..tokenColorArr.size) {
            if (i != 0 && tokenColorArr[i].getColor() == newColorArr[newColorArr.size - 1].getColor() && tokenColorArr[i].getStart() <= newColorArr[newColorArr.size - 1].getEnd()) {
                newColorArr[newColorArr.size - 1].setEnd(tokenColorArr[i].getEnd())
            } else {
                newColorArr.append(tokenColorArr[i])
            }
        }

        // Remove placeholders
        var removePlaceholders = ArrayList<TokenColorInfo>()
        for (i in 0..newColorArr.size) {
            if (i != 0 && newColorArr[i].getColor() == removePlaceholders[removePlaceholders.size - 1].getColor() && isRemovePlaceholders(spanValue, removePlaceholders[removePlaceholders.size - 1].getEnd()+1, newColorArr[i].getStart())) {
                removePlaceholders[removePlaceholders.size - 1].setEnd(newColorArr[i].getEnd())
            } else {
                removePlaceholders.append(newColorArr[i])
            }
        }

        removePlaceholders
    }

    public func syntaxHighlight(spanValue: String, languageName: String, themeName: String, fontSize: Length, controller: RichEditorController, lineRange: (Int64, Int64)) {
        this.task.cancel()
        if (languageName == "Others") {
            controller.updateSpanStyle(
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: Color(UInt32(0X000000)),
                )
            )
            return
        }
        this.onLanguageChanged(languageName)
        this.onEditorThemeChanged(themeName)
        let lineStart = lineRange[0]
        let lineEnd = lineRange[1]

        let newThread = spawn { =>
            try {
                let highlightResults = language.getStyler().execute(spanValue, lineStart, lineEnd)
                let processedResults = processHighlightResults(spanValue, highlightResults)
                let curThread = Thread.currentThread
                if (!curThread.hasPendingCancellation && processedResults.size > 0) {
                    launch {
                        if (!curThread.hasPendingCancellation) {
                            updateSyntaxHighlighting(controller, themeName, fontSize, spanValue, processedResults, lineRange)
                        }
                    }
                }
            } catch (e: Exception) {
                AppLog.info("syntaxHighlight exception: ${e}")
            }
        }
        this.task = newThread
    }
}
