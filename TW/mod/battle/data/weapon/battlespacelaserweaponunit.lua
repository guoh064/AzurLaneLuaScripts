local slot2, slot3, slot0_0, slot1_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3 = slot0_0.Battle.BattleFormulas
slot4_0 = slot0_0.Battle.BattleDataFunction
slot5_0 = class("BattleSpaceLaserWeaponUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleSpaceLaserWeaponUnit = slot5_0
slot5_0.__name = "BattleSpaceLaserWeaponUnit"

slot5_0.createMajorEmitter = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6 = slot0:CreateEmitter(slot3, slot1, slot2)
	slot0._majorEmitterList[#slot0._majorEmitterList + 1] = slot6

	return slot6
end

slot5_0.CreateEmitter = function(slot0_1, slot1, slot2, slot3_1)
	local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot4_1, slot5_1, slot6_1 = nil
	slot7_1 = 0

	slot8_1 = function(slot0, slot1, slot2, slot3, slot4)
		local slot6, slot7, slot11
		if slot0_1._currentState == slot0_1.STATE_DISABLE then
			return
		end

		slot6 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot3_1], slot4, slot5_0.INTERNAL)
		slot7_1 = slot7_1 + 1
		slot4 = slot0_1._tmpData.aim_type == slot1_0.WeaponAimType.AIM and slot4 or nil

		slot6:SetOffsetPriority(slot3)
		slot6:SetShiftInfo(slot0, slot1)
		slot6:setTrackingTarget(slot4)
		slot6:SetYAngle(slot5_1)
		slot6:SetLifeTime(slot6:GetTemplate().extra_param.attack_time)
		slot6:RegisterLifeEndCB(function ()
			slot7_1 = slot7_1 - 1

			if slot7_1 > 0 then
				return
			end

			if slot0_1._currentState == slot0_1.STATE_DISABLE then
				return
			end

			for slot3, slot4 in ipairs(slot0_1._majorEmitterList) do
				if slot4:GetState() ~= slot4.STATE_STOP then
					return
				end
			end

			slot0_1:EnterCoolDown()
		end)

		slot7 = slot6_1
		slot7 = slot7 or slot4 and pg.Tool.FilterY(slot4:GetCLDZCenterPosition())

		slot6:SetRotateInfo(slot7, slot0_1:GetBaseAngle(), slot2)

		slot11 = slot4_1

		slot0_1:DispatchBulletEvent(slot6, slot11 or slot7)

		return slot6
	end

	return slot0_0.Battle[slot1 or slot5_0.EMITTER_NORMAL].New(function (slot0_2, slot1_2, slot2_2, slot3_2, slot4_2)
		local slot5, slot6, slot8, slot9, slot7_2
		if slot0_1._currentState == slot0_1.STATE_DISABLE then
			return
		end

		slot5 = slot0_1._emitBulletIDList[slot3_1]
		slot6 = slot4_0.GetBulletTmpDataFromID(slot5).extra_param.aim_time

		if not slot6 or slot6 <= 0 then
			slot8_1(slot0_2, slot1_2, slot2_2, slot3_2, slot4_2)

			return
		end

		slot7_2 = slot0_1:Spawn(slot5, slot4_2, slot5_0.INTERNAL)
		slot7_1 = slot7_1 + 1
		slot4_2 = slot0_1._tmpData.aim_type == slot1_0.WeaponAimType.AIM and slot4_2 or nil

		slot7_2:setTrackingTarget(slot4_2)
		slot7_2:SetOffsetPriority(slot3_2)
		slot7_2:SetShiftInfo(slot0_2, slot1_2)
		slot7_2:SetLifeTime(slot7_2:GetTemplate().extra_param.aim_time)
		slot7_2:SetAlert(true)
		slot7_2:RegisterLifeEndCB(function ()
			slot7_1 = slot7_1 - 1
			slot4_1 = pg.Tool.FilterY(slot7_2:GetPosition() - Vector3(slot0_2, 0, slot1_2))
			slot5_1 = slot7_2:GetYAngle()
			slot6_1 = slot7_2:GetRotateInfo()

			slot8_1(slot0_2, slot1_2, slot2_2, slot3_2, slot4_2)
		end)

		slot9 = slot7_2
		slot8 = slot7_2.GetTemplate(slot9).alert_fx

		if slot8 then
			slot9 = #slot8

			if slot9 > 0 then
				slot9 = slot7_2.SetModleID

				slot9(slot7_2, slot8)
			end
		end

		slot9 = slot4_2 and pg.Tool.FilterY(slot4_2:GetCLDZCenterPosition())

		slot7_2:SetRotateInfo(slot9, slot0_1:GetBaseAngle(), slot2_2)
		slot0_1:DispatchBulletEvent(slot7_2, slot9)

		return slot7_2
	end, function ()
	end, slot2)
end

slot5_0.SingleFire = function(slot0, slot1, slot2, slot3, slot4)
	assert(false, "Not Support only fire for BattleSpaceLaserWeapon")
end
