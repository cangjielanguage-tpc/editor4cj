package editor_kit

from ohos import base.*
from ohos import component.*
from ohos import measure.*
from ohos import pasteboard.*
from ohos import state_manage.*
from ohos import state_macro_manage.*
from std import collection.*
from std import math.*
from std import time.*
import editor_kit.widget.*
import editor_kit.editorKitUtils.*
import treesitter.*

@Component
public class EditorKit {
    /*
     * 创建高亮实例
     */
    var editor: SyntaxHighlightEditText = SyntaxHighlightEditText()

    /*
     * 初始化 richEditor 控制器
     */
    let controller = RichEditorController()

    /*
     * 初始化 scroll 控制器
     */
    private let scroller = Scroller()

    /*
     * editorKit 组件高度
     */
    @Link var subHeight: Float64

    /*
     * editorKit 组件宽度
     */
    @Link var subWidth: Float64

    /*
     * 创建字体变量，父组件提供的变量进行初始化。监控 fontSize 变化，触发组件刷新
     */
    @Link @Watch[fontSizeUpdate] var fontSize: FONTSIEZETYPE

    /*
     * 创建主题变量，父组件提供的变量进行初始化。监控 themeName 变化，触发组件刷新
     */
    @Link @Watch[themeNameUpdate] var themeName: THEMENAMETYPE

    /*
     * 创建语言变量，父组件提供的变量进行初始化。监控 language 变化，触发模板更新，组件刷新
     */
    @Link var language: LANGUAGETYPE
    @Link @Watch[templateUpdate] var template: String

    // 当前文本编辑器内文本（全量文本，实时更新）
    @Link var text: String

    /*
     * 创建自动缩进长度变量，父组件提供的变量进行初始化。
     */
    @Link var tabLen: TABLENTYPE

    // 记录文本真实占据行数信息
    @State var lineHeightArray: ObservedArrayList<Int64> = ObservedArrayList<Int64>()

    // 行号区域宽度
    @State var textCompWidth = 0.0

    // 行号区域高度
    @State var textCompHeight = 0.0

    private var spanHeight = 0.0

    private var padLen = 3.0

    private var fontsizeChange = false

    private var preLanguage: String = ""

    // 记录文本编辑器中光标位置
    private var position: Int32 = 0

    // 记录文本编辑器文本的行数
    private var lineCount = 0

    // 记录文本编辑器行的具体信息
    private var lines: ArrayList<LineInfo> = ArrayList<LineInfo>()

    // 记录当前文本编辑器中文本信息（文本内容，位置，样式 ... ）
    private var spansValue: ArrayList<RichEditorSpanResult> =  ArrayList<RichEditorSpanResult>()

    // Map<language, text>，代码编辑器缓存，如果是空的就选取模板，如有不是空的，就把当前的值放上来
    private var cacheTextMap: HashMap<String, String> = HashMap<String, String>()

    private var deleteoffset: Int32 = 0
    private var deleteValue: String = ""

    private var insertValue: String = ""
    private var insertOffset: Int32 = 0

    private var start: Int32 = 0
    private var end: Int32 = 0

    private var originTime: Duration = DateTime.now().toUnixTimeStamp()

