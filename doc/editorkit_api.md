### 1.1 editorKit 包

#### 1.1.1 介绍

editorKit包用于提供编辑器相关的 UI 组件，用于设置编辑器高度、宽度、字体大小、高亮主题、缩进长度、语言、编辑器文本等相关功能。

#### 1.1.2 主要接口

##### 1.1.2.1 EditorKit

```

public class EditorKit {
    /*
     * editorKit 编辑器高度，该参数无取值范围的限制，请用户根据实际应用需要设置合适的高度，推荐值300.0
     */
    @Link var subHeight: Float64
  
    /*
     * editorKit 编辑器宽度，该参数无取值范围的限制，请用户根据实际应用需要设置合适的宽度，推荐值380.0
     */
    @Link var subWidth: Float64
  
    /*
     * 当前文本编辑器内文本（全量文本，实时更新）
     */
    @Link var text: String

    /*
     * 创建字体变量，FONTSIEZETYPE类型，父组件提供的变量进行初始化。监控 fontSize 变化，触发组件刷新，当前范围：参考枚举类型 FONTSIEZETYPE
     */
    @Link @Watch[fontSizeUpdate] var fontSize: FONTSIEZETYPE

    /*
     * 创建主题变量(编辑器文本)，THEMENAMETYPE类型，父组件提供的变量进行初始化。监控 themeName 变化，触发组件刷新，当前范围：参考枚举类型 THEMENAMETYPE
     */
    @Link @Watch[themeNameUpdate] var themeName: THEMENAMETYPE

    /*
     * 创建语言变量，LANGUAGETYPE类型，当前范围：参考枚举类型 LANGUAGETYPE
     */
    @Link var language: LANGUAGETYPE

    /*
     * 创建模板变量，String类型，父组件提供的变量进行初始化。监控 language 变化，触发模板更新，组件刷新
     */
    @Link @Watch[templateUpdate] var template: String
  
    /*
     * 创建自动缩进长度变量，TABLENTYPE类型，父组件提供的变量进行初始化。参考枚举类型 TABLENTYPE
     */
    @Link var tabLen: TABLENTYPE
    
    // 记录文本真实占据行数信息
    @State var lineHeightArray: ObservedArrayList<Int64> = ObservedArrayList<Int64>()

    // 行号区域宽度
    @State var textCompWidth = 0.0

    // 行号区域高度
    @State var textCompHeight = 0.0
  
    /*
     * 渲染
     */
    public func render() {
        ...
    }
}

/*
 * 记录代码编辑器内文本信息（起始位置，具体内容）
 */
public class LineInfo {
    /*
     * 构造方法，初始化行起始位置
     */
    public init(start: Int64) {
        this.start = start
    }
  
    /*
     * 设置行具体内容
     */
    public func setValue(value: String) {
        this.value = value
    }
    
    /*
     * 设置当前行在编辑器中真实占用行数
     */
    public func setLineNo(num: Int64) {
        this.lineNo = num
    }
    
    /*
     * 设置当前行距离编辑器顶部距离
     */
    public func setHeight(num: Float64) {
        this.height = num
    }
  
    /*
     * 获取行起始位置
     */
    public func getStart() {
        this.start
    }
  
    /*
     * 获取行起始具体内容
     */
    public func getValue() {
        this.value
    }
    
    /*
     * 获取当前行在编辑器中真实占用行数
     */
    public func getLineNo() {
        this.lineNo
    }
    
    /*
     * 获取当前行距离编辑器顶部距离
     */
    public func getHeight() {
        this.height
    }
    
}
```

##### 1.1.2.2 枚举类型 LANGUAGETYPE

```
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
    }
}
```

##### 1.1.2.3 枚举类型 FONTSIEZETYPE

```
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
```

##### 1.1.2.4 枚举类型 THEMENAMETYPE

```
public enum THEMENAMETYPE {
    | DARCULA
    | MONOKAI
    | OBSIDIAN
    | LADIES_NIGHT
    | TOMORROW_NIGHT
    | VISUAL_STUDIO
    | INTELLIJ_LIGHT
    | SOLARIZED_LIGHT
    | ECLIPSE
}

public func convertThemeName(themeName: THEMENAMETYPE): String {
    match(themeName) {
        case THEMENAMETYPE.DARCULA => "DARCULA"
        case THEMENAMETYPE.MONOKAI => "MONOKAI"
        case THEMENAMETYPE.OBSIDIAN => "OBSIDIAN"
        case THEMENAMETYPE.LADIES_NIGHT =>  "LADIES_NIGHT"
        case THEMENAMETYPE.TOMORROW_NIGHT => "TOMORROW_NIGHT"
        case THEMENAMETYPE.VISUAL_STUDIO => "VISUAL_STUDIO"
        case THEMENAMETYPE.INTELLIJ_LIGHT => "INTELLIJ_LIGHT"
        case THEMENAMETYPE.SOLARIZED_LIGHT => "SOLARIZED_LIGHT"
        case THEMENAMETYPE.ECLIPSE => "ECLIPSE"
    }
}
```

##### 1.1.2.5 枚举类型 TABLENTYPE

```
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
```

#### 1.1.3 示例

以下是使用editorKit 库的一个实例，可以展示代码，以及更改属性（高度，宽度，字体大小，语言，模板，高亮主题）的一种方法。

