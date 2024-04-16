/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package treesitter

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

    public func close() {
        unsafe { ts_parser_delete(this.parser) }
    }

    public func getParser() {
        parser
    }
}