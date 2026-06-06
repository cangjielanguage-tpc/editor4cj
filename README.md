# 介绍

**EditorKit** 是 HarmonyOS 的多语言代码编辑库。用户通过定义EditorKit类对象，实现对语言(language)、字体大小(fontSize)、主题(theme)、编辑器文本(text)、代码编辑器高度(height)、代码编辑器宽度(width)、自动缩进(tabLen)的设置，进而实现代码高亮、滚动条、行号显示、自动补全等功能，当前只支持utf8编码。

注意：当前代码编辑器仅支持输入语法正确的场景进行关键字的高亮显色，如果输入的语法不正确，代码编辑器中的代码可能高亮显色异常。

## 特性

* 支持代码编辑功能
* 支持代码高亮功能，当前支持C、Cangjie、Go、Java、Kotlin、Swift、Python、Python3、Rust、JavaScript、TypeScript、C#、C++、PHP、Ruby、SQL、Dart、Scala、Erlang、Elixir、Lua、Racket、Objective-C、Objective-C++、Haskell、Bash、HTML、Perl、R语言
* 支持代码滚动功能
* 支持行号显示功能
* 支持自动补全功能
* 支持自动缩进功能
* 支持语言切换、模板代码显示功能
* 支持文本设置功能
* 支持光标处文本插入功能
* 支持字体大小设置
* 支持高亮主题切换
* 支持代码编辑器高度、代码编辑器宽度的设置

# 软件架构

## 架构

![test](./doc/images/software_structure.png)

## 源码目录

```
├── README.md                                # 整体介绍
├── build.py                                 # editorkit编译产物打包脚本
├── doc                                      # 文档目录，包括设计文档，API接口文档等
│   └── editkit_api.md                       # API接口文档
├── editorkit                                # editorkit 三方库目录
│   └─src
│      └─main
│          ├─cangjie                         # 源码目录
│          │  ├─libs                         # 词法解析三方库封装 依赖so
│          │  │  ├─arm64-v8a                 # ARM 架构
│          │  │  ├─x86_64                    # x86 架构
│          │  ├─src
│          │  │  ├─editor_kit                # 支持多语言的代码编辑库，为开发者提供便携代码的界面
│          │  │  ├─language_base             # 语言词法高亮基类
│          │  │  ├─language_bash             # Bash语言词法高亮归类
│          │  │  ├─language_c                # C语言词法高亮归类
│          │  │  ├─language_cj               # Cangjie语言词法高亮归类
│          │  │  ├─language_cpp              # C++语言词法高亮归类
│          │  │  ├─language_csharp           # C#语言词法高亮归类
│          │  │  ├─language_dart             # Dart语言词法高亮归类
│          │  │  ├─language_elixir           # Elixir语言词法高亮归类
│          │  │  ├─language_erlang           # Erlang语言词法高亮归类
│          │  │  ├─language_go               # Go语言词法高亮归类
│          │  │  ├─language_haskell          # Haskell语言词法高亮归类
│          │  │  ├─language_html             # HTML语言词法高亮归类
│          │  │  ├─language_java             # Java语言词法高亮归类
│          │  │  ├─language_javascript       # JavaScript语言词法高亮归类
│          │  │  ├─language_kotlin           # Kotlin语言词法高亮归类
│          │  │  ├─language_lua              # Lua语言词法高亮归类
│          │  │  ├─language_objc             # Objective-C语言词法高亮归类
│          │  │  ├─language_objcpp           # Objective-C++语言词法高亮归类
│          │  │  ├─language_perl             # Perl语言词法高亮归类
│          │  │  ├─language_php              # Php语言词法高亮归类
│          │  │  ├─language_python           # Python语言词法高亮归类
│          │  │  ├─language_r                # R语言词法高亮归类
│          │  │  ├─language_racket           # Racket语言词法高亮归类
│          │  │  ├─language_ruby             # Ruby语言词法高亮归类
│          │  │  ├─language_rust             # Rust语言词法高亮归类
│          │  │  ├─language_scala            # Scala语言词法高亮归类
│          │  │  ├─language_sql              # Sql语言词法高亮归类
│          │  │  ├─language_swift            # Swift语言词法高亮归类
│          │  │  ├─language_typescript       # Typescript语言词法高亮归类
│          │  │  └─treesitter                # 语言词法解析库封装
├── entry
│   └─src
│      └─main
│          ├─cangjie
│          │  ├─src
│          │  │  └─index.cj                  # 默认页面
│          │  │  └─main_ability.cj           # 页面主入口
│          │  │  └─ability_stage.cj          # ability实体
```

## 接口说明

主要类和函数接口说明详见 [API](https://gitee.com/HW-PLLab/editor4cj/blob/develop/doc/editorkit_api.md)

# 使用说明

## 编译构建

1. 源码编译

```shell
   1.下载源码 
   git clone git@gitcode.com:Cangjie-TPC/editor4cj.git
   
   2.引用源码
   复制editorkit模块,粘贴到自身项目根级目录,并在cjpm.toml中添加依赖
   
    [dependencies.editorkit]
       path = "../../../../editorkit/src/main/cangjie"
       version = "1.0.0"
      
   3.使用源码
   import editorkit.editor_kit.*
   
```

2. har包编译

```shell
   1.下载源码 
   git clone git@gitcode.com:Cangjie-TPC/editor4cj.git
   
   2.har包编译
   选中editorkit模块,点击 Build -> Make Module 'editorkit' 等待编译完成
   
   3.使用har包
   获取har包 editorkit\build\default\outputs\default\editorkit.har 复制到自身项目/libs下,并在oh-package.json5中添加依赖
     "dependencies": {
       "editorkit": "file:./libs/editorkit.har"
     }

   4.使用源码
   import editorkit.editor_kit.*
   
```

## 功能示例

### editorKit库UI交互

用户通过定义EditorKit类对象，实现对语言(language)、字体大小(fontSize)、主题名称(theme)、缩进长度(tabLen)、文本(text)、代码编辑器高度(height)、代码编辑器宽度(width)、光标位置文本插入（text）的设置，进而实现代码高亮、滚动条等功能。

定义示例代码如下：

```

package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import std.collection.*
import editorkit.editor_kit.*
import editorkit.editor_kit.editorKitUtils.*
import editorkit.editor_kit.utils.*


@Entry
@Component
class EntryView {
    var height: Float64 = 300.0

    var width: Float64 = 380.0

    var language: LANGUAGETYPE = LANGUAGETYPE.C

    var fontSize: Int64 = 13

    var tabLen: Int64 = 4

    var text: String = """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""

   var editorKitController: EditorKitController = EditorKitController(width: width, height: height, language: language, text: text)

    func build() {
        Column() {
            EditorKit(
                editorKitController: editorKitController,
            )
        }
    }
}

```

上面代码中通过设置变量实现相关功能，使用方法如下：

```julia
editorKitController.setWidth(width)
editorKitController.setHeight(height)
editorKitController.setLanguageAndText(language, text)
editorKitController.setText(text)
editorKitController.insertTextOnCursor(text, offset: offset)
editorKitController.setFontSize(fontSize)
editorKitController.setTabLen(tabLen)
```

上面代码中通过使用方法获取 editorKit 中文本，使用方法如下：

```julia
editorKitController.getText()
```

当前默认语言为C语言，字体大小为13，主题为DARCULA，缩进值为4，编辑器高度为300.0，编辑器宽度为380.0，代码编辑器内容实时更新

## 依赖版本

### Tree-sitter Parser 版本

| 编号 | 语言 | 版本号    | 源码地址 |
| ---- | ---- |--------| -------- |
| 1 | **tree-sitter** | 0.25.4 | https://github.com/tree-sitter/tree-sitter |
| 2 | **bash** | 0.23.0 | https://github.com/tree-sitter/tree-sitter-bash |
| 3 | **c** | 0.23.5 | https://github.com/tree-sitter/tree-sitter-c |
| 4 | **cj (Cangjie)** | 1.1.0  | https://gitcode.com/Cangjie-SIG/tree-sitter-cangjie |
| 5 | **cpp** | 0.23.4 | https://github.com/tree-sitter/tree-sitter-cpp |
| 6 | **csharp** | 0.23.0 | https://github.com/tree-sitter/tree-sitter-c-sharp |
| 7 | **dart** | 0.2.0  | https://github.com/nielsenko/tree-sitter-dart |
| 8 | **elixir** | 0.3.0  | https://github.com/elixir-lang/tree-sitter-elixir |
| 9 | **erlang** | 0.12   | https://github.com/WhatsApp/tree-sitter-erlang |
| 10 | **go** | 0.23.4 | https://github.com/tree-sitter/tree-sitter-go |
| 11 | **haskell** | master | https://github.com/tree-sitter/tree-sitter-haskell |
| 12 | **html** | 0.23.2 | https://github.com/tree-sitter/tree-sitter-html |
| 13 | **java** | 0.23.5 | https://github.com/tree-sitter/java-tree-sitter |
| 14 | **javascript** | 0.23.1 | https://github.com/tree-sitter/tree-sitter-javascript |
| 15 | **kotlin** | 1.1.0  | https://github.com/tree-sitter-grammars/tree-sitter-kotlin |
| 16 | **lua** | 0.0.18 | https://github.com/tree-sitter-grammars/tree-sitter-lua |
| 17 | **objc** | 3.0.0  | https://github.com/tree-sitter-grammars/tree-sitter-objc |
| 18 | **objcpp** | main   | https://github.com/panicinc/tree-sitter-objcpp/tree/main |
| 19 | **perl** | 1.1.1  | https://github.com/tree-sitter-perl/tree-sitter-perl |
| 20 | **php** | 0.20.0 | https://github.com/tree-sitter/tree-sitter-php |
| 21 | **python** | 1.20.3 | https://github.com/tree-sitter/tree-sitter-python |
| 22 | **r** | 1.2.0  | https://github.com/r-lib/tree-sitter-r |
| 23 | **racket** | 0.23.0 | https://github.com/6cdh/tree-sitter-racket |
| 24 | **ruby** | 0.20.1 | https://github.com/tree-sitter/tree-sitter-ruby |
| 25 | **rust** | 0.20.3 | https://github.com/tree-sitter/tree-sitter-rust |
| 26 | **scala** | 0.19.1 | https://github.com/tree-sitter/tree-sitter-scala |
| 27 | **sql** | 0.3.10 | https://github.com/DerekStride/tree-sitter-sql |
| 28 | **swift** | 0.25.0 | https://github.com/tree-sitter/swift-tree-sitter |
| 29 | **typescript** | 0.20.3 | https://github.com/tree-sitter/tree-sitter-typescript |

## 约束与限制
 在下述版本验证通过：

| 编号 | 依赖构建工具                                 | 版本号    |
| ---- | -------------------------------------------- | --------- |
| 1    | **DevEco Studio 6.1.1 Release**              | 6.1.1.280 |
| 2    | **cjc**                                      | v1.1.3    |
| 3    | **DevEco Studio-Cangjie Plugin 6.1.1 Beta1** | 6.1.1.280 |
| 4    | **compatibility-sdk-6.1.1.280**              | 6.1.1.280 |

## 开源协议

本项目基于 [Apache-2.0 License](./LICENSE)，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。
