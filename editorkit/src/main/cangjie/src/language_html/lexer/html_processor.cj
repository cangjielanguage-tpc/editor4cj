/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_html.lexer

internal import std.collection.*
internal import editorkit.language_base.processor.*
internal import editorkit.language_base.common.*
internal import editorkit.language_base.model.*
internal import editorkit.treesitter.*

public class HtmlProcessor <: LanguageProcessor {
   private var tokenList = ArrayList<TokenInfo<HTMLTOKEN>>()
   private let leafNodeTypes = ["comment", "quoted_attribute_value"]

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

        var tsType = getHtmlTOKENFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                println("parent node: ${pNode.getNodeType().toString()}")
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                   if (pNode.getNodeType().toString() == "script_element" && nodeType == "raw_text") {
                                       tsType = HTMLTOKEN.RAW_TEXT_SCRIPT
                                   } else if (pNode.getNodeType().toString() == "style_element" && nodeType == "raw_text") {
                                       tsType = HTMLTOKEN.RAW_TEXT_STYLE
                                   }

                                }
            case None => "none"
        }
        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

        let typeStr = printHtmlTOKEN(tsType)
        printTokenUnitInfo(nodeType, typeStr, startByte, endByte, nameStr)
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

    public func execute(spansValue: String, oldTree: Tree): Unit {
        try {
            println("Html")
            let parser = Parser()
            let language = getLanguageFromStr("Html")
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
            getTokenInfoList(pContent, rootNode, Option<Node>.None)
            oldTree.setTree(tree.clone())
            tree.close()
            parser.close()
        } catch (e: Exception) {
            this.tokenList.clear()
        }
    }
}