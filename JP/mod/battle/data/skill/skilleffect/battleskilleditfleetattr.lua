local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillEditFleetAttr", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillEditFleetAttr = slot1_0
slot1_0.__name = "BattleSkillEditFleetAttr"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._fleetAttrName = slot0._tempData.arg_list.attr
	slot0._value = slot0._tempData.arg_list.value
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	if slot1:GetFleetVO() then
		slot3 = slot1:GetFleetVO():GetFleetAttr()

		slot3:SetCurrent(slot0._fleetAttrName, slot3:GetCurrent(slot0._fleetAttrName) + slot0._value)
	end
end
