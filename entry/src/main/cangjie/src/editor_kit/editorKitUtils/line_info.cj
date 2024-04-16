/**
 * Created on 2024/3/26
 */
package editor_kit.editorKitUtils

/*
 * 记录代码编辑器内文本信息（起始位置，具体内容）
 */
public class LineInfo {
    private var start: Int64
    private var value: String = ""

    public init(start: Int64) {
        this.start = start
    }

    public func setValue(value: String) {
        this.value = value
    }

    public func getStart() {
        this.start
    }

    public func getValue() {
        this.value
    }
}