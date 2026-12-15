local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAddAttrConvert", slot0_0.Battle.BattleBuffAddAttr)
slot0_0.Battle.BattleBuffAddAttrConvert = slot1_0
slot1_0.__name = "BattleBuffAddAttrConvert"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot0_0.Battle.BattleBuffEffect.FX_TYPE_MOD_ATTR
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._group = slot0._tempData.arg_list.group or slot2:GetID()
	slot0._attr = slot0._tempData.arg_list.attr
	slot0._convertAttr = slot0._tempData.arg_list.convertAttr
	slot0._convertAttrValue = slot0_0.Battle.BattleAttr.GetBase(slot1, slot0._convertAttr)
	slot0._convertRate = slot0._tempData.arg_list.convertRate
	slot0._number = (slot0._tempData.arg_list.number or 0) + slot0._convertAttrValue * slot0._convertRate
	slot0._numberBase = slot0._number
end
