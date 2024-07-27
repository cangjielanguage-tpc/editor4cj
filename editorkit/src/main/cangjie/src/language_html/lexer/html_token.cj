/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_html.lexer

public enum HTMLTOKEN {
    // KEYWORD
    | XML_TAG_NAME
    | XML_DOCTYPE
    | XML_KEYWORD

    // ATTRIBUTE
    | XML_ATTR_NAME

    // HTML TAG such as: < /> ...
    | XML_TAG

    // SYMBOL such as: =
    | XML_SYMBOL

    // String such as: "utf-8"
    | QUOTED_STRING
    | XML_ATTRIBUTE_VALUE

    // TEXT
    | TEXT

    // JS code
    | RAW_TEXT_SCRIPT
    // CSS code
    | RAW_TEXT_STYLE

    // comment
    | XML_COMMENT

    | BAD_CHARACTER

}

public func printHtmlTOKEN(htmlToken: HTMLTOKEN) {
   match (htmlToken) {
        case HTMLTOKEN.XML_TAG_NAME => "XML_TAG_NAME"
        case HTMLTOKEN.XML_ATTR_NAME => "XML_ATTR_NAME"
        case HTMLTOKEN.XML_DOCTYPE => "XML_DOCTYPE"
        case HTMLTOKEN.XML_KEYWORD => "XML_KEYWORD"
        case HTMLTOKEN.XML_TAG => "XML_TAG"
        case HTMLTOKEN.XML_SYMBOL => "XML_SYMBOL"
        case HTMLTOKEN.QUOTED_STRING => "QUOTED_STRING"
        case HTMLTOKEN.TEXT => "TEXT"
        case HTMLTOKEN.RAW_TEXT_SCRIPT => "RAW_TEXT_SCRIPT"
        case HTMLTOKEN.RAW_TEXT_STYLE => "RAW_TEXT_STYLE"
        case HTMLTOKEN.XML_COMMENT => "XML_COMMENT"
        case HTMLTOKEN.XML_ATTRIBUTE_VALUE => "XML_ATTRIBUTE_VALUE"
        case HTMLTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
   }
}