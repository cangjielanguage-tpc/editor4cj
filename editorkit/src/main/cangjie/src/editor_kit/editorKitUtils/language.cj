/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.editorKitUtils

public enum LANGUAGETYPE {
    | C
    | CANGJIE
    | GO
    | JAVA
    | KOTLIN
    | SWIFT
    | PYTHON
    | PYTHON3
    | RUST
    | JAVASCRIPT
    | TYPESCRIPT
    | CSHARP
    | CPP
    | OTHERS
}

public func convertLanguage(language: LANGUAGETYPE): String {
    match(language) {
        case LANGUAGETYPE.C => "C"
        case LANGUAGETYPE.CANGJIE => "Cangjie"
        case LANGUAGETYPE.GO => "Go"
        case LANGUAGETYPE.JAVA => "Java"
        case LANGUAGETYPE.KOTLIN => "Kotlin"
        case LANGUAGETYPE.SWIFT => "Swift"
        case LANGUAGETYPE.PYTHON => "Python"
        case LANGUAGETYPE.PYTHON3 => "Python3"
        case LANGUAGETYPE.RUST => "Rust"
        case LANGUAGETYPE.JAVASCRIPT => "JavaScript"
        case LANGUAGETYPE.TYPESCRIPT => "TypeScript"
        case LANGUAGETYPE.CSHARP => "C#"
        case LANGUAGETYPE.CPP => "C++"
        case LANGUAGETYPE.OTHERS => "Others"
    }
}