    public func render() {
        Scroll(this.scroller) {
            Flex(FlexParams(alignItems: ItemAlign.Start)) {
                Text("") {
                    ForEach(lineHeightArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Span("${idx + 1}\n")
                            .fontColor(Color.GRAY)
                        ForEach(createArray(item-1), itemGeneratorFunc: {item1: Int64, idx1: Int64 =>
                            Span(" \n")
                        })
                    })
                }
                    .textAlign(TextAlign.End)
                    .fontSize(convertFontSize(fontSize).vp)
                    .align(Alignment.Top)
                    .padding(top: 0.0, left: 0.0, right: padLen, bottom: 0.0)
                    .width(textCompWidth + padLen)
                    .height(textCompHeight)
                    .backgroundColor(0xfafafa)
                Divider()
                    .height(textCompHeight)
                    .width(1)
                    .vertical(true)
                    .color(Color.GRAY)
                    .opacity(0)
                RichEditor(controller)
                    .padding(top: 0.0, left: padLen, right: 0.0, bottom: 0.0)
                    .width(subWidth - textCompWidth - 1.0 - padLen)
                    .onReady({ =>
                        controller.addTextSpan(
                            value: template,
                            options: RichEditorTextSpanOptions(
                                style: RichEditorTextStyle(
                                    fontColor: Color(0X000000),
                                    fontSize: convertFontSize(fontSize).vp,
                                )
                            )
                        )
                        getFullText()
                        getLines()
                        updateEditorSpanStyle()
                        preLanguage = convertLanguage(language)
                    })
                    .onSelect({value: RichEditorSelection =>
                        start = value.selection[0];
                        end = value.selection[1];
                    })
                    .aboutToIMEInput({value: RichEditorInsertValue =>
                        insertValue = value.insertValue
                        insertOffset = value.insertOffset
                        return true
                    })
                    .onIMEInputComplete({ value: RichEditorTextSpanResult =>
                        getFullText(spanResult: value)
                        getLines()
                        if (insertValue == "\n") {
                            completeIndentation()
                        }

                        if (value.value != "\n") {
                            updateEditorSpanStyle(index: insertOffset)
                        }
                    })
                    .aboutToDelete({ value: RichEditorDeleteValue =>
                        deleteoffset = value.offset
                        match(value.richEditorDeleteSpans[0].spanType) {
                            case TEXT =>
                                if (value.richEditorDeleteSpans.size == 1) {
                                    deleteValue = value.richEditorDeleteSpans[0].textResult.getOrThrow().value
                                }
                            case IMAGE => ()
                        }
                        return true
                    })
                    .onDeleteComplete({  =>
                        var newTime = DateTime.now().toUnixTimeStamp()
                        if (newTime-originTime < 50 * Duration.millisecond) {
                            originTime = newTime
                            getFullText()
                            getLines()
                            return
                        }
                        originTime = newTime
                        getFullText()
                        getLines()
                        updateEditorSpanStyle(index: deleteoffset)
                    })
                    .onPaste({ event: PasteEvent =>
                        event.preventDefault()

                        let systemPasteboard: SystemPasteboard = getSystemPasteboard()
                        let pasteData = systemPasteboard.getData()
                        let count: Int64 = pasteData.getRecordCount();
                        var textAll: String = ""
                        for (i in 0..count) {
                            textAll += pasteData.getRecord(Int32(i)).toPlainText()
                        }

                        let copy_start = start
                        let copy_end = end
                        controller.deleteSpans(
                          start: start,
                          end: end
                        )

                        controller.addTextSpan(
                            value: textAll,
                            options: RichEditorTextSpanOptions(
                                offset: copy_start,
                                style: RichEditorTextStyle(
                                    fontColor: Color(0X000000),
                                    fontSize:  convertFontSize(fontSize).vp,
                                    ),
                                )
                        )

                        getFullText()
                        getLines()
                        updateEditorSpanStyle()
                        controller.setCaretOffset(Int64(copy_start))
                })
            }

        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.On)
        .height(subHeight)
        .width(subWidth)
    }

    /*
     * 获取长度是 num，元素为 0 的数组
     */
    private func createArray(num: Int64) {
        let tempArray = Array(num, item: 0)
        return ArrayList<Int64>(tempArray)
    }

    /*
     * 更新字体的大小，文本全量更新
     */
    private func fontSizeUpdate() {
        fontsizeChange = true
        getFullText()
        getLines()
        updateEditorSpanStyle()
        fontsizeChange = false
    }

    /*
     * 更新主题，文本高亮全量更新
     */
    private func themeNameUpdate() {
        getFullText()
        getLines()
        updateEditorSpanStyle()
    }

    /*
     * language变化 -> 保存当前文本 -> 清空编辑器 -> 添加新的文本
     */
    private func templateUpdate(): Unit {
        getFullText()
        var lang = convertLanguage(language)
        if (cacheTextMap.contains(preLanguage)) {
            cacheTextMap[preLanguage] = text
        } else {
            cacheTextMap.put(preLanguage, text)
        }

        if (lang != preLanguage) {
            controller.deleteSpans()
            preLanguage = lang
        } else {
            return
        }

        match (cacheTextMap.get(lang)) {
            case Some(spansValue) =>
                controller.addTextSpan(
                    value: spansValue
                )
            case None =>
                controller.addTextSpan(
                    value: template,
                    options: RichEditorTextSpanOptions(
                        style: RichEditorTextStyle(
                            fontColor: Color(0X000000),
                            fontSize: convertFontSize(fontSize).vp,
                        )
                    )
                )
        }
        getFullText()
        getLines()
        updateEditorSpanStyle()
        return
    }

    /*
     * get the start and end position of lines need to be updated.
     */
    private func getLineInfo(text: String, index: Int32): ArrayList<Int64> {
        var id: Int32 = 0
        let runeArr = text.toRuneArray()
        var start = 0
        var end = text.size

        for (rune in runeArr) {
            if (id < index) {
                if (rune == '\n') {
                    start = Int64(id)
                }
            } else if (id > index) {
                if (rune == '\n') {
                    end = Int64(id)
                    break
                }
            }

            id = id + 1
        }
        return ArrayList<Int64>([start, end])
    }

    /*
     * 获取全量文本
     */
    private func getFullText(spanResult!: Option<RichEditorTextSpanResult> = None) {
        spansValue = controller.getSpans()
        var curText = ""
        for(i in 0..spansValue.size) {
            match(spansValue[i].spanType) {
                case TEXT =>
                    curText += spansValue[i].textResult.getOrThrow().value
                case IMAGE => ()
            }
        }
        if (let Some(span) <- spanResult) {
            if(span.value == "\n") {
                curText = curText[0..Int64(span.spanPosition.spanRange[0])] + "\n" + curText[Int64(span.spanPosition.spanRange[0])..]
            }
        }
        text = curText
    }

    /*
     * 用户输入完成后调用此方法，刷新组件
     * @param value {RichEditorTextSpanResult} information of input value
     */
    private func updateEditorSpanStyle(index!: Int32 = -1): Unit {
        var lineRange = ArrayList<Int64>([0, text.size])
        if (index > -1) {
            lineRange = getLineInfo(text, index)
        }
        editor.syntaxHighlight(text, convertLanguage(language), convertThemeName(themeName), convertFontSize(fontSize).vp, controller, (lineRange[0], lineRange[1]))
    }

    /*
     * 实现自动缩进功能
     */
    private func completeIndentation() {
        var result = excuteIndentation()
        var replacementValue = ""
        var newCursorPosition: Int32
        if (result[0] == "") {
            return
        } else {
            replacementValue = result[0]
        }
        if (result[1] == -1) {
            return
        } else {
            newCursorPosition = result[1]
        }
        controller.addTextSpan(
            value: replacementValue,
            options: RichEditorTextSpanOptions(
                offset: insertOffset + 1,
                style: RichEditorTextStyle(
                    fontColor: Color(0X000000),
                    fontSize: convertFontSize(fontSize).vp,
                    ),
                )
        )
        controller.setCaretOffset(Int64(newCursorPosition))
        // 更新了文本，需要重新计算全量文本以及行号
        getFullText()
        getLines()
    }

    /*
     * 生成新的插入文本以及鼠标位置
     */
    private func excuteIndentation(): (String, Int32) {
        var start = Int64(insertOffset)
        let runeArr = text.toRuneArray()
        var newIndent: String = ""
        var newCursorPosition = insertOffset
        if (insertValue == "\n") {
            var preLineIndentation = getIndentationForOffset()
            newIndent = preLineIndentation
            newCursorPosition = insertOffset + Int32(preLineIndentation.size) + 1
            var lang = convertLanguage(language) == "Python" || convertLanguage(language) == "Python3"
            if (!lang && start > 0 && "{" == runeArr[start-1].toString()) {
                newIndent += (" " * convertTabLen(tabLen))
                newCursorPosition = insertOffset + Int32(newIndent.size) + 1
            }
            if (!lang && start + 1 < runeArr.size && runeArr[start + 1].toString() == "}") {
                newIndent += ("\n" + preLineIndentation)
            }
            if (lang && start > 0 && ":" == runeArr[start-1].toString()) {
                newIndent += (" " * convertTabLen(tabLen))
                newCursorPosition = insertOffset + Int32(newIndent.size) + 1
            }
            return (newIndent.toString(), newCursorPosition)
        }
        return ("", -1)
    }

    /*
     * 获取上一行的缩进数量
     */
    private func getIndentationForOffset(): String {
        return getIndentationForLine(getLineForIndex())
    }

    /*
     * 获取当前用户输入的行上一行的缩进值
     */
    private func getIndentationForLine(line: Int64): String {
        var realLine = getLine(line)
        var start = convertByteToChar(realLine.getStart())
        var i = start
        let runeArr = text.toRuneArray()
        while (i < runeArr.size) {
            if (runeArr[i].toString() != " " || runeArr[i].toString() == "\n") {
                break
            }
            i++
        }
        return " " * (i - start)
    }

    /*
     * 获取当前用户输入的行的信息
     */
    private func getLine(line: Int64): LineInfo {
        if (line > -1 && line < lineCount) {
            return lines[line]
        }
        return LineInfo(0)
    }

    /*
     * 获取当前用户输入数据的行号
     */
    private func getLineForIndex(): Int64 {
        var index = convertCharToByte(Int64(insertOffset))
        var first = 0
        var last = lineCount - 1
        while (first < last) {
            var mid = (first + last) / 2
            if (index < getIndexForIndex(mid)) {
                last = mid
            } else if (index >= getIndexForIndex(mid) && index < getIndexForIndex(mid + 1)) {
                return mid
            } else {
                first = mid + 1
            }
        }
        return lineCount - 1
    }

    /*
     * 获取当前用户输入数据的行号起始位置
     */
    private func getIndexForIndex(line: Int64): Int64 {
        if (line >= lineCount) {
            return -1
        } else {
            return lines[line].getStart()
        }
    }

    /*
     * 计算当前文本编辑器内文本的行信息（行起始位置，value）
     */
    private func getLines() {
        var array = text.split("\n")
        var count = 0
        lines.clear()
        if (!fontsizeChange) {
            lineHeightArray.clear()
        }
        calcTextHeight()
        getTextCompWidth()
        for (i in 0..array.size) {
            lines.append(LineInfo(count))
            if (array.size == i + 1 ) {
                lines[i].setValue(array[i])
                count += array[i].size
            } else {
                lines[i].setValue(array[i] + "\n")
                count += (array[i].size + 1)
            }
            let res = calcTextSize(array[i])
            lines[i].setLineNo(res[0])
            if (!fontsizeChange) {
                lineHeightArray.append(res[0])
            }
            if (i == 0) {
                lines[i].setHeight(res[1])
            } else {
                lines[i].setHeight(res[1] + lines[i-1].getHeight())
            }
        }
        lineCount = array.size
        getHeight()
    }

    /**
     * 计算单行文本高度
     */
    private func calcTextHeight() {
        let context: CJMeasureContext = CJMeasureContext(textContent: "hello", fontWeight: "regular",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: subWidth.vp,
                                                        fontSize: convertFontSize(fontSize).vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        spanHeight = Measure.MeasureTextSize(context: context).height
    }

    /**
     * 计算文本高度，占用行数
     */
    private func calcTextSize(str: String): (Int64, Float64) {
        if (str == "") {
            return (1, spanHeight / 3.25)
        }
        let context: CJMeasureContext = CJMeasureContext(textContent: str, fontWeight: "regular",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: (subWidth- textCompWidth - 1.0 - padLen * 2.0).vp,
                                                        fontSize: convertFontSize(fontSize).vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        let contextHeight = Measure.MeasureTextSize(context: context).height
        let num = Int64(contextHeight / spanHeight)
        if (num == 0) {
            return (1, contextHeight / 3.25)
        } else {
            return (num, contextHeight / 3.25)
        }
    }

    /*
     * 获取行号宽度
     */
    private func getTextCompWidth() {
        var digitCount = 3
        var widestNumber = 0
        var widestWidth = 0.0

        if (lineCount > 999) {
            digitCount = 4
        }

        for (i in 0..10) {
            let context: CJMeasureContext = CJMeasureContext(textContent: i.toString(), fontWeight: "regular",
                                                            fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                            fontSize: convertFontSize(fontSize).vp, lineHeight: 0.vp,
                                                            baselineOffset: 0.vp, letterSpacing: 0.vp)
            let contextWidth = Measure.MeasureText(context: context)
            if (contextWidth > widestWidth) {
                widestWidth = contextWidth
                widestNumber = i
            }
        }
        let widestNumberContext: CJMeasureContext = CJMeasureContext(textContent: widestNumber.toString() * digitCount, fontWeight: "regular",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                        fontSize: convertFontSize(fontSize).vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        textCompWidth = ceil(Measure.MeasureText(context: widestNumberContext) / 3.25)
    }

    /*
     * 设置 editorKit 高度
     */
    private func getHeight() {
        var tempHeight = lines[lineCount-1].getHeight()
        if (tempHeight < subHeight) {
            textCompHeight = subHeight
        } else {
            textCompHeight = tempHeight
        }
    }

    /*
     * 字符转换字节方法
     */
    private func convertCharToByte(charIndex: Int64): Int64 {
        var idx: Int64 = 0   // char index
        var index: Int64 = 0    // byte index
        let runeArr = text.toRuneArray()   // char array

        for (rune in runeArr) {
            if (idx == charIndex) {
                return index
            }
            index += rune.toString().size
            idx = idx + 1
        }
        return text.size
    }

    /*
     * 字节转换字符方法
     */
    private func convertByteToChar(byteIndex: Int64): Int64 {
        var idx: Int64 = 0   // char index
        var index: Int64 = 0    // byte index
        let runeArr = text.toRuneArray()   // char array

        for (rune in runeArr) {
            if (index == byteIndex) {
                return idx
            }
            index += rune.toString().size
            idx = idx + 1
        }
        return runeArr.size
    }

}
