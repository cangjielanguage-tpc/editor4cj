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
    private var TOKEN = "!@#$%^&*()_+-={}|[]:;'<>/<.? \r\n\t"

    /*
     * 创建高亮实例
     */
    var editor: SyntaxHighlightEditText = SyntaxHighlightEditText()

    /*
     * 创建自动补全实例
     */
    var autoComplete: AutoCompletePlugin = AutoCompletePlugin()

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

    private let padLen = 3.0

    private let dividerCompWidth = 1.0

    private var fontsizeChange = false

    private var preLanguage: String = ""

    // 记录文本编辑器中光标位置
    private var position: Int32 = 0

    private var tempIndex: Int32 =0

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

    @State var valid = false
    @State var suggestionList: ObservedArrayList<String> = ObservedArrayList<String>()

    private var suffix = ""

    private var scrollY: Float64 = 0.0
    private let listPadding = 8.0
    private let listStrokeWidth = 6.0

    private var popX = 0.0
    private var popY = 0.0

    public func render() {
        Scroll(this.scroller) {
            Flex(FlexParams(alignItems: ItemAlign.Start)) {
                if (valid) {
                    List() {
                        ForEach(suggestionList, itemGeneratorFunc: {item: String, index: Int64 =>
                            ListItem(){
                                Text(item)
                                    .fontSize(14.vp)
                                    .width(100.percent)
                                    .maxLines(1)
                                    .textOverflow(TextOverflow.Ellipsis)
                                    .textAlign(TextAlign.Start)
                                    .onClick({ event =>
                                        insertSuggestWord(item)
                                    })
                            }.editable(false)
                        })
                    }
                        .position(x: popX, y: popY)
                        .constraintSize(maxHeight: 340.px)
                        .padding(listPadding)
                        .width(subWidth / 2.0)
                        .zIndex(999)
                        .shadow(radius: 30)
                        .borderRadius(10)
                        .backgroundColor(Color.WHITE)
                        .divider(strokeWidth: listStrokeWidth.vp, color: Color.WHITE)
                        .listDirection(Axis.Vertical)
                        .chainAnimation(false)
                        .editMode(false)
                }
                Text("") {
                    ForEach(lineHeightArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Span("${idx + 1}\n")
                            .fontColor(Color.GRAY)
                        ForEach(createArray(item-1), itemGeneratorFunc: {item1: Int64, idx1: Int64 =>
                            Span(" \n")
                        })
                    })
                }
                    .width(textCompWidth + padLen)
                    .height(getCompHeight(textCompHeight, subHeight))
                    .padding(top: 0.0, left: 0.0, right: padLen, bottom: 0.0)
                    .fontSize(convertFontSize(fontSize).vp)
                    .textAlign(TextAlign.End)
                    .align(Alignment.Top)
                    .backgroundColor(0xfafafa)
                    .onTouch( {event =>
                        setPopWindowHidden()
                    })
                Divider()
                    .height(getCompHeight(textCompHeight, subHeight))
                    .width(dividerCompWidth)
                    .vertical(true)
                    .color(Color.GRAY)
                    .opacity(0)
                    .onTouch({ event =>
                        setPopWindowHidden()
                    })
                RichEditor(controller)
                    .onTouch({ event =>
                        setPopWindowHidden()
                    })
                    .padding(top: 0.0, left: padLen, right: 0.0, bottom: 0.0)
                    .width(subWidth - getCompWidth())
                    .onReady({ =>
                        initRichEditor()
                    })
                    .onSelect({value: RichEditorSelection =>
                        setPopWindowHidden()
                        start = value.selection[0];
                        end = value.selection[1];
                    })
                    .aboutToIMEInput({value: RichEditorInsertValue =>
                        setPopWindowHidden()
                        insertValue = value.insertValue
                        insertOffset = value.insertOffset
                        return true
                    })
                    .onIMEInputComplete({ value: RichEditorTextSpanResult =>
                        inputComplete(value)
                    })
                    .aboutToDelete({ value: RichEditorDeleteValue =>
                        setPopWindowHidden()
                        deleteoffset = value.offset
                        return true
                    })
                    .onDeleteComplete({  =>
                        deleteComplete()
                    })
                    .onPaste({ event: PasteEvent =>
                        manualPasteProcess(event)
                })
            }

        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.On)
        .height(subHeight)
        .width(subWidth)
        .onScroll({ offset =>
            setPopWindowHidden()
            scrollY = scroller.currentOffset().yOffset
        })
    }

    private func initRichEditor() {
        controller.addTextSpan(
            value: template
        )
        getFullText()
        getLines()
        updateEditorSpanStyle()
        preLanguage = convertLanguage(language)
        updateAutoComplete()
    }

    private func inputComplete(value: RichEditorTextSpanResult) {
        getFullText(spanResult: value)
        getLines()
        position = insertOffset
        tempIndex = insertOffset
        if (insertValue == "\n") {
            completeIndentation()
        }

        if (value.value != "\n") {
            updateEditorSpanStyle(index: insertOffset)
        }

        findSuffix()
        if (suffix != "") {
            updateAutoComplete(popup: true, index: insertOffset, suffix: suffix)
        }
        let caretHeight = getCaretHeight()
        if (caretHeight > subHeight + scrollY) {
            scroller.scrollTo(xOffset: 0.0, yOffset: caretHeight - subHeight)
        }
    }

    private func getCaretHeight(): Float64 {
        let cursorOffset = controller.getCaretOffset()
        let curLine = getLineForIndex(pos: cursorOffset)
        let str = text[lines[curLine].getStart()..convertCharToByte(Int64(cursorOffset))]
        let ans = calcTextSize(str)
        var caretHeight = 0.0
        if (curLine > 0) {
            caretHeight = ans[1] + lines[curLine-1].getHeight()
        } else {
            caretHeight = ans[1]
        }
        return caretHeight
    }

    private func deleteComplete() {
        var newTime = DateTime.now().toUnixTimeStamp()
        if (newTime-originTime < 50 * Duration.millisecond) {
            originTime = newTime
            getFullText()
            getLines()
            let caretHeight = getCaretHeight()
            if (caretHeight < scrollY + spanHeight / 3.25) {
                scroller.scrollTo(xOffset: 0.0, yOffset: caretHeight - spanHeight / 3.25)
            }
            return
        }
        originTime = newTime
        getFullText()
        getLines()

        updateEditorSpanStyle(index: deleteoffset)

        position = deleteoffset - 1
        tempIndex = deleteoffset
        findSuffix()
        if (suffix != "") {
            updateAutoComplete(popup: true, index: deleteoffset, suffix: suffix)
        }
        let caretHeight = getCaretHeight()
        if (caretHeight < scrollY + spanHeight / 3.25) {
            scroller.scrollTo(xOffset: 0.0, yOffset: caretHeight - spanHeight / 3.25)
        }
    }

    private func findSuffix(){
        // 通过SymbolsTokenizer获取suffix. insertOffset是字符数，string[a,b]中参数需要字节数
        var lineArrays = lines[getLineForIndex()].getValue().toRuneArray() //按字符拆分

        var suffixStart = 0
        var charList = ArrayList<Char>()
        suffixStart = findTokenStart(position, lineArrays)
        for(i in suffixStart..=(Int64(position) - convertByteToChar(lines[getLineForIndex()].getStart()))) {
            charList.append(lineArrays[i])
        }
        suffix = String(charList)
    }

    private func insertSuggestWord(item: String) {
        let tempOffset = position + 1
        controller.addTextSpan(
            value: item,
            options: RichEditorTextSpanOptions(
                offset: tempOffset - Int32(suffix.size),
                style: RichEditorTextStyle(
                    fontColor: Color(0X000000),
                    fontSize: convertFontSize(fontSize).vp,
                )
            )
        )
        controller.deleteSpans(
            start: tempOffset - Int32(suffix.size) + Int32(item.size),
            end: tempOffset + Int32(item.size)
        )
        getFullText()
        getLines()
        updateEditorSpanStyle(index: tempIndex)
        updateAutoComplete(index: tempIndex)
        controller.setCaretOffset(Int64(tempOffset) + item.size - suffix.size)
        setPopWindowHidden()
    }

    private func findTokenStart(offset: Int32, lineChar: Array<Rune>): Int64 {
        var i = Int64(offset) - convertByteToChar(lines[getLineForIndex()].getStart())
        while (i >= 0 && !TOKEN.contains(lineChar[i].toString()) && lineChar[i].toString() != " ") {
            i--
        }
        i++
        return i
    }

    private func updateAutoComplete(popup!:Bool = false, index!: Int32 = -1, suffix!: String = ""): Unit {
        var lineRange = ArrayList<Int64>([0, text.size])
        var lineNumber = 0
        if (index > -1) {
            lineRange = getLineInfo(text, index)
            lineNumber = getLineForIndex()
        }

        let completeLists: HashSet<String> = autoComplete.autoComplete(popup, text, convertLanguage(language), lineRange[0], lineRange[1], suffix, lines, lineNumber)
        if (completeLists.size > 0) {
            suggestionList = ObservedArrayList<String>(completeLists.toArray())
            calcPopPosition()
            valid = true
        }
    }


    private func manualPasteProcess(event: PasteEvent) {
        setPopWindowHidden()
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
        updateAutoComplete()
        controller.setCaretOffset(Int64(copy_start))
    }

    private func setPopWindowHidden() {
        valid = false
    }

    /*
     * 计算自动补全框出现位置信息
     */
    private func calcPopPosition() {
        let curLine = getLineForIndex()
        let str = text[lines[curLine].getStart()..convertCharToByte(Int64(position))]
        let ans = calcTextSize(str)
        var tempHeight = 0.0
        if (curLine > 0) {
            tempHeight = ans[1] + lines[curLine-1].getHeight()
        } else {
            tempHeight = ans[1]
        }
        popX = calcWidth(str) + getCompWidth() + padLen + 5.0
        if (popX > subWidth / 2.0 - getCompWidth()) {
            popX = subWidth / 2.0
        }
        popY = tempHeight
        var popWindowHeight = (55.0 / 3.25 + listStrokeWidth) * Float64(suggestionList.size) + listPadding * 2.0 - listStrokeWidth
        if (popWindowHeight > 340.0/3.25) {
            popWindowHeight = 340.0/3.25
        }
        if ((popY + popWindowHeight) > subHeight + scrollY) {
            popY = subHeight + scrollY - popWindowHeight
        }
    }

    /*
     * 计算部分文本的宽度
     */
    private func calcWidth(str: String): Float64 {
        if (str == "") {
            return 0.0
        }
        let context: CJMeasureContext = CJMeasureContext(textContent: str, fontWeight: "regular",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                        fontSize: convertFontSize(fontSize).vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        return Float64(Int64(Measure.MeasureText(context: context) / 3.25) % Int64(subWidth - getCompWidth() - padLen))
    }

    /*
     * 获取长度是 num，元素为 0 的数组
     */
    private func createArray(num: Int64) {
        return ArrayList<Int64>(Array(num, item: 0))
    }

    /*
     * 更新字体的大小，文本全量更新
     */
    private func fontSizeUpdate() {
        setPopWindowHidden()
        fontsizeChange = true
        getLines()
        updateEditorSpanStyle()
        fontsizeChange = false
    }

    /*
     * 更新主题，文本高亮全量更新
     */
    private func themeNameUpdate() {
        setPopWindowHidden()
        updateEditorSpanStyle()
    }

    /*
     * language变化 -> 保存当前文本 -> 清空编辑器 -> 添加新的文本
     */
    private func templateUpdate(): Unit {
        setPopWindowHidden()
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
        updateAutoComplete()
        return
    }

    /*
     * get the start and end position of lines need to be updated.
     */
    private func getLineInfo(text: String, index: Int32): ArrayList<Int64> {
        var id: Int32 = 0
        let runeArr = text.toRuneArray()
        var start = 0
        var end = runeArr.size

        for (rune in runeArr) {
            if (id < index) {
                if (rune == '\n') {
                    start = Int64(id) + 1
                }
            } else if (id >= index) {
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
        var lineRange = ArrayList<Int64>([0, text.toRuneArray().size])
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
    private func getLineForIndex(pos!: Int64 = -1): Int64 {
        var index = 0
        if (pos != -1) {
            index = convertCharToByte(pos)
        } else {
            index = convertCharToByte(Int64(position))
        }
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
        if (array.size == 0) {
            lineCount = 1
            getTextCompWidth()
            lines.append(LineInfo(0))
            lines[0].setValue("")
            lines[0].setLineNo(1)
            lines[0].setHeight(spanHeight / 3.25)
            lineHeightArray.append(1)
            getHeight()
            return
        }
        lineCount = array.size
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

    private func getCompWidth(): Float64  {
        return textCompWidth + dividerCompWidth + padLen
    }

    /**
     * 计算文本高度，占用行数
     */
    private func calcTextSize(str: String): (Int64, Float64) {
        if (str == "") {
            return (1, spanHeight / 3.25)
        }
        let context: CJMeasureContext = CJMeasureContext(textContent: str, fontWeight: "regular",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: (subWidth - getCompWidth() - padLen).vp,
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

    private func getCompHeight(flexHeight: Float64, scrollHeight: Float64): Float64 {
        if(flexHeight < scrollHeight) {
            return scrollHeight
        } else {
            return flexHeight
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