```
from ohos import base.*
from ohos import component.*
from ohos import state_manage.*
from ohos import state_macro_manage.*
from std import collection.*
from editorkit import editor_kit.*
from editorkit import editor_kit.editorKitUtils.*

@Entry
@Component
class MyView {

    // 默认组件高度
    @State var subHeight: Float64 = 300.0
  
    // 默认组件宽度
    @State var subWidth: Float64 = 380.0
  
    // language 默认 C 语言
    @State var language: LANGUAGETYPE = LANGUAGETYPE.C

    // fontSize 默认 16
    @State var fontSize: FONTSIEZETYPE = FONTSIEZETYPE.SIXTEEN

    // theme 默认 DARCULA
    @State  var themeName: THEMENAMETYPE = THEMENAMETYPE.DARCULA

    // tabLen 默认 4
    @State var tabLen: TABLENTYPE = TABLENTYPE.FOUR

    // 当前文本编辑器内文本（全量文本，实时更新）
    @State var text: String = ""

    // 预制C语言模板，字符串格式
    @State var template: String = """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""

    let tabLenArray = [TABLENTYPE.TWO, TABLENTYPE.FOUR, TABLENTYPE.EIGHT]
    let languageArray = [LANGUAGETYPE.C, LANGUAGETYPE.CANGJIE, LANGUAGETYPE.GO, LANGUAGETYPE.JAVA, LANGUAGETYPE.KOTLIN, LANGUAGETYPE.SWIFT, LANGUAGETYPE.PYTHON, LANGUAGETYPE.PYTHON3, LANGUAGETYPE.RUST, LANGUAGETYPE.JAVASCRIPT, LANGUAGETYPE.TYPESCRIPT, LANGUAGETYPE.CSHARP, LANGUAGETYPE.CPP]
    let fontSizeArray = [FONTSIEZETYPE.TWELVE, FONTSIEZETYPE.THIRTEEN, FONTSIEZETYPE.FOURTEEN, FONTSIEZETYPE.FIVETEEN, FONTSIEZETYPE.SIXTEEN, FONTSIEZETYPE.EIGHTTEEN, FONTSIEZETYPE.TWENTY]
    let themeNameArray = [THEMENAMETYPE.DARCULA, THEMENAMETYPE.MONOKAI, THEMENAMETYPE.OBSIDIAN, THEMENAMETYPE.LADIES_NIGHT, THEMENAMETYPE.TOMORROW_NIGHT, THEMENAMETYPE.VISUAL_STUDIO, THEMENAMETYPE.INTELLIJ_LIGHT, THEMENAMETYPE.SOLARIZED_LIGHT, THEMENAMETYPE.ECLIPSE]

    /*
     * 测试可以通过该方法更换不同语言对应的模板
     */
    func getTemplate(language: LANGUAGETYPE): String {
        match (language) {
            case LANGUAGETYPE.C => return """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""
            case LANGUAGETYPE.CANGJIE => return """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}"""
            case LANGUAGETYPE.GO => return """
func twoSum(nums []int, target int) []int {

}"""
            case LANGUAGETYPE.JAVA => return """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}"""
            case LANGUAGETYPE.KOTLIN => return """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}"""
            case LANGUAGETYPE.SWIFT => return """
class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    }
}"""
            case LANGUAGETYPE.PYTHON => return """
class Solution(object):
    def twoSum(self, nums, target):
        \"\"\"
        :type nums: List[int]
        :type target: int
        :rtype: List[int]
        \"\"\""""
            case LANGUAGETYPE.PYTHON3 => return """
class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:"""
            case LANGUAGETYPE.RUST => return """
impl Solution {
   pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {

   }
}"""
            case LANGUAGETYPE.JAVASCRIPT => return """
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {

};"""
            case LANGUAGETYPE.TYPESCRIPT => return """
function twoSum(nums: number[], target: number): number[] {

};"""
            case LANGUAGETYPE.CSHARP => return """
public class Solution {
    public int[] TwoSum(int[] nums, int target) {

    }
}"""
            case LANGUAGETYPE.CPP => return """
class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {

    }
};"""
        }
    }

    /*
     * 测试可以通过该方法更换语言
     */
    func setLanguage(languageValue: LANGUAGETYPE): Unit {
        language = languageValue
        template = getTemplate(languageValue)
    }

    /*
     * 测试可以通过该方法更换字体
     */
    func setFontSize(fontSizeValue: FONTSIEZETYPE): Unit {
        fontSize = fontSizeValue
    }

    /*
     * 测试可以通过该方法更换主题
     */
    func setThemeName(themeNameValue: THEMENAMETYPE): Unit {
        themeName = themeNameValue
    }
  
    /*
     * 测试可以通过该方法更换语言
     */
    func setTabLen(len: TABLENTYPE): Unit {
        tabLen = len
    }

    func render() {
        Column() {
        	// 调用editorKit组件，并给属性赋初始值。
            EditorKit(
                language: language,
                fontSize: fontSize,
                themeName: themeName,
                template: template,
                tabLen: tabLen,
                subHeight: subHeight,
                subWidth: subWidth,
                text: text,
            )
             Text(text)
                .height(200.vp)
                .borderWidth(1.vp)

            // 测试切换语言接口 设置语言接口
            Column(){
                Text("切换语言")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(wrap: FlexWrap.Wrap)) {
                    ForEach(languageArray, itemGeneratorFunc: {item: LANGUAGETYPE, idx: Int64 =>
                        Button(convertLanguage(item))
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .width(120)
                            .height(40)
                            .backgroundColor(0x317aff)
                            .fontSize(16.fp)
                            .onClick({evt =>
                                setLanguage(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换字体大小接口，设置字体接口
            Column(){
                Text("切换字体")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(fontSizeArray, itemGeneratorFunc: {item: FONTSIEZETYPE, idx: Int64 =>
                        Button(convertFontSize(item).toString())
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .width(50)
                            .height(40)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                setFontSize(item)
                            })
                    })
                }
            }.borderWidth(2.vp)
        
            //测试切换缩进长度，设置tab接口
            Column(){
                Text("切换缩进长度")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(tabLenArray, itemGeneratorFunc: {item: TABLENTYPE, idx: Int64 =>
                        Button(convertTabLen(item).toString())
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .height(40)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                setTabLen(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            //测试切换主题接口，设置主题接口
            Column(){
                Text("切换主题")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(themeNameArray, itemGeneratorFunc: {item: THEMENAMETYPE, idx: Int64 =>
                        Button(convertThemeName(item))
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .height(40)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                setThemeName(item)
                            })
                    })
                }
            }.borderWidth(2.vp)
        }
    }
}

```

### 1.2 editor_kit.widget包

#### 1.2.1 介绍

editor_kit.widget提供代码高亮相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.2.2 主要接口

##### 1.2.2.1 SyntaxHighlightEditText

```
public class SyntaxHighlightEditText {
    /*
     * 构造方法
     */
    public init()
   
    /*
     * 词法分析，并刷新代码高亮颜色
     * 
     * 参数 String - 代码上下文
     * 参数 String - 编程语言名称
     * 参数 String - 高亮主题名称
     * 参数 Length - 需要设置的字体
     * 参数 RichEditorController - 提供颜色更新的UI组件
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     */
    public func syntaxHighlight(spanValue: String, languageName: String, themeName: String, fontSize: Length, controller: RichEditorController, lineStart: Int64, lineEnd: Int64)
}
```

#### 1.2.3 示例

下面是代码高亮的用例，代码如下：

```
from editorkit import editor_kit.widget.*
from editorkit import treesitter.*

main() {
	var editor: SyntaxHighlightEditText = SyntaxHighlightEditText()
	var controller: RichEditorController = RichEditorController()
	var spanValue: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}
""" 
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var languageName: String = "C"
	var themeName: String = "DARCULA"
	var fontSize: Int64 = 16
	editor.syntaxHighlight(spanValue, languageName, themeName, fontSize.vp, controller, lineStart, lineEnd)
	// 需要连接手机查看高亮效果
}
```

### 1.3 language_c.lexer包

#### 1.3.1 介绍

language_c.lexer提供c语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.3.2 主要接口

##### 1.3.2.1 CStyler

```
public class CStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行c语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult>
}
```

##### 1.3.2.2 CProcessor

```
public class CProcessor <: LanguageProcessor {
   /*
    * 获取C代码解析后的token列表
    *
    * 返回值: ArrayList<TokenInfo<CTOKEN>>
    */
	public func getTokenList(): ArrayList<TokenInfo<CTOKEN>>

   /*
    * 将node的C语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的C代码
    * 参数 node - C代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - C代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行C代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的C代码
    * 参数 lineStart - 触发位置所在行的起始位置
    * 参数 lineEnd - 触发位置所在行的结束位置
    */
	public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}
```

#### 1.3.3 示例

##### 1.3.3.1 c语言代码词法解析及归类

下面是c语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_c.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}
""" 
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = CStyler("C").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 20
```

##### 1.3.3.2 获得c语言tokenlist列表

下面是获得c语言tokenlist列表的用例，代码如下：

```c
 from editorkit import language_c.lexer

 main() {
 	var codeTemplate: String = """
 int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

 }
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	CProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = CProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.4 language_cj.lexer包

#### 1.4.1 介绍

language_cj.lexer提供仓颉语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.4.2 主要接口

##### 1.4.2.1 CJStyler

```
public class CJStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行cangjie语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.4.2.2 CangjieProcessor

```
public class CangjieProcessor <: LanguageProcessor {
       /*
        * 获取Cangjie代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<CJTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<CJTOKEN>>

   /*
    * 将node的Cangjie语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的Cangjie代码
    * 参数 node - Cangjie代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - Cangjie代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行Cangjie代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的Cangjie代码
    * 参数 lineStart - 触发位置所在行的起始位置
    * 参数 lineEnd - 触发位置所在行的结束位置
    */
	public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}
```

#### 1.4.3 示例

##### 1.4.3.1 cangjie语言代码词法解析及归类

下面是仓颉语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_cj.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = CJStyler("Cangjie").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 26
```

##### 1.4.3.2 获得cangjie语言tokenlist列表

下面是获得cangjie语言tokenlist列表的用例，代码如下：

```
from editorkit import language_cj.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	CangjieProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = CangjieProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.5 language_go.lexer包

#### 1.5.1 介绍

language_go.lexer提供go语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.5.2 主要接口

##### 1.5.2.1 GoStyler

```
public class GoStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行go语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.5.2.2 GoProcessor

```
public class GoProcessor <: LanguageProcessor {
       /*
        * 获取go代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<GOTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<GOTOKEN>>

   /*
    * 将node的go语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的go代码
    * 参数 node - go代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - go代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行go代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的go代码
    * 参数 lineStart - 触发位置所在行的起始位置
    * 参数 lineEnd - 触发位置所在行的结束位置
    */
	public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}
```

#### 1.5.3 示例

##### 1.5.3.1 go语言代码词法解析及归类

