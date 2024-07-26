/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.editorKitUtils

/*
 * 记录代码编辑器内文本信息（起始位置，具体内容）
 */
public class LineInfo {
    private var start: Int64
    private var value: String = ""
    private var lineNo: Int64 = 0
    private var height: Float64 = 0.0

    /*
     * 构造方法，初始化行起始位置(char start)
     */
    public init(start: Int64) {
        this.start = start
    }

    /*
     * 设置行具体内容
     */
    public func setValue(value: String) {
        this.value = value
    }

    /*
     * 设置当前行在编辑器中真实占用行数
     */
    public func setLineNo(num: Int64) {
        this.lineNo = num
    }

    /*
     * 设置当前行距离编辑器顶部距离
     */
    public func setHeight(num: Float64) {
        this.height = num
    }

    /*
     * 获取行起始位置
     */
    public func getStart() {
        this.start
    }

    /*
     * 获取行起始具体内容
     */
    public func getValue() {
        this.value
    }

    /*
     * 获取当前行在编辑器中真实占用行数
     */
    public func getLineNo() {
        this.lineNo
    }

    /*
     * 获取当前行距离编辑器顶部距离
     */
    public func getHeight() {
        this.height
    }

}