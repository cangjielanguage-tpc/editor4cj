/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package treesitter

public class TreeCursor {
    private let cursor: TSTreeCursor

    public init(cursor: TSTreeCursor) {
        this.cursor = cursor
    }
}