local slot2, slot0_0, slot1_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleUnitEvent
slot3_0 = slot0_0.Battle.BattleTargetChoise
slot4_0 = class("BattleAutoMissileUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleAutoMissileUnit = slot4_0
slot4_0.__name = "BattleAutoMissileUnit"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)
end

slot4_0.createMajorEmitter = function(slot0_1, slot1, slot2_1, slot3)
	local slot6
	slot6 = slot0_0.Battle[slot3 or slot4_0.EMITTER_NORMAL].New(function (slot0, slot1, slot2, slot3, slot4)
		local slot6
		slot6 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot2_1], slot4, slot4_0.INTERNAL)

		slot6:SetOffsetPriority(slot3)
		slot6:SetShiftInfo(slot0, slot1)

		if slot0_1._tmpData.aim_type == slot1_0.WeaponAimType.AIM and slot4 ~= nil then
			slot6:SetRotateInfo(slot4:GetBeenAimedPosition(), slot0_1:GetBaseAngle(), slot2)
		else
			slot6:SetRotateInfo(nil, slot0_1:GetBaseAngle(), slot2)
		end

		slot6:setTrackingTarget(slot4)
		slot6:SetTrackingFXData({})
		slot0_1:DispatchBulletEvent(slot6)

		return slot6
	end, function ()
		for slot3, slot4 in ipairs(slot0_1._majorEmitterList) do
			if slot4:GetState() ~= slot4.STATE_STOP then
				return
			end
		end

		slot0_1:EnterCoolDown()
	end, slot1)
	slot0_1._majorEmitterList[#slot0_1._majorEmitterList + 1] = slot6

	return slot6
end

slot4_0.Tracking = function(slot0)
	return slot3_0.TargetWeightiest(slot0, nil, slot0:GetFilteredList())[1]
end
