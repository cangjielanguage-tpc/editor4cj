/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.model

public struct SyntaxHighlightResult {
    public SyntaxHighlightResult(public var tokenType: TokenType,
        public var start: UIntNative,
        public var end: UIntNative) {}
}
