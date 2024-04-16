/**
 * Created on 2024/1/26
 */
package editor_kit.utils

public struct EditorTheme {
    public var textColor: Int32
    public var cursorColor: Int32
    public var backgroundColor: Int32
    public var gutterColor: Int32
    public var gutterDividerColor: Int32
    public var gutterCurrentLineNumberColor: Int32
    public var gutterTextColor: Int32
    public var selectedLineColor: Int32
    public var selectionColor: Int32
    public var suggestionQueryColor: Int32
    public var findResultBackgroundColor: Int32
    public var delimiterBackgroundColor: Int32
    public var numberColor: Int32
    public var operatorColor: Int32
    public var keywordColor: Int32
    public var typeColor: Int32
    public var langConstColor: Int32
    public var preprocessorColor: Int32
    public var variableColor: Int32
    public var methodColor: Int32
    public var stringColor: Int32
    public var commentColor: Int32
    public var tagColor: Int32
    public var tagNameColor: Int32
    public var attrNameColor: Int32
    public var attrValueColor: Int32
    public var entityRefColor: Int32
    
    public init(themeName: String) {
        match(themeName) {
            case "DARCULA" =>   this.textColor = 0xABB7C5
                                this.cursorColor = 0xBBBBBB
                                this.backgroundColor = 0x303030
                                this.gutterColor = 0x313335
                                this.gutterDividerColor = 0x555555
                                this.gutterCurrentLineNumberColor = 0xA4A3A3
                                this.gutterTextColor = 0x616366
                                this.selectedLineColor = 0x3A3A3A
                                this.selectionColor = 0x28427F
                                this.suggestionQueryColor = 0x987DAC
                                this.findResultBackgroundColor = 0x33654B
                                this.delimiterBackgroundColor = 0x33654B
                                this.numberColor = 0x6897BB
                                this.operatorColor = 0xE8E2B7
                                this.keywordColor = 0xEC7600
                                this.typeColor = 0xEC7600
                                this.langConstColor = 0xEC7600
                                this.preprocessorColor = 0xC9C54E
                                this.variableColor = 0x9378A7
                                this.methodColor = 0xFEC76C
                                this.stringColor = 0x6E875A
                                this.commentColor = 0x66747B
                                this.tagColor = 0xE2C077
                                this.tagNameColor = 0xE2C077
                                this.attrNameColor = 0xBABABA
                                this.attrValueColor = 0xABC16D
                                this.entityRefColor = 0x6897BB
            case "MONOKAI" =>   this.textColor = 0xF8F8F8
                                this.cursorColor = 0xBBBBBB
                                this.backgroundColor = 0x272823
                                this.gutterColor = 0x272823
                                this.gutterDividerColor = 0x5B5A4F
                                this.gutterCurrentLineNumberColor = 0xC8BBAC
                                this.gutterTextColor = 0x5B5A4F
                                this.selectedLineColor = 0x34352D
                                this.selectionColor = 0x666666
                                this.suggestionQueryColor = 0x7CE0F3
                                this.findResultBackgroundColor = 0x5F5E5A
                                this.delimiterBackgroundColor = 0x5F5E5A
                                this.numberColor = 0xBB8FF8
                                this.operatorColor = 0xF8F8F2
                                this.keywordColor = 0xEB347E
                                this.typeColor = 0x7FD0E4
                                this.langConstColor = 0xEB347E
                                this.preprocessorColor = 0xEB347E
                                this.variableColor = 0x7FD0E4
                                this.methodColor = 0xB6E951
                                this.stringColor = 0xEBE48C
                                this.commentColor = 0x89826D
                                this.tagColor = 0xF8F8F8
                                this.tagNameColor = 0xEB347E
                                this.attrNameColor = 0xB6E951
                                this.attrValueColor = 0xEBE48C
                                this.entityRefColor = 0xBB8FF8
            case "OBSIDIAN" =>  this.textColor = 0xE0E2E4
                                this.cursorColor = 0xBBBBBB
                                this.backgroundColor = 0x2A3134
                                this.gutterColor = 0x2A3134
                                this.gutterDividerColor = 0x67777B
                                this.gutterCurrentLineNumberColor = 0xE0E0E0
                                this.gutterTextColor = 0x859599
                                this.selectedLineColor = 0x31393C
                                this.selectionColor = 0x616161
                                this.suggestionQueryColor = 0x9EC56F
                                this.findResultBackgroundColor = 0x838177
                                this.delimiterBackgroundColor = 0x616161
                                this.numberColor = 0xF8CE4E
                                this.operatorColor = 0xE7E2BC
                                this.keywordColor = 0x9EC56F
                                this.typeColor = 0x9EC56F
                                this.langConstColor = 0x9EC56F
                                this.preprocessorColor = 0x9B84B9
                                this.variableColor = 0x6E8BAE
                                this.methodColor = 0xE7E2BC
                                this.stringColor = 0xDE7C2E
                                this.commentColor = 0x808C92
                                this.tagColor = 0xE7E2BC
                                this.tagNameColor = 0x9EC56F
                                this.attrNameColor = 0xE0E2E4
                                this.attrValueColor = 0xDE7C2E
                                this.entityRefColor = 0xF8CE4E
            case "LADIES_NIGHT" =>  this.textColor = 0xE0E2E4
                                    this.cursorColor = 0xBBBBBB
                                    this.backgroundColor = 0x22282C
                                    this.gutterColor = 0x2A3134
                                    this.gutterDividerColor = 0x4F575A
                                    this.gutterCurrentLineNumberColor = 0xE0E2E4
                                    this.gutterTextColor = 0x859599
                                    this.selectedLineColor = 0x373340
                                    this.selectionColor = 0x5B2B41
                                    this.suggestionQueryColor = 0x6E8BAE
                                    this.findResultBackgroundColor = 0x8A4364
                                    this.delimiterBackgroundColor = 0x616161
                                    this.numberColor = 0x7EFBFD
                                    this.operatorColor = 0xE7E2BC
                                    this.keywordColor = 0xDA89A2
                                    this.typeColor = 0xDA89A2
                                    this.langConstColor = 0xDA89A2
                                    this.preprocessorColor = 0x9B84B9
                                    this.variableColor = 0x6EA4C7
                                    this.methodColor = 0x8FB4C5
                                    this.stringColor = 0x75D367
                                    this.commentColor = 0x808C92
                                    this.tagColor = 0xE7E2BC
                                    this.tagNameColor = 0xDA89A2
                                    this.attrNameColor = 0xE0E2E4
                                    this.attrValueColor = 0x75D367
                                    this.entityRefColor = 0x7EFBFD
            case "TOMORROW_NIGHT"=> this.textColor = 0xC6C8C6
                                    this.cursorColor = 0xBBBBBB
                                    this.backgroundColor = 0x222426
                                    this.gutterColor = 0x222426
                                    this.gutterDividerColor = 0x4B4D51
                                    this.gutterCurrentLineNumberColor = 0xFFFFFF
                                    this.gutterTextColor = 0xC6C8C6
                                    this.selectedLineColor = 0x2D2F33
                                    this.selectionColor = 0x383B40
                                    this.suggestionQueryColor = 0xEAC780
                                    this.findResultBackgroundColor = 0x4B4E54
                                    this.delimiterBackgroundColor = 0x616161
                                    this.numberColor = 0xD49668
                                    this.operatorColor = 0xCFD1CF
                                    this.keywordColor = 0xAD95B8
                                    this.typeColor = 0xAD95B8
                                    this.langConstColor = 0xAD95B8
                                    this.preprocessorColor = 0xCFD1CF
                                    this.variableColor = 0xEAC780
                                    this.methodColor = 0x87A1BB
                                    this.stringColor = 0xB7BC73
                                    this.commentColor = 0x969896
                                    this.tagColor = 0xCFD1CF
                                    this.tagNameColor = 0xAD95B8
                                    this.attrNameColor = 0xC6C8C6
                                    this.attrValueColor = 0xB7BC73
                                    this.entityRefColor = 0xD49668
            case "VISUAL_STUDIO" => this.textColor = 0xC8C8C8
                                    this.cursorColor = 0xBBBBBB
                                    this.backgroundColor = 0x232323
                                    this.gutterColor = 0x2C2C2C
                                    this.gutterDividerColor = 0x555555
                                    this.gutterCurrentLineNumberColor = 0xFFFFFF
                                    this.gutterTextColor = 0xC6C8C6
                                    this.selectedLineColor = 0x141414
                                    this.selectionColor = 0x454464
                                    this.suggestionQueryColor = 0x4F98F7
                                    this.findResultBackgroundColor = 0x1C3D6B
                                    this.delimiterBackgroundColor = 0x616161
                                    this.numberColor = 0xBACDAB
                                    this.operatorColor = 0xDCDCDC
                                    this.keywordColor = 0x669BD1
                                    this.typeColor = 0x669BD1
                                    this.langConstColor = 0x669BD1
                                    this.preprocessorColor = 0xC49594
                                    this.variableColor = 0x9DDDFF
                                    this.methodColor = 0x71C6B1
                                    this.stringColor = 0xCE9F89
                                    this.commentColor = 0x6BA455
                                    this.tagColor = 0xDCDCDC
                                    this.tagNameColor = 0x669BD1
                                    this.attrNameColor = 0xC8C8C8
                                    this.attrValueColor = 0xCE9F89
                                    this.entityRefColor = 0xBACDAB
            case "INTELLIJ_LIGHT"=> this.textColor = 0x000000
                                    this.cursorColor = 0x000000
                                    this.backgroundColor = 0xFFFFFF
                                    this.gutterColor = 0xF2F2F2
                                    this.gutterDividerColor = 0xD4D4D4
                                    this.gutterCurrentLineNumberColor = 0x828282
                                    this.gutterTextColor = 0xADADAD
                                    this.selectedLineColor = 0xFCFAEE
                                    this.selectionColor = 0xAFD1FB
                                    this.suggestionQueryColor = 0x3A6EAE
                                    this.findResultBackgroundColor = 0xE2FEDE
                                    this.delimiterBackgroundColor = 0xA2D7D8
                                    this.numberColor = 0x284FE2
                                    this.operatorColor = 0x000000
                                    this.keywordColor = 0x1232AC
                                    this.typeColor = 0x1232AC
                                    this.langConstColor = 0x1232AC
                                    this.preprocessorColor = 0x9A892E
                                    this.variableColor = 0x7C1E8F
                                    this.methodColor = 0x286077
                                    this.stringColor = 0x377B2A
                                    this.commentColor = 0x8C8C8C
                                    this.tagColor = 0x000000
                                    this.tagNameColor = 0x1232AC
                                    this.attrNameColor = 0x2649CC
                                    this.attrValueColor = 0x377B2A
                                    this.entityRefColor = 0x264ADD
            case "SOLARIZED_LIGHT"=>this.textColor = 0x697A82
                                    this.cursorColor = 0x5C6D74
                                    this.backgroundColor = 0xFCF6E5
                                    this.gutterColor = 0xEDE8D7
                                    this.gutterDividerColor = 0xB6BAB4
                                    this.gutterCurrentLineNumberColor = 0x77878B
                                    this.gutterTextColor = 0xA5ADAB
                                    this.selectedLineColor = 0xF2EDDE
                                    this.selectionColor = 0xAFD1FB
                                    this.suggestionQueryColor = 0x5274B5
                                    this.findResultBackgroundColor = 0xE8F0D0
                                    this.delimiterBackgroundColor = 0xC1DBCD
                                    this.numberColor = 0xBC5429
                                    this.operatorColor = 0x697A82
                                    this.keywordColor = 0x89982E
                                    this.typeColor = 0x89982E
                                    this.langConstColor = 0x89982E
                                    this.preprocessorColor = 0xAE8B2D
                                    this.variableColor = 0x6D71BE
                                    this.methodColor = 0xC24480
                                    this.stringColor = 0x519F98
                                    this.commentColor = 0x96A0A1
                                    this.tagColor = 0x697A82
                                    this.tagNameColor = 0x4689CC
                                    this.attrNameColor = 0x697A82
                                    this.attrValueColor = 0x519F98
                                    this.entityRefColor = 0xBC5429
            case "ECLIPSE" =>   this.textColor = 0x000000
                                this.cursorColor = 0x000000
                                this.backgroundColor = 0xFFFFFF
                                this.gutterColor = 0xFFFFFF
                                this.gutterDividerColor = 0xD4D4D4
                                this.gutterCurrentLineNumberColor = 0x828282
                                this.gutterTextColor = 0xADADAD
                                this.selectedLineColor = 0xE8F2FE
                                this.selectionColor = 0xAFD1FB
                                this.suggestionQueryColor = 0x3A6FAD
                                this.findResultBackgroundColor = 0xE2FEDE
                                this.delimiterBackgroundColor = 0x7BBCFE
                                this.numberColor = 0x0000F5
                                this.operatorColor = 0x000000
                                this.keywordColor = 0x800055
                                this.typeColor = 0x800055
                                this.langConstColor = 0x800055
                                this.preprocessorColor = 0x9A892E
                                this.variableColor = 0x5D1776
                                this.methodColor = 0x000000
                                this.stringColor = 0x2602F5
                                this.commentColor = 0x4F7E61
                                this.tagColor = 0x437D7E
                                this.tagNameColor = 0x437D7E
                                this.attrNameColor = 0x800055
                                this.attrValueColor = 0x2602F5
                                this.entityRefColor = 0x800055
            case _  =>          this.textColor = 0xABB7C5
                                this.cursorColor = 0xBBBBBB
                                this.backgroundColor = 0x303030
                                this.gutterColor = 0x313335
                                this.gutterDividerColor = 0x555555
                                this.gutterCurrentLineNumberColor = 0xA4A3A3
                                this.gutterTextColor = 0x616366
                                this.selectedLineColor = 0x3A3A3A
                                this.selectionColor = 0x28427F
                                this.suggestionQueryColor = 0x987DAC
                                this.findResultBackgroundColor = 0x33654B
                                this.delimiterBackgroundColor = 0x33654B
                                this.numberColor = 0x6897BB
                                this.operatorColor = 0xE8E2B7
                                this.keywordColor = 0xEC7600
                                this.typeColor = 0xEC7600
                                this.langConstColor = 0xEC7600
                                this.preprocessorColor = 0xC9C54E
                                this.variableColor = 0x9378A7
                                this.methodColor = 0xFEC76C
                                this.stringColor = 0x6E875A
                                this.commentColor = 0x66747B
                                this.tagColor = 0xE2C077
                                this.tagNameColor = 0xE2C077
                                this.attrNameColor = 0xBABABA
                                this.attrValueColor = 0xABC16D
                                this.entityRefColor = 0x6897BB
        }
        
    }
}