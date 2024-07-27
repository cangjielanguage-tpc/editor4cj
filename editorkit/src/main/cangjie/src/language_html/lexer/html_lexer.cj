/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_html.lexer

func getHtmlTOKENFromStr(str: String, name: String): HTMLTOKEN {
    let htmlTypeStr: String = str

    var token: HTMLTOKEN = match (htmlTypeStr) {
        case "doctype" => HTMLTOKEN.XML_DOCTYPE
        case "<!" | ">" | "<" | "/>" | "</" => HTMLTOKEN.XML_TAG
        case "comment" => HTMLTOKEN.XML_COMMENT
        case "attribute_name" => HTMLTOKEN.XML_ATTR_NAME
        case "attribute_value" => HTMLTOKEN.XML_ATTRIBUTE_VALUE
        case "tag_name" => HTMLTOKEN.XML_TAG_NAME
        case "text" => HTMLTOKEN.TEXT
        case "=" => HTMLTOKEN.XML_SYMBOL
        case "quoted_attribute_value" | "\"" | "'" | "'" | "\"" => HTMLTOKEN.QUOTED_STRING
        case "entity" | "erroneous_end_tag_name" => HTMLTOKEN.XML_KEYWORD
        case _ => HTMLTOKEN.BAD_CHARACTER
    }
    token
}