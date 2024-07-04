/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.treesitter

public class Parser {
    private let parser: CPointer<Unit>

    public init() {
        this.parser = unsafe { ts_parser_new() }
    }

    public func setLanguage(language: CPointer<Unit>): Bool {
        unsafe { ts_parser_set_language(this.parser, language) }
    }

    public func parseString(content: String): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        let tree = unsafe { ts_parser_parse_string(this.parser, CPointer<Unit>(), sourceCode, sourceLen) }
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        cjTree
    }

    public func parseStringWithOldtree(content: String, oldTree: Tree): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        var length: UInt32 = 0
        var pOldTree: CPointer<Unit> = oldTree.clone()
        var oldRange: TSRange = TSRange()
        var inputEdit: TSInputEdit = TSInputEdit(oldRange.start_byte, oldRange.end_byte, oldRange.end_byte, oldRange.start_point, oldRange.end_point, oldRange.end_point)
        unsafe { ts_tree_edit(pOldTree, inout inputEdit) }
        let tree = unsafe { ts_parser_parse_string(this.parser, pOldTree, sourceCode, sourceLen) }
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        unsafe { LibC.free(pOldTree) }
        cjTree
    }

    public func close() {
        unsafe { ts_parser_delete(this.parser) }
    }

    public func getParser() {
        parser
    }
}