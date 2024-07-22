/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.common

internal import std.collection.*
internal import editorkit.treesitter.*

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
        case "Php" => Languages.Php()
        case "Ruby" => Languages.Ruby()
        case "Sql" => Languages.Sql()
        case "Lua" => Languages.Lua()
        case "Dart" => Languages.Dart()
        case "Elixir" => Languages.Elixir()
        case "Erlang" => Languages.Erlang()
        case "Scala" => Languages.Scala()
        case "Html" => Languages.Html()
        case "Bash" => Languages.Bash()
        case "Racket" => Languages.Racket()
        case "Objective-C" => Languages.Objc()
        case "Objective-C++" => Languages.Objcpp()
        case "Haskell" => Languages.Haskell()
        case "Perl" => Languages.Perl()
        case "R" => Languages.R()
        case _ => throw Exception()
    }
}

public func getProcessedContent(content: String): String {
    let runeArr = content.toRuneArray()
    var id = 0
    for (rune in runeArr) {
        if (rune.toString().size != 1) {
            runeArr[id] = r'z'
        }
        id = id + 1
    }
    String(runeArr)
}

public func isIntersection(start: UInt32, end: UInt32, nodeStart: UInt32, nodeEnd: UInt32): Bool {
    if (start >= nodeStart && start <= nodeEnd ||
        start <= nodeStart && nodeEnd <= end ||
        end >= nodeStart && end <= nodeEnd) {
        return true
    }
    return false
}


public func printTokenUnitInfo(cType: String, typeStr: String, startByte: UIntNative, endByte: UIntNative, nameStr: String): Unit {
    println("language symbol: ${cType}")
    println("node type: ${typeStr}")
    println("node startByte: ${startByte}")
    println("node endByte: ${endByte}")
    println("node nameStr: ${nameStr}")
    println()
}