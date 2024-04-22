/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
package language_base.common

from std import collection.*
import treesitter.*

public func CJFree(name: CString): Unit {
    unsafe { LibC.free(name) }
}

public func getLanguageFromStr(str: String): CPointer<Unit> {
    match(str) {
        case "C" => Languages.C()
        case "Cangjie" => Languages.Cangjie()
        case "Kotlin" => Languages.Kotlin()
        case "Java" => Languages.Java()
        case "Go" => Languages.Go()
        case "Swift" => Languages.Swift()
        case "C#" => Languages.CSharp()
        case "C++" => Languages.Cpp()
        case "Javascript" => Languages.Javascript()
        case "Typescript" => Languages.Typescript()
        case "Rust" => Languages.Rust()
        case "Python" => Languages.Python()
        case _ => throw Exception()
    }
}

public func getProcessedContent(content: String): String {
    let map = HashMap<String, Rune>([("〈", '<'), ("〉", '>'), ("¥", '$'), ("｜", '|'), ("＊", '*'), ("，", ','), ("…", '.'), ("％", '%'), ("。", '.'), ("？", '?'), ("“", '\"'), ("”", '\"'), ("；", ';'), ("、", '\\'), ("‘", '\''), ("’", '\''), ("《", '<'), ("》", '>'), ("／", '/'), ("＼", '\\'), ("—", '-'), ("＃", '#'), ("｛", '{'), ("｝", '}'), ("！", '!'), ("～", '~'), ("（", '('), ("）", ')')])
    let runeArr = content.toRuneArray()
    var id = 0
    for (rune in runeArr) {
        if (rune.toString().size == 3) {
            if (map.contains(rune.toString())) {
                runeArr[id] = map[rune.toString()]
            } else {
                runeArr[id] = 'z'
            }
        }
        id = id + 1
    }
    String(runeArr)
}


public func printTokenUnitInfo(cType: String, typeStr: String, startByte: UIntNative, endByte: UIntNative, nameStr: String): Unit {
    println("language symbol: ${cType}")
    println("node type: ${typeStr}")
    println("node startByte: ${startByte}")
    println("node endByte: ${endByte}")
    println("node nameStr: ${nameStr}")
    println()
}