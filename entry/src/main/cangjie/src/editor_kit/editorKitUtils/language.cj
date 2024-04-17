package editor_kit.editorKitUtils

public enum LANGUAGETYPE {
    | C
    | CANGJIE
    | GO
    | JAVA
    | KOTLIN
    | SWIFT
}

public func convertLanguage(language: LANGUAGETYPE): String {
    match(language) {
        case LANGUAGETYPE.C => "C"
        case LANGUAGETYPE.CANGJIE => "Cangjie"
        case LANGUAGETYPE.GO => "Go"
        case LANGUAGETYPE.JAVA => "Java"
        case LANGUAGETYPE.KOTLIN => "Kotlin"
        case LANGUAGETYPE.SWIFT => "Swift"
    }
}
