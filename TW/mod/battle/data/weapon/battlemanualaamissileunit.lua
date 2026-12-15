local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleUnitEvent
slot3_0 = slot0_0.Battle.BattleTargetChoise
slot4_0 = class("BattleManualAAMissileUnit", slot0_0.Battle.BattleManualTorpedoUnit)
slot0_0.Battle.BattleManualAAMissileUnit = slot4_0
slot4_0.__name = "BattleManualAAMissileUnit"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)

	slot0._strikeMode = nil
	slot0._strikeModeData = nil
end

slot4_0.createMajorEmitter = function(slot0_1, slot1, slot2_1, slot3)
	local slot6
	slot6 = slot0_0.Battle[slot3 or slot4_0.EMITTER_NORMAL].New(function (slot0, slot1, slot2, slot3, slot4)
		local slot6, slot7
		slot6 = slot0_1:Spawn(slot0_1._emitBulletIDList[slot2_1], slot4, slot4_0.INTERNAL)

		slot6:SetOffsetPriority(slot3)
		slot6:SetShiftInfo(slot0, slot1)

		if slot0_1._tmpData.aim_type == slot1_0.WeaponAimType.AIM and slot4 ~= nil then
			slot6:SetRotateInfo(slot4:GetBeenAimedPosition(), slot0_1:GetBaseAngle(), slot2)
		else
			slot6:SetRotateInfo(nil, slot0_1:GetBaseAngle(), slot2)
		end

		slot6:setTrackingTarget(slot4)

		slot7 = {}

		for slot11, slot12 in pairs(slot0_1._strikeModeData) do
			slot7[slot11] = slot12
		end

		slot6:SetTrackingFXData(slot7)
		slot0_1:DispatchBulletEvent(slot6)

		return slot6
	end, function ()
		for slot3, slot4 in ipairs(slot0_1._majorEmitterList) do
			if slot4:GetState() ~= slot4.STATE_STOP then
				return
			end
		end

		slot0_1:DispatchEvent(slot0_0.Event.New(slot2_0.MANUAL_WEAPON_FIRE, {}))

		slot0_1._strikeModeData = nil
	end, slot1)
	slot0_1._majorEmitterList[#slot0_1._majorEmitterList + 1] = slot6

	return slot6
end

slot4_0.IsStrikeMode = function(slot0)
	return slot0._strikeMode
end

slot4_0.IsAttacking = function(slot0)
	return slot0._currentState == slot4_0.STATE_ATTACK
end

slot4_0.Update = function(slot0)
	slot0:UpdateReload()

	if slot0:IsStrikeMode() then
		slot0:MarkTarget()
	end
end

slot4_0.EnterStrikeMode = function(slot0)
	slot0._strikeMode = true
	slot0._strikeModeData = {
		fxName = slot0._preCastInfo.fx
	}

	slot0:MarkTarget()
end

slot4_0.MarkTarget = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0._strikeModeData.aimingTarget

	slot0:updateMovementInfo()

	slot2 = slot0:Tracking()

	if slot1 == slot2 then
		return
	end

	slot3 = slot0_0.Battle.BattleState.GetInstance():GetSceneMediator()

	if slot0._strikeModeData.aimingTarget and slot0._strikeModeData.aimingFX then
		slot4 = slot3:GetCharacter(slot1:GetUniqueID())

		if slot4 then
			slot4:RemoveFX(slot0._strikeModeData.aimingFX)
		end
	end

	table.clear(slot0._strikeModeData)

	if not slot2 then
		return
	end

	slot4 = slot3:GetCharacter(slot2:GetUniqueID())
	slot5 = nil

	if slot0._preCastInfo.fx and #slot0._preCastInfo.fx > 0 then
		slot5 = slot4:AddFX(slot0._preCastInfo.fx)
	end

	slot0._strikeModeData.aimingTarget = slot2
	slot0._strikeModeData.aimingFX = slot5
end

slot4_0.CancelStrikeMode = function(slot0)
	local slot2
	if slot0._strikeModeData.aimingTarget and slot0._strikeModeData.aimingFX then
		slot2 = slot0_0.Battle.BattleState.GetInstance():GetSceneMediator():GetCharacter(slot0._strikeModeData.aimingTarget:GetUniqueID())

		if slot2 then
			slot2:RemoveFX(slot0._strikeModeData.aimingFX)
		end
	end

	slot0._strikeMode = nil
	slot0._strikeModeData = nil
end

slot4_0.Tracking = function(slot0)
	return slot3_0.TargetWeightiest(slot0, nil, slot0:GetFilteredList())[1]
end

slot4_0.Fire = function(slot0)
	slot0._strikeMode = nil

	slot0_0.Battle.BattleWeaponUnit.Fire(slot0, slot0._strikeModeData.aimingTarget)

	return true
end

slot4_0.DoAttack = function(slot0, slot1, ...)
	local slot3
	if slot1 == nil or not slot1:IsAlive() or slot0:outOfFireRange(slot1) then
		slot1 = nil

		if slot0._strikeModeData.aimingTarget and slot0._strikeModeData.aimingFX then
			slot3 = slot0_0.Battle.BattleState.GetInstance():GetSceneMediator():GetCharacter(slot0._strikeModeData.aimingTarget:GetUniqueID())

			if slot3 then
				slot3:RemoveFX(slot0._strikeModeData.aimingFX)
			end
		end

		slot0._strikeModeData.aimingTarget = nil
		slot0._strikeModeData.aimingFX = nil
	end

	slot0_0.Battle.BattleWeaponUnit.DoAttack(slot0, slot1, ...)
end

slot4_0.Prepar = function(slot0)
	slot0._currentState = slot0.STATE_PRECAST

	slot0:EnterStrikeMode()
end

slot4_0.Cancel = function(slot0)
	slot0._currentState = slot0.STATE_READY

	slot0:CancelStrikeMode()
end
