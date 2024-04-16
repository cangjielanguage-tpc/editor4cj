package editor_kit.editorKitUtils

public enum FONTSIEZETYPE {
    | TWELVE
    | THIRTEEN
    | FOURTEEN
    | FIVETEEN
    | SIXTEEN
    | EIGHTTEEN
    | TWENTY
}

public func convertFontSize(fontsize: FONTSIEZETYPE): Int64 {
    match(fontsize) {
        case FONTSIEZETYPE.TWELVE => 12
        case FONTSIEZETYPE.THIRTEEN => 13
        case FONTSIEZETYPE.FOURTEEN => 14
        case FONTSIEZETYPE.FIVETEEN =>  15
        case FONTSIEZETYPE.SIXTEEN => 16
        case FONTSIEZETYPE.EIGHTTEEN => 18
        case FONTSIEZETYPE.TWENTY => 20
    }
}
