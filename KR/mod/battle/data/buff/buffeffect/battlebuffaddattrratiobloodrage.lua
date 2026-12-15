local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAddAttrRatioBloodrage", slot0_0.Battle.BattleBuffAddAttr)
slot0_0.Battle.BattleBuffAddAttrRatioBloodrage = slot1_0
slot1_0.__name = "BattleBuffAddAttrRatioBloodrage"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.GetEffectType = function(slot0)
	return slot0_0.Battle.BattleBuffEffect.FX_TYPE_MOD_ATTR
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._group = slot0._tempData.arg_list.group or slot2:GetID()
	slot0._attr = slot0._tempData.arg_list.attr
	slot0._threshold = slot0._tempData.arg_list.threshold
	slot0._value = slot0._tempData.arg_list.value
	slot0._attrBound = slot0._tempData.arg_list.attrBound
	slot0._number = 0
end

slot1_0.doOnHPRatioUpdate = function(slot0, slot1, slot2)
	slot0:UpdateAttr(slot1)
end

slot1_0.calcBloodRageNumber = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetHPRate()

	if slot0._threshold < slot2 then
		slot0._number = 0
	else
		slot0._number = (slot0._threshold - slot2) / slot0._value * slot0_0.Battle.BattleAttr.GetBase(slot1, slot0._attr) * 0.0001

		if slot0._attrBound then
			slot0._number = math.min(slot0._number, slot0._attrBound)
		end
	end
end

slot1_0.doOnHPRatioUpdate = function(slot0, slot1, slot2)
	slot0:calcBloodRageNumber(slot1)
	slot0:UpdateAttr(slot1)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot0._number = 0

	slot0:UpdateAttr(slot1)
end
