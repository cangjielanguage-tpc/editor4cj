/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package treesitter

foreign {
    // Parser
    func ts_parser_new(): CPointer<Unit>
    func ts_parser_delete(parser: CPointer<Unit>): Unit
    func ts_parser_set_language(parser: CPointer<Unit>, language: CPointer<Unit>): Bool
    func ts_parser_parse_string(parser: CPointer<Unit>, old_tree: CPointer<Unit>, string: CString, length: UInt32): CPointer<Unit>

    // Tree
    func ts_tree_root_node(tree: CPointer<Unit>): TSNode
    func ts_tree_delete(tree: CPointer<Unit>): Unit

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
    func tree_sitter_char(): CPointer<Unit>
    func tree_sitter_kotlin(): CPointer<Unit>
    func tree_sitter_java(): CPointer<Unit>
    func tree_sitter_go(): CPointer<Unit>
    func tree_sitter_swift(): CPointer<Unit>
    func tree_sitter_cpp(): CPointer<Unit>
    func tree_sitter_c_sharp(): CPointer<Unit>
    func tree_sitter_javascript(): CPointer<Unit>
    func tree_sitter_tsx(): CPointer<Unit>
    func tree_sitter_rust(): CPointer<Unit>
    func tree_sitter_python(): CPointer<Unit>
}

@C
public struct TSNode {
    var context = VArray<UInt32, $4>(item: 0)
    let id = CPointer<Unit>()
    let tree = CPointer<Unit>()
}

@C
public struct TSTreeCursor {
    let tree = CPointer<Unit>()
    let id = CPointer<Unit>()
    var context = VArray<UInt32, $2>(item: 0)
}