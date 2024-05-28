/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package language_cj.lexer

from std import collection.*
import language_base.processor.*
import language_base.common.*
import language_base.model.*
import treesitter.*

public class CangjieProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<CJTOKEN>>()
    private let leafNodeTypes = ["character_literal", "shebang_line", "lineStringLiteral", "multiLineStringLiteral", "stringLiteral", "comment"]
    private let parentTypes = ["macroExpression", "functionDefinition"]

    public func getTokenList() {
        this.tokenList
    }

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit {
        let nodeType = node.getNodeType().toString()
        let startByte = UIntNative(node.getStartByte())
        let endByte = UIntNative(node.getEndByte())
        let nameStr = source[Int64(startByte)..Int64(endByte)]

        if (endByte - startByte > 0 && nameStr == "\n") {
            return
        }

        var tsType = getCJTokenFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    if (parentTypes.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CJTOKEN.FUNCTION
                                    }
                                }

            case None => "none"
        }
        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

    }

    public override func getTokenInfoList(source: String, node: Node, start: UInt32, end: UInt32, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        let nodeStart = node.getStartByte()
        let nodeEnd = node.getEndByte()
        if (!isIntersection(start, end, nodeStart, nodeEnd)) {
            return
        }

        if (!node.isMissing()) {
            if (leafNodeTypes.contains(node.getNodeType().toString())) {
                pushTokenList(source, node, parent)
                return
            }
        }

        var count: UInt32 = node.getChildCount()
        if (count == 0) {
            let leafIsMissing: Bool = node.isMissing()
            if (!node.hasError() && !leafIsMissing) {
                pushTokenList(source, node, parent)
            }
            return
        }

        for (i in 0..count) {
            var child: Node = node.getChild(i)
            getTokenInfoList(source, child, start, end, node)
        }
    }

    public func execute(spansValue: String, oldTree: Tree, lineStart: Int64, lineEnd: Int64): Unit {
        try {
            let parser = Parser()
            let language = getLanguageFromStr("Cangjie")
            parser.setLanguage(language)
            let pContent = getProcessedContent(spansValue)
            var tree: Tree
            if (oldTree.isNull()) {
                tree = parser.parseString(pContent)
            } else {
                tree = parser.parseStringWithOldtree(pContent, oldTree)
            }
            let rootNode: Node = tree.getRootNode()
            this.tokenList.clear()
            getTokenInfoList(pContent, rootNode, UInt32(lineStart), UInt32(lineEnd), Option<Node>.None)
            oldTree.setTree(tree.clone())
            tree.close()
            parser.close()
        } catch (e: Exception) {
            this.tokenList.clear()
        }
    }
}