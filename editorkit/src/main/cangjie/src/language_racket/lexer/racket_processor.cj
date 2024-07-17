/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket.lexer

internal import std.collection.*
internal import language_base.processor.*
internal import language_base.common.*
internal import language_base.model.*
internal import treesitter.*

public class RacketProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<RACKETTOKEN>>()
    private var defineNameTypes = ArrayList<String>()
    private let leafNodeTypes = ["comment", "block_comment", "string", "here_string", "byte_string", "regex"]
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

        var tsType = getRacketTokenFromStr(nodeType, nameStr)
        if (nameStr != "case") {
            match(parent) {
                case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                    println("parent node: ${pNode.getNodeType().toString()}")
                                    if (!pNodeIsMissing) {
                                        if (pNode.getNodeType().toString() == "list" && nodeType == "symbol" && this.tokenList.size > 0) {
                                            if (this.tokenList[this.tokenList.size-1].getName() == "(") {
                                                tsType = RACKETTOKEN.METHOD
                                            }
                                        } 
                                    }
                case None => "none"
            }
        }
        if (racketKeyArray.contains(nameStr)) {
            tsType = RACKETTOKEN.OTHER_KEY
        } else if (racketSpecificArray.contains(nameStr)) {
            tsType = RACKETTOKEN.SPECIFIC_CHAR
        } else if (defineNameTypes.contains(nameStr)) {
            tsType = RACKETTOKEN.IDENTIFIER
        }

        if (nodeType == ")" && this.tokenList.size > 1) {
            let checkedType = printRacketTOKEN(this.tokenList[this.tokenList.size-1].getTsType())
            if (this.tokenList[this.tokenList.size-2].getName() == "(" && checkedType == "METHOD") {
                this.tokenList[this.tokenList.size-1].setTsType(RACKETTOKEN.IDENTIFIER)
            }
        }

        let curTypeStr = printRacketTOKEN(tsType)
        if (curTypeStr == "IDENTIFIER" && this.tokenList.size > 0) {
            if (["define", "define-syntax"].contains(this.tokenList[this.tokenList.size-1].getName())) {
                defineNameTypes.append(nameStr)
            }
        }

        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

        let typeStr = printRacketTOKEN(tsType)
        printTokenUnitInfo(nodeType, typeStr, startByte, endByte, nameStr)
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

    public func execute(spansValue: String, oldTree: Tree): Unit {
        try {
            println("Racket")
            let parser = Parser()
            let language = getLanguageFromStr("Racket")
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
            // for (i in this.tokenList) {
            //     let typeStr = printRacketTOKEN(i.getTsType())
            //     printTokenUnitInfo(typeStr, typeStr, i.getStart(), i.getEnd(), i.getName())
            // }
            rootNode.toString()
            tree.close()
            parser.close()
        } catch (e: Exception) {
            this.tokenList.clear()
        }
    }
}