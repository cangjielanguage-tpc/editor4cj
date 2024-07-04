/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.treesitter

public class Node {
    private let node: TSNode

    public init(node: TSNode) {
        this.node = node
    }
    
    public func isNull(): Bool {
        unsafe { ts_node_is_null(this.node) }
    }

    public func getChild(child_index: UInt32): Node {
        let child = unsafe { ts_node_child(this.node, child_index) }
        Node(child)
    }

    public func getChildCount(): UInt32 {
        unsafe { ts_node_child_count(this.node) }
    }

    public func getStartByte(): UInt32 {
        unsafe { ts_node_start_byte(this.node) }
    }

    public func getEndByte(): UInt32 {
        unsafe { ts_node_end_byte(this.node) }
    }

    public func getNodeType(): CString {
        unsafe { ts_node_type(this.node) }
    }

    public func hasError(): Bool {
        unsafe { ts_node_has_error(this.node) }
    }

    public func isMissing(): Bool {
        unsafe { ts_node_is_missing(this.node) }
    }

    public func walk(): TreeCursor {
        let cursor = unsafe { ts_tree_cursor_new(this.node) }
        TreeCursor(cursor);
    }

    public func getNode() {
        this.node
    }
}