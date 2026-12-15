local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAddAttrRatio", slot0_0.Battle.BattleBuffAddAttr)
slot0_0.Battle.BattleBuffAddAttrRatio = slot1_0
slot1_0.__name = "BattleBuffAddAttrRatio"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot0_0.Battle.BattleBuffEffect.FX_TYPE_MOD_ATTR
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._group = slot0._tempData.arg_list.group or slot2:GetID()
	slot0._attr = slot0._tempData.arg_list.attr
	slot0._attrBound = slot0._tempData.arg_list.attrBound
	slot0._number = slot0._tempData.arg_list.number * slot0_0.Battle.BattleAttr.GetBase(slot1, slot0._tempData.arg_list.convertAttr or slot0._attr) * 0.0001
	slot0._numberBase = slot0._number

	if slot0._attrBound then
		slot0._numberBase = math.min(slot0._numberBase, slot0._attrBound)
	end

	slot0._attrID = slot0._tempData.arg_list.attr_group_ID
end
