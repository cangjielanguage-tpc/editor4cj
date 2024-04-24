# 介绍

**EditorKit** 是 HarmonyOS 的多语言代码编辑库。用户通过定义EditorKit类对象，实现对语言(language)、字体大小(fontSize)、主题名称(themeName)、代码(template)、代码编辑器高度(subHeight)、代码编辑器宽度(subWidth)、自动缩进(tabLen)、编辑器文本(text)的设置，进而实现代码高亮、滚动条、行号显示等功能，当前只支持utf8编码。

注意：当前代码编辑器仅支持输入语法正确的场景进行关键字的高亮显色，如果输入的语法不正确，代码编辑器中的代码可能高亮显色异常。

## 特性

* 支持代码编辑功能
* 支持代码高亮功能，当前支持C、Cangjie、Go、Java、Kotlin、Swift、Python、Python3、Rust、JavaScript、TypeScript、C#、C++语言
* 支持代码滚动功能
* 支持行号显示功能
* 支持自动缩进功能
* 支持语言切换、模板代码显示功能
* 支持字体大小设置
* 支持高亮主题切换
* 支持代码编辑器高度、代码编辑器宽度、编辑器文本的设置

# 软件架构

## 架构

![test](./doc/images/software_structure.png)

## 源码目录

```
├── README.md                                # 整体介绍
├── build.py                                 # editorkit编译产物打包脚本
├── doc                                      # 文档目录，包括设计文档，API接口文档等
│   └── editkit_api.md                       # API接口文档
│   └─src
│      └─main
│          ├─cangjie                         # 源码目录
│          │  ├─src
│          │  │  ├─editor_kit                # 支持多语言的代码编辑库，为开发者提供便携代码的界面
│          │  │  ├─language_base             # 语言词法高亮基类
│          │  │  ├─language_c                # C语言词法高亮归类
│          │  │  ├─language_cj               # Cangjie语言词法高亮归类
│          │  │  ├─language_language_cpp     # C++语言词法高亮归类
│          │  │  ├─language_csharp           # C#语言词法高亮归类
│          │  │  ├─language_go               # Go语言词法高亮归类
│          │  │  ├─language_java             # Java语言词法高亮归类
│          │  │  ├─language_javascript       # Javascript语言词法高亮归类
│          │  │  ├─language_kotlin           # Kotlin语言词法高亮归类
│          │  │  ├─language_python           # Python语言词法高亮归类
│          │  │  ├─language_rust             # Rust语言词法高亮归类
│          │  │  ├─language_swift            # Swift语言词法高亮归类
│          │  │  ├─language_typescript       # Typescript语言词法高亮归类
│          │  │  └─treesitter                # 语言词法解析库封装
│          │  │  └─index.cj                  # 默认页面
│          │  │  └─main_ability.cj           # 页面主入口
│          │  │  └─ability_stage.cj          # ability实体
```

## 接口说明

主要类和函数接口说明详见 [API](https://open.codehub.huawei.com/innersource/CangjieLang/Cangjie-Community/Cangjie-EditorKit/files?ref=editkit&filePath=doc%2Feditorkit_api.md&isFile=true)

# 使用说明

## 编译构建

1. 使用cjpm进行构建

```shell
cjpm build --target=aarch64-linux-ohos
```

2. 使用cangjie studio构建

执行命令 build / Build Hap(s)/APP(s) / Build Hap(s)

## 三方库导入与使用

### 导入

1. 请确保当前环境安装了python3，在Cangjie-EditorKit文件文件夹下执行命令，生成Cangjie-EditorKit\editorkit 文件夹
   ```shell
   python build.py

   # or

   python3 build.py
   ```
2. 将 editorkit 文件夹放在工程目录"{cangjie_project_name}\entry\libs"
3. 配置打包文件路径：{cangjie_project_name}\entry\src\main\cangjie\module.json 文件中 pakage_requires/path_option 添加 editorkit 文件夹路径

### 使用

```
from editorkit import editor_kit.*
```

## 功能示例

### editorKit库UI交互

用户通过定义EditorKit类对象，实现对语言(language)、字体大小(fontSize)、主题名称(themeName)、缩进长度(tabLen)、代码(template)、代码编辑器高度(subHeight)、代码编辑器宽度(subWidth)、编辑器内代码（text，根据用户的编辑实时改变）的设置，进而实现代码高亮、滚动条等功能。

定义示例代码如下：

```
from ohos import base.*
from ohos import component.*
from ohos import state_manage.*
from ohos import state_macro_manage.*
from std import collection.*
from editorkit import editor_kit.*
from editorkit import editor_kit.editorKitUtils.*

@MainEntry
@Component
class MyView {
    // 默认组件高度
    @State var subHeight: Float64 = 300.0
    // 默认组件宽度
    @State var subWidth: Float64 = 380.0
    // language 默认 C 语言
    @State var language: LANGUAGETYPE = LANGUAGETYPE.C
    // fontSize 默认 16fp
    @State var fontSize: FONTSIEZETYPE = FONTSIEZETYPE.SIXTEEN
    // tabLen 默认 4
    @State var tabLen: TABLENTYPE = TABLENTYPE.FOUR
    // theme 默认 DARCULA
    @State  var themeName: THEMENAMETYPE = THEMENAMETYPE.DARCULA
    // 当前文本编辑器内文本（全量文本，实时更新）
    @State var text: String = ""
    // 预制C语言模板，字符串格式
    @State var template: String = """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""

    func render() {
        Column() {
        	// 调用editorKit组件，并给属性赋初始值。
            EditorKit(
                language: language,
                fontSize: fontSize,
                themeName: themeName,
                tabLen: tabLen,
                template: template,
                subHeight: subHeight,
                subWidth: subWidth,
                text: text,
            )
        }
    }
}
```

上面代码中通过修改代码实现相关功能，修改代码如下：

```julia
EditorKit(
    language: language,
    fontSize: fontSize,
    themeName: themeName,
    tabLen: tabLen,
    template: template,
    subHeight: subHeight,
    subWidth: subWidth,
    text: text,
)
```

当前默认语言为C语言，字体大小为16，主题为DARCULA，缩进值为4，编辑器高度为300.0，编辑器宽度为380.0，代码编辑器内容实时更新

## 约束与限制

当前基于  [OpenHarmony Cangjie Mobile1.1.0.B034](https://cmc-szv.clouddragon.huawei.com/cmcversion/index/releaseView?deltaId=10344368806823168&isSelect=Software)版本实现的

## 开源协议

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。
