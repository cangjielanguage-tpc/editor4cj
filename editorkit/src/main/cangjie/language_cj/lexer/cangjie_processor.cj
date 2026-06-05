/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class CangjieProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<CJTOKEN>>()
    private let leafNodeTypes = ["runeLiteral", "byteLiteral", "integerLiteral", "floatLiteral", "booleanLiteral", "stringLiteral", "lineStringLiteral", "multiLineStringLiteral", "comment", "lineComment", "blockComment"]
    private let typeArray = ["classDefinition", "structDefinition", "enumDefinition", "interfaceDefinition", "userType", "macroExpression"]
    private let methodArray = ["functionDefinition", "callExpression", "operatorFunctionDefinition"]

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
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CJTOKEN.FUNCTION
                                    } else if (typeArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CJTOKEN.TYPE_IDENTIFIER
                                    }
                                }

            case None => "none"
        }
        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.add(token)
    }

    public override func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit {
        if (node.isNull()) {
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
            getTokenInfoList(source, child, node)
        }
    }

    public func lexer(spansValue: String, oldTree: Tree, languageName: String): Unit {
        this.tokenList.clear()
        if (!super.execute(spansValue, oldTree, languageName)) {
            this.tokenList.clear()
        }
    }
}