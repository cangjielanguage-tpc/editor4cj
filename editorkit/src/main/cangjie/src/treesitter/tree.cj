/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package editorkit.treesitter

public class Tree {
    private var tree: CPointer<Unit>

    public init() {
        this.tree = CPointer<Unit>()
    }

    public init(tree: CPointer<Unit>) {
        this.tree = tree
    }

    public func isNull() {
        if (this.tree.isNull()) {
            return true
        }
        return false
    }

    public func setTree(tree: CPointer<Unit>) {
        if(!isNull()) {
            unsafe { ts_tree_delete(this.tree) }
        }
        this.tree = tree
    }

    public func getRootNode(): Node {
        let node = unsafe { ts_tree_root_node(this.tree) }
        Node(node)
    }

    public func clone(): CPointer<Unit> {
        unsafe { ts_tree_copy(this.tree) }
    }

    public func getTree() {
        tree
    }

    public func close() {
        if(!isNull()) {
            unsafe { ts_tree_delete(this.tree) }
        }
    }
}