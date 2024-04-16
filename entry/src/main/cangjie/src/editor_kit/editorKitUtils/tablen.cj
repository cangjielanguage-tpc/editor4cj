package editor_kit.editorKitUtils

public enum TABLENTYPE {
    | TWO
    | FOUR
    | EIGHT
}

public func convertTabLen(tabLen: TABLENTYPE): Int64 {
    match(tabLen) {
        case TABLENTYPE.TWO => 2
        case TABLENTYPE.FOUR => 4
        case TABLENTYPE.EIGHT => 8
    }
}
