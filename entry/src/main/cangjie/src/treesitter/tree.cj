/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package treesitter

public class Tree {
    private let tree: CPointer<Unit>

    public init(tree: CPointer<Unit>) {
        this.tree = tree
    }

    public func getRootNode(): Node {
        let node = unsafe { ts_tree_root_node(this.tree) }
        Node(node)
    }

    public func close() {
        unsafe { ts_tree_delete(this.tree) }
    }

    public func getTree() {
        tree
    }
}