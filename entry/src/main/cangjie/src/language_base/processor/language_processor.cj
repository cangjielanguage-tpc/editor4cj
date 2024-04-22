/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package language_base.processor

import treesitter.*

public abstract class LanguageProcessor {

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit

    public open func getTokenInfoList(source: String, node: Node, start: UInt32, end: UInt32, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        var count: UInt32 = node.getChildCount()
        let nodeStart = node.getStartByte()
        if (nodeStart > end) {
            return
        }
        if (count == 0) {
            let nodeEnd = node.getEndByte()
            if (!node.hasError() && !node.isMissing() && nodeStart >= start && nodeEnd <= end) {
                pushTokenList(source, node, parent)
            }
            return
        }

        for (i in 0..count) {
            var child: Node = node.getChild(i)
            getTokenInfoList(source, child, start, end, node)
        }
    }

    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}