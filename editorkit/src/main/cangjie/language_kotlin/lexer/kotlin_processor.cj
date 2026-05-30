/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_kotlin.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class KotlinProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<KOTLINTOKEN>>()
    private let typeArray = ["class_declaration", "object_declaration", "type_alias"]
    private let methodArray = ["function_declaration", "secondary_constructor", "primary_constructor", "getter", "setter"]
    private let leafNodeTypes = ["character_literal", "shebang_line", "multiline_comment"]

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

        var tsType = getKotlinTokenFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    let parentNodeType = pNode.getNodeType().toString()
                                    // 新版 parser 使用 identifier, 旧版使用 simple_identifier
                                    let isIdentifierNode = (nodeType == "simple_identifier" || nodeType == "identifier")
                                    if (methodArray.contains(parentNodeType) && isIdentifierNode) {
                                        tsType = KOTLINTOKEN.FUNCTION
                                    } else if (typeArray.contains(parentNodeType) && isIdentifierNode) {
                                        tsType = KOTLINTOKEN.TYPE_IDENTIFIER
                                    } else if (parentNodeType == "call_expression" && isIdentifierNode) {
                                        tsType = KOTLINTOKEN.FUNCTION
                                    } else if (nodeType == "type_identifier") {
                                        tsType = KOTLINTOKEN.TYPE_IDENTIFIER
                                    } else if (parentNodeType == "type_identifier") {
                                        tsType = KOTLINTOKEN.TYPE_IDENTIFIER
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

        let nodeIsMissing: Bool = node.isMissing()
        if (!node.hasError() && !nodeIsMissing) {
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