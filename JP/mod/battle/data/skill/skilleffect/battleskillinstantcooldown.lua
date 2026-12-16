local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleSkillInstantCoolDown", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillInstantCoolDown = slot1_0
slot1_0.__name = "BattleSkillInstantCoolDown"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)

	slot0._weaponType = slot0._tempData.arg_list.weaponType
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:_GetWeapon(slot1)

	if slot3 then
		slot3:QuickCoolDown()
	end
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:DoDataEffect(slot1, nil)
end

slot1_0._GetWeapon = function(slot0, slot1)
	local slot3
	slot2 = nil

	if slot0._weaponType == "AirAssist" then
		slot3 = slot1:GetAirAssistQueue()
		slot2 = slot3 and slot3:GetQueueHead()
	elseif slot0._weaponType == "ChargeWeapon" then
		slot3 = slot1:GetChargeQueue()
		slot2 = slot3 and slot3:GetQueueHead()
	end

	return slot2
end
