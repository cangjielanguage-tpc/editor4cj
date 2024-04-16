/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package language_c.lexer

from std import collection.*
import language_base.processor.*
import language_base.common.*
import language_base.model.*
import treesitter.*

public class CProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<CTOKEN>>()

    public func getTokenList() {
        this.tokenList
    }

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit {
        let nodeType = node.getNodeType().toString()
        let startByte = UIntNative(node.getStartByte())
        let endByte = UIntNative(node.getEndByte())
        let nameStr = source[Int64(startByte)..Int64(endByte)]

        var tsType = getCTokenFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => if (!pNode.hasError() && !pNode.isMissing()) {
                                    if (pNode.getNodeType().toString() == "function_declarator" && nodeType.toString() == "identifier") {
                                        tsType = CTOKEN.FUNCTION
                                    }
                                }

            case None => "none"
        }
        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)
        let typeStr = printCTOKEN(tsType)
        printTokenUnitInfo(nodeType.toString(), typeStr, startByte, endByte, nameStr)
    }

    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit {
        let parser = Parser()
        let language = getLanguageFromStr("C")
        parser.setLanguage(language)
        let pContent = getProcessedContent(spansValue)

        let tree: Tree = parser.parseString(pContent)
        let rootNode: Node = tree.getRootNode()

        this.tokenList.clear()
        getTokenInfoList(pContent, rootNode, UInt32(lineStart), UInt32(lineEnd), Option<Node>.None)
        tree.close()
        parser.close()
    }
}