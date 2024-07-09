/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package ohos_app_cangjie_entry

import ohos.ability.Ability

let ENTRYABILITY_REGISTER_RESULT = Ability.registerCreator("EntryAbility", {=> MainAbility()})