下面是go语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_go.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
func twoSum(nums []int, target int) []int {

}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = GoStyler("Go").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 16
```

##### 1.5.3.2 获得go语言tokenlist列表

下面是获得go语言tokenlist列表的用例，代码如下：

```
from editorkit import language_go.lexer

 main() {
 	var codeTemplate: String = """
func twoSum(nums []int, target int) []int {

}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	GoProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = GoProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.6 language_java.lexer包

#### 1.6.1 介绍

language_java.lexer提供java语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.6.2 主要接口

##### 1.6.2.1 JavaStyler

```
public class JavaStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行java语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.6.2.2 JavaProcessor

```
public class JavaProcessor <: LanguageProcessor {
       /*
        * 获取java代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<JAVATOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<JAVATOKEN>>

   /*
    * 将node的java语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的java代码
    * 参数 node - java代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - java代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行java代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的java代码
    * 参数 lineStart - 触发位置所在行的起始位置
    * 参数 lineEnd - 触发位置所在行的结束位置
    */
	public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}
```

#### 1.6.3 示例

##### 1.6.3.1 java语言代码词法解析及归类

下面是java语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_java.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = JavaStyler("Java").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 21
```

##### 1.6.3.2 获得java语言tokenlist列表

下面是获得java语言tokenlist列表的用例，代码如下：

```
from editorkit import language_java.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	JavaProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = JavaProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.7 language_kotlin.lexer包

#### 1.7.1 介绍

language_kotlin.lexer提供kotlin语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.7.2 主要接口

##### 1.7.2.1 KotlinStyler

```
public class KotlinStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行kotlin语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 lineStart - 触发位置所在行的起始位置
     * 参数 lineEnd - 触发位置所在行的结束位置
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.7.2.2 KotlinProcessor

```
public class KotlinProcessor <: LanguageProcessor {
       /*
        * 获取kotlin代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<KOTLINTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<KOTLINTOKEN>>

   /*
    * 将node的kotlin语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的kotlin代码
    * 参数 node - kotlin代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - kotlin代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行kotlin代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的kotlin代码
    * 参数 lineStart - 触发位置所在行的起始位置
    * 参数 lineEnd - 触发位置所在行的结束位置
    */
	public func execute(spansValue: String, lineStart: Int64, lineEnd: Int64): Unit
}
```

#### 1.7.3 示例

##### 1.7.3.1 kotlin语言代码词法解析及归类

下面是kotlin语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_kotlin.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = KotlinStyler("Kotlin").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 19
```

##### 1.7.3.2 获得kotlin语言tokenlist列表

下面是获得kotlin语言tokenlist列表的用例，代码如下：

```
from editorkit import language_kotlin.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	KotlinProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = KotlinProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.8 treesitter包

#### 1.8.1 介绍

language_cj.lexer提供仓颉代码解析库相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.8.2 主要接口

##### 1.8.2.1 Languages

```
public class Languages {
   /*
    * 获得指向C语言的结构体指针
    *
    * 返回值: 指向C语言的结构体指针类型
    */
    public static func C(): CPointer<Unit> {
        unsafe { tree_sitter_c() }
    }

   /*
    * 获得指向Cangjie语言的结构体指针
    *
    * 返回值: 指向Cangjie语言的结构体指针类型
    */
    public static func Cangjie(): CPointer<Unit> {
        unsafe { tree_sitter_char() }
    }

   /*
    * 获得指向Kotlin语言的结构体指针
    *
    * 返回值: 指向Kotlin语言的结构体指针类型
    */
    public static func Kotlin(): CPointer<Unit> {
        unsafe { tree_sitter_kotlin() }
    }

   /*
    * 获得指向Java语言的结构体指针
    *
    * 返回值: 指向Java语言的结构体指针类型
    */
    public static func Java(): CPointer<Unit> {
        unsafe { tree_sitter_java() }
    }

   /*
    * 获得指向Go语言的结构体指针
    *
    * 返回值: 指向Go语言的结构体指针类型
    */
    public static func Go(): CPointer<Unit> {
        unsafe { tree_sitter_go() }
    }

}
```

##### 1.8.2.2 Node

```
public class Node {
   /*
    * TSNode结构体构造得到Node对象
    *
    * 返回值: Node对象
    */
    public init(node: TSNode) {
        this.node = node
    }
  
   /*
    * Node对象值是否为空
    *
    * 返回值: Bool字面量
    */
    public func isNull(): Bool {
        unsafe { ts_node_is_null(this.node) }
    }

   /*
    * 通过索引获得当前Node的孩子
    *
    * 返回值: Node对象
    */
    public func getChild(child_index: UInt32): Node {
        let child = unsafe { ts_node_child(this.node, child_index) }
        Node(child)
    }
  
   /*
    * 获得当前Node孩子数量
    *
    * 返回值: UInt32
    */
    public func getChildCount(): UInt32 {
        unsafe { ts_node_child_count(this.node) }
    }

   /*
    * 获得当前Node的startByte的属性值
    *
    * 返回值: UInt32
    */
    public func getStartByte(): UInt32 {
        unsafe { ts_node_start_byte(this.node) }
    }

   /*
    * 获得当前Node的endByte的属性值
    *
    * 返回值: UInt32
    */
    public func getEndByte(): UInt32 {
        unsafe { ts_node_end_byte(this.node) }
    }

   /*
    * 获得当前Node的type的属性值
    *
    * 返回值: CString
    */
    public func getNodeType(): CString {
        unsafe { ts_node_type(this.node) }
    }

   /*
    * 判断当前Node是否包含错误
    *
    * 返回值: Bool
    */
    public func hasError(): Bool {
        unsafe { ts_node_has_error(this.node) }
    }

   /*
    * 从给定的节点开始创建一个新的树形游标
    *
    * 返回值: TreeCursor对象
    */
    public func walk(): TreeCursor {
        let cursor = unsafe { ts_tree_cursor_new(this.node) }
        TreeCursor(cursor);
    }

   /*
    * 获得Node对象的属性node
    *
    * 返回值: TSNode
    */
    public func getNode() {
        this.node
    }
}
```

##### 1.8.2.3 Parser

```
public class Parser {
   /*
    * 构造得到Parser对象
    *
    * 返回值: Parser对象
    */
    public init() {
        this.parser = unsafe { ts_parser_new() }
    }

   /*
    * 设置Parser用于解析的语言
    *
    * 参数 language - 用于代码解析的语言
    * 返回值: Bool字面量
    */
    public func setLanguage(language: CPointer<Unit>): Bool {
        unsafe { ts_parser_set_language(this.parser, language) }
    }

   /*
    * 使用Parser做代码解析
    *
    * 参数 old_tree - 原先的解析树old_tree
    * 参数 string - 解析的代码
    * 参数 length - 解析代码的长度
    * 返回值: 解析树Tree对象
    */
    public func parseString(old_tree: Tree, string: CString, length: UInt32): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        let tree = unsafe { ts_parser_parse_string(this.parser, CPointer<Unit>(), sourceCode, sourceLen) }
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        cjTree
    }

   /*
    * 将parser属性值在垃圾回收时释放
    *
    */
    public func close() {
        unsafe { ts_parser_delete(this.parser) }
    }

   /*
    * 获得Parser对象的属性parser
    *
    * 返回值: CPointer<Unit>
    */
    public func getParser() {
        parser
    }
}
```

##### 1.8.2.4 Tree

```
public class Tree {
   /*
    * tree指针构造得到Tree对象
    *
    * 返回值: Tree对象
    */
    public init(tree: CPointer<Unit>) {
        this.tree = tree
    }

   /*
    * 获得Tree的根节点
    *
    * 返回值: Node对象
    */
    public func getRootNode(): Node {
        let node = unsafe { ts_tree_root_node(this.tree) }
        Node(node)
    }

   /*
    * 将tree属性值在垃圾回收时释放
    *
    */
    public func close() {
        unsafe { ts_tree_delete(this.tree) }
    }

   /*
    * 获得Tree对象的属性tree
    *
    * 返回值: CPointer<Unit>
    */
    public func getTree() {
        tree
    }
}
```

#### 1.8.3 示例

```
import treesitter.*

public func parseCode(content: String): Unit {
	let parser = Parser()
	parser.setLanguage(Languages.C())

	let tree: Tree = parser.parseString(content)
	let rootNode: Node = tree.getRootNode()
  
	tree.close()
        parser.close()
}
```
