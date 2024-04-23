from ohos import base.*
from ohos import component.*
from ohos import state_manage.*
from ohos import state_macro_manage.*
from std import collection.*
import editor_kit.*
import editor_kit.editorKitUtils.*

@Entry
@Component
class MyView {
    // 子组件高度
    @State var subHeight: Float64 = 300.0

    // 子组件宽度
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

    // 测试用户输入不同语言，不同字体大小时候响应情况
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
