/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

foreign {
    // Parser
    func ts_parser_new(): CPointer<Unit>
    func ts_parser_delete(parser: CPointer<Unit>): Unit
    func ts_parser_set_language(parser: CPointer<Unit>, language: CPointer<Unit>): Bool
    func ts_parser_parse_string(parser: CPointer<Unit>, old_tree: CPointer<Unit>, string: CString, length: UInt32): CPointer<Unit>

    // Tree
    func ts_tree_root_node(tree: CPointer<Unit>): TSNode
    func ts_tree_delete(tree: CPointer<Unit>): Unit
    func ts_tree_edit(tree: CPointer<Unit>, inputEdit: CPointer<TSInputEdit>): Unit
    func ts_tree_copy(tree: CPointer<Unit>): CPointer<Unit>

    // Node
    func ts_node_is_null(node: TSNode): Bool
    func ts_node_child_count(node: TSNode): UInt32
    func ts_node_child(node: TSNode, child_index: UInt32): TSNode
    func ts_node_start_byte(node: TSNode): UInt32
    func ts_node_end_byte(node: TSNode): UInt32
    func ts_node_type(node: TSNode): CString
    func ts_node_has_error(node: TSNode): Bool
    func ts_node_is_missing(node: TSNode): Bool

    // TreeCursor
    func ts_tree_cursor_new(node: TSNode): TSTreeCursor

    // Languages
    func tree_sitter_c(): CPointer<Unit>
    func tree_sitter_cangjie(): CPointer<Unit>
    func tree_sitter_kotlin(): CPointer<Unit>
    func tree_sitter_java(): CPointer<Unit>
    func tree_sitter_go(): CPointer<Unit>
    func tree_sitter_swift(): CPointer<Unit>
    func tree_sitter_cpp(): CPointer<Unit>
    func tree_sitter_c_sharp(): CPointer<Unit>
    func tree_sitter_javascript(): CPointer<Unit>
    func tree_sitter_typescript(): CPointer<Unit>
    func tree_sitter_rust(): CPointer<Unit>
    func tree_sitter_python(): CPointer<Unit>
    func tree_sitter_php(): CPointer<Unit>
    func tree_sitter_ruby(): CPointer<Unit>
    func tree_sitter_sql(): CPointer<Unit>
    func tree_sitter_lua(): CPointer<Unit>
    func tree_sitter_dart(): CPointer<Unit>
    func tree_sitter_elixir(): CPointer<Unit>
    func tree_sitter_erlang(): CPointer<Unit>
    func tree_sitter_scala(): CPointer<Unit>
    func tree_sitter_html(): CPointer<Unit>
    func tree_sitter_racket(): CPointer<Unit>
    func tree_sitter_bash(): CPointer<Unit>
    func tree_sitter_objc(): CPointer<Unit>
    func tree_sitter_objcpp(): CPointer<Unit>
    func tree_sitter_haskell(): CPointer<Unit>
    func tree_sitter_perl(): CPointer<Unit>
    func tree_sitter_r(): CPointer<Unit>
}

@C
public struct TSNode {
    var context = VArray<UInt32, $4>(repeat: 0)
    let id = CPointer<Unit>()
    let tree = CPointer<Unit>()
}

@C
public struct TSTreeCursor {
    let tree = CPointer<Unit>()
    let id = CPointer<Unit>()
    var context = VArray<UInt32, $2>(repeat: 0)
}

@C
public struct TSPoint {
    let row: UInt32
    let column: UInt32
    init(row: UInt32, column: UInt32) {
        this.row = row
        this.column = column
    }
}

@C
public struct TSRange {
    let start_point: TSPoint = TSPoint(0, 0)
    let end_point: TSPoint = TSPoint(4294967295, 4294967295)
    let start_byte: UInt32 = 0
    let end_byte: UInt32 = 4294967295
}

@C
public struct TSInputEdit {
    let start_byte: UInt32
    let old_end_byte: UInt32
    let new_end_byte: UInt32
    let start_point: TSPoint
    let old_end_point: TSPoint
    let new_end_point: TSPoint

    init(start_byte: UInt32, old_end_byte: UInt32, new_end_byte: UInt32, start_point: TSPoint, old_end_point: TSPoint, new_end_point: TSPoint) {
        this.start_byte = start_byte
        this.old_end_byte = old_end_byte
        this.new_end_byte = new_end_byte
        this.start_point = start_point
        this.old_end_point = old_end_point
        this.new_end_point = new_end_point
    }
}