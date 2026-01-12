/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package ohos_app_cangjie_entry

import ohos.base.*
import std.collection.*
import editorkit.editor_kit.*
import editorkit.editor_kit.editorKitUtils.*
import editorkit.editor_kit.utils.*

import kit.ArkUI.LengthProp
import kit.ArkUI.Column
import kit.ArkUI.Row
import kit.ArkUI.Text
import kit.ArkUI.CustomView
import kit.ArkUI.CJEntry
import kit.ArkUI.loadNativeView
import kit.ArkUI.FontWeight
import kit.ArkUI.SubscriberManager
import kit.ArkUI.ObservedProperty
import kit.ArkUI.LocalStorage
import ohos.arkui.state_macro_manage.Entry
import ohos.arkui.state_macro_manage.Component
import ohos.arkui.state_macro_manage.State
import ohos.arkui.component.flex.Flex
import ohos.arkui.component.common.ItemAlign
import ohos.arkui.component.common.FlexWrap
import ohos.arkui.component.button.Button
import ohos.arkui.component.button.ButtonType
import ohos.arkui.component.for_each.ForEach
import ohos.arkui.component.custom_component.ViewBuilder
import ohos.arkui.state_management.ViewStackProcessor

import ohos.arkui.component.recycle.__Recycle__

import ohos.arkui.component.custom_component.LegalCallCheck
import kit.ArkUI.*

@Entry
@Component
class EntryView {
    // 子组件高度
    var height: Float64 = 300.0

    // 子组件宽度
    var width: Float64 = 380.0

    // language 默认 C 语言
    var language: LANGUAGETYPE = LANGUAGETYPE.C

    // fontSize 默认 16
    var fontSize: Int64 = 13

    // theme 默认 DARCULA
    var themeName = "DARCULA"
    var theme: ColorScheme = DARCULA

    var themeName3 = "MONOKAI"
    var theme3: ColorScheme = MONOKAI

    var themeName4 = "OBSIDIAN"
    var theme4: ColorScheme = OBSIDIAN

    var themeName5 = "LADIES_NIGHT"
    var theme5: ColorScheme = LADIES_NIGHT

    var themeName6 = "TOMORROW_NIGHT"
    var theme6: ColorScheme = TOMORROW_NIGHT

    var themeName7 = "VISUAL_STUDIO"
    var theme7: ColorScheme = VISUAL_STUDIO

    var themeName8 = "INTELLIJ_LIGHT"
    var theme8: ColorScheme = INTELLIJ_LIGHT

    var themeName9 = "SOLARIZED_LIGHT"
    var theme9: ColorScheme = SOLARIZED_LIGHT

    var themeName10 = "ECLIPSE"
    var theme10: ColorScheme = ECLIPSE

    var themeName2 = "new_MONOKAI"
    var theme2: ColorScheme = ColorScheme(
                                textColor : Color(0xF8F8F8),
                                cursorColor : Color(0xBBBBBB),
                                backgroundColor : Color(0x272823),
                                gutterColor : Color(0x272823),
                                gutterDividerColor : Color(0x5B5A4F),
                                gutterCurrentLineNumberColor : Color(0xC8BBAC),
                                gutterTextColor : Color(0x5B5A4F),
                                selectedLineColor : Color(0x34352D),
                                selectionColor : Color(0x666666),
                                suggestionQueryColor : Color(0x7CE0F3),
                                findResultBackgroundColor : Color(0x5F5E5A),
                                delimiterBackgroundColor : Color(0x5F5E5A),
                                numberColor : Color(0xBB8FF8),
                                operatorColor : Color(0xF8F8F2),
                                keywordColor : Color(0xEB347E),
                                typeColor : Color(0x7FD0E4),
                                langConstColor : Color(0xEB347E),
                                preprocessorColor : Color(0xEB347E),
                                variableColor : Color(0x7FD0E4),
                                methodColor : Color(0xB6E951),
                                stringColor : Color(0xEBE48C),
                                commentColor : Color(0x89826D),
                                tagColor : Color(0xF8F8F8),
                                tagNameColor : Color(0xEB347E),
                                attrNameColor : Color(0xB6E951),
                                attrValueColor : Color(0xEBE48C),
                                entityRefColor : Color(0xBB8FF8)
                            )

    var themeName11 = "CUSTOM"
    var theme11: ColorScheme = DARCULA.copy().setBackgroundColor(Color(0xFF0000)).build()

    var themeMap: HashMap<String, ColorScheme> = HashMap<String, ColorScheme>([(themeName, theme),
        (themeName2, theme2),
        (themeName3, theme3),
        (themeName4, theme4),
        (themeName5, theme5),
        (themeName6, theme6),
        (themeName7, theme7),
        (themeName8, theme8),
        (themeName9, theme9),
        (themeName10, theme10),
        (themeName11, theme11)])

    // tabLen 默认 4
    var tabLen: Int64 = 4

    var text: String = """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""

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
            case LANGUAGETYPE.PHP => """
<?php

class Solution {

    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {

    }
}
?>"""
            case LANGUAGETYPE.RUBY => """
# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)

end"""
            case LANGUAGETYPE.SQL => """
-- 如果test数据库不存在，就创建test数据库：
CREATE DATABASE IF NOT EXISTS test;

-- 切换到test数据库
USE test;

-- 删除classes表和students表（如果存在）：
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS students;

-- 创建classes表：
CREATE TABLE classes (
id BIGINT NOT NULL AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 创建students表：
CREATE TABLE students (
id BIGINT NOT NULL AUTO_INCREMENT,
class_id BIGINT NOT NULL,
name VARCHAR(100) NOT NULL,
gender VARCHAR(1) NOT NULL,
score INT NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 插入classes记录：
INSERT INTO classes(id, name) VALUES (1, '一班');
INSERT INTO classes(id, name) VALUES (2, '二班');
INSERT INTO classes(id, name) VALUES (3, '三班');
INSERT INTO classes(id, name) VALUES (4, '四班');

-- 插入students记录：
INSERT INTO students (id, class_id, name, gender, score) VALUES (1, 1, '小明', 'M', 90);
INSERT INTO students (id, class_id, name, gender, score) VALUES (2, 1, '小红', 'F', 95);
INSERT INTO students (id, class_id, name, gender, score) VALUES (3, 1, '小军', 'M', 88);
INSERT INTO students (id, class_id, name, gender, score) VALUES (4, 1, '小米', 'F', 73);
INSERT INTO students (id, class_id, name, gender, score) VALUES (5, 2, '小白', 'F', 81);
INSERT INTO students (id, class_id, name, gender, score) VALUES (6, 2, '小兵', 'M', 55);
INSERT INTO students (id, class_id, name, gender, score) VALUES (7, 2, '小林', 'M', 85);
INSERT INTO students (id, class_id, name, gender, score) VALUES (8, 3, '小新', 'F', 91);
INSERT INTO students (id, class_id, name, gender, score) VALUES (9, 3, '小王', 'M', 89);
INSERT INTO students (id, class_id, name, gender, score) VALUES (10, 3, '小丽', 'F', 85);

-- OK:
SELECT 'ok' as 'result:';"""
            case LANGUAGETYPE.DART => """
class Solution {
  List<int> twoSum(List<int> nums, int target) {

  }
}"""
            case LANGUAGETYPE.SCALA => """
object Solution {
    def twoSum(nums: Array[Int], target: Int): Array[Int] = {

    }
}"""
            case LANGUAGETYPE.ERLANG => """
-spec two_sum(Nums :: [integer()], Target :: integer()) -> [integer()].
two_sum(Nums, Target) ->
  ."""
            case LANGUAGETYPE.ELIXIR => """
defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do

  end
end"""
            case LANGUAGETYPE.LUA => """
functionTable = {}
testString = "atad atad atad"

function a(param)
    print("hello " .. param)
end

functionTable[1] = "a"

load(functionTable[1].."(testString)")()"""
            case LANGUAGETYPE.RACKET => return """
(define/contract (two-sum nums target)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  )"""
            case LANGUAGETYPE.OBJECTIVEC => return """
#import <Foundation/Foundation.h>

int main(int argc, char *argv[]) {

    @autoreleasepool {
        NSLog(@"Hello World!");
    }

   return 0;
}"""
            case LANGUAGETYPE.OBJECTIVECPP => return """
#include <vector>

@interface MyClass : NSObject
@property (nonatomic, strong) NSString *name;
@end

@implementation MyClass {
    std::vector<int> _number;
}

- (void)doSomething {
    NSLog(@"Hello, %@, self.name);
    _numbers.push_back(42);
}
@end"""
            case LANGUAGETYPE.HASKELL => return """
roots :: (Float, Float, Float) -> (Float, Float)
roots (a,b,c) = (x1, x2) where
   x1 = e + sqrt d / (2 * a)
   x2 = e - sqrt d / (2 * a)
   d = b * b - 4 * a * c
   e = - b / (2 * a)
main = do
   putStrLn "The roots of our Polynomial equation are:"
   print (roots(1,-8,6))"""
            case LANGUAGETYPE.BASH => return """
#!/bin/bash

echo "Enter username"
read username
echo "Enter password"
read password

if [[ ( $username == "admin" && $password == "secret" ) ]]; then
echo "valid user"
else
echo "invalid user"
fi"""
            case LANGUAGETYPE.HTML => return """
<!DOCTYPE html>
<html>
<head>
<style>
img {
  width: 100%;
}
</style>
</head>
<body>

<img src="html5.gif" alt="HTML5 图标" width="128" height="128">

<img src="html5.gif" alt="HTML5 图标" style="width:128px;height:128px;">

</body>
</html>"""
            case LANGUAGETYPE.PERL => return """
#!/usr/bin/perl
$age = 25;             # An integer assignment
$name = "John Paul";   # A string
$salary = 1445.50;     # A floating point
print "Age = $age\n";
print "Name = $name\n";
print "Salary = $salary\n";
12345678"""
            case LANGUAGETYPE.R => return """
table = data.frame(
    姓名 = c("张三", "李四"),
    工号 = c("001","002"),
    月薪 = c(1000, 2000)
)
# 获取数据结构
str(table)"""
            case LANGUAGETYPE.OTHERS => return """
others
others"""
        }
    }
    var editorKitController: EditorKitController = EditorKitController(width: width, height: height, language: language, text: text, theme: theme)

    // 测试用户输入不同语言，不同字体大小时候响应情况
    let tabLenArray = [2, 4, 8]
    let languageArray = [LANGUAGETYPE.C, LANGUAGETYPE.CANGJIE, LANGUAGETYPE.GO, LANGUAGETYPE.JAVA, LANGUAGETYPE.KOTLIN,
        LANGUAGETYPE.SWIFT, LANGUAGETYPE.PYTHON, LANGUAGETYPE.PYTHON3, LANGUAGETYPE.RUST, LANGUAGETYPE.JAVASCRIPT,
        LANGUAGETYPE.TYPESCRIPT, LANGUAGETYPE.CSHARP, LANGUAGETYPE.CPP, LANGUAGETYPE.PHP, LANGUAGETYPE.RUBY, LANGUAGETYPE.SQL,
        LANGUAGETYPE.DART, LANGUAGETYPE.SCALA, LANGUAGETYPE.ERLANG, LANGUAGETYPE.ELIXIR, LANGUAGETYPE.LUA, LANGUAGETYPE.RACKET,
        LANGUAGETYPE.OBJECTIVEC, LANGUAGETYPE.OBJECTIVECPP, LANGUAGETYPE.HASKELL, LANGUAGETYPE.BASH, LANGUAGETYPE.HTML,
        LANGUAGETYPE.PERL, LANGUAGETYPE.R, LANGUAGETYPE.OTHERS]
    let fontSizeArray = [12, 13, 14, 15, 16, 18, 20]
    let themeNameArray = [themeName, themeName2, themeName11, themeName3, themeName4, themeName5, themeName6, themeName7, themeName8, themeName9, themeName10]
    let textArray = ["text 1","thiewanfia", "china", "this is a luanma", "oh my god", "finish?"]
    let externalKeyboardText = ["{}",".", "#", "+", "<>", "%", "()", "?", "[]", "-", "*", "/"]

    protected override func aboutToAppear() {
        let uiContext: UIContext = this.getUIContext();

        editorKitController.setContext(uiContext)
        editorKitController.setLanguageAndText(LANGUAGETYPE.C, this.text)
        editorKitController.setText(this.text)
        editorKitController.insertTextOnCursor("")
        editorKitController.setTabLen(4)
        editorKitController.setFontSize(13)
        editorKitController.setTheme(theme)
        editorKitController.setWidth(380.0)
        editorKitController.setHeight(600.0)
    }

    func build() {
        Column() {
            // 调用editorKit组件，并给属性赋初始值。
            EditorKit(editorKitController: editorKitController)

            Column(){
                Text("光标位置插入文本")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap) {
                    ForEach(externalKeyboardText, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(item)
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .width(55)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ evt =>
                                editorKitController.insertTextOnCursor(item, offset: 1)
                            })
                    })
                }
            }.borderWidth(2.vp)

            Column(){
                Text("高度")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(wrap: FlexWrap.Wrap) {
                    Button("300vp")
                        .shape(ButtonType.Capsule)
                        .stateEffect(true)
                        .width(120)
                        .height(25)
                        .backgroundColor(0x317aff)
                        .fontSize(16.fp)
                        .onClick({ evt =>
                            editorKitController.setHeight(300.0)
                        })
                    Button("600vp")
                        .shape(ButtonType.Capsule)
                        .stateEffect(true)
                        .width(120)
                        .height(25)
                        .backgroundColor(0x317aff)
                        .fontSize(16.fp)
                        .onClick({ evt =>
                            editorKitController.setHeight(600.0)
                        })
                }
            }.borderWidth(2.vp)

            //测试切换主题接口，设置主题接口
            Column(){
                Text("切换主题")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap) {
                    ForEach(themeNameArray, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(item)
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .width(110)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ evt =>
                                let colorScheme = themeMap.get(item)
                                if (let Some(color) <- colorScheme) {
                                    editorKitController.setTheme(color)
                                }
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换语言接口 设置语言接口
            Column(){
                Text("切换文本")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(wrap: FlexWrap.Wrap) {
                    ForEach(textArray, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(idx.toString())
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .width(50)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ evt =>
                                editorKitController.setText(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换字体大小接口，设置字体接口
            Column(){
                Text("切换字体")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap) {
                    ForEach(fontSizeArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Button(item.toString())
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .width(50)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ evt =>
                                editorKitController.setFontSize(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            //测试切换缩进长度，设置tab接口
            Column(){
                Text("切换缩进长度")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap) {
                    ForEach(tabLenArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Button(item.toString())
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ evt =>
                                editorKitController.setTabLen(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换语言接口 设置语言接口
            Column(){
                Text("切换语言")
                    .fontSize(16)
                    .backgroundColor(Color.Gray)
                Flex(wrap: FlexWrap.Wrap) {
                    ForEach(languageArray, itemGeneratorFunc: {item: LANGUAGETYPE, idx: Int64 =>
                        Button(convertLanguage(item))
                            .shape(ButtonType.Capsule)
                            .stateEffect(true)
                            .width(90)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(16.fp)
                            .onClick({evt =>
                                editorKitController.setLanguageAndText(item, getTemplate(item))
                            })
                    })
                }
            }.borderWidth(2.vp)

        }
    }
}
