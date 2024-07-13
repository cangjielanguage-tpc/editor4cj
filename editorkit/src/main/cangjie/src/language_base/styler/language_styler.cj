/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package language_base.styler

from std import collection.*
import language_base.model.*
import treesitter.*

public interface LanguageStyler {
    func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult>

}