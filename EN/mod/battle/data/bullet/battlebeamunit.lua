local slot0, slot1_0, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleDataFunction
slot2_0 = slot0.Battle.BattleVariable
slot3_0 = slot0.Battle.BattleConfig
slot0.Battle.BattleBeamUnit = class("BattleBeamUnit")
slot0.Battle.BattleBeamUnit.__name = "BattleBeamUnit"
slot4_0 = slot0.Battle.BattleBeamUnit
slot4_0.BEAM_STATE_READY = "ready"
slot4_0.BEAM_STATE_ATTACK = "attack"
slot4_0.BEAM_STATE_FINISH = "finish"

slot4_0.Ctor = function(slot0, slot1, slot2)
	slot0._bulletID = slot1
	slot0._beamInfoID = slot2
	slot0._cldList = {}
	slot0._beamState = slot4_0.BEAM_STATE_READY
end

slot4_0.IsBeamActive = function(slot0)
	return slot0._aoe:GetActiveFlag()
end

slot4_0.ClearBeam = function(slot0)
	slot0._beamState = slot4_0.BEAM_STATE_FINISH
	slot0._aoe = nil
	slot0._cldList = {}
	slot0._nextDamageTime = nil
end

slot4_0.SetAoeData = function(slot0, slot1)
	local slot2
	slot0._aoe = slot1
	slot0._beamTemp = slot1_0.GetBarrageTmpDataFromID(slot0._beamInfoID)
	slot0._bulletTemp = slot1_0.GetBulletTmpDataFromID(slot0._bulletID)
	slot0._angle = slot0._beamTemp.angle

	slot0._aoe:SetAngle(slot0._angle + slot0._aimAngle)

	slot2 = slot0._bulletTemp.extra_param.diveFilter

	if slot2 then
		slot0._aoe:SetDiveFilter(slot2)
	end
end

slot4_0.SetAimAngle = function(slot0, slot1)
	slot0._aimAngle = slot1 or 0
end

slot4_0.SetAimPosition = function(slot0, slot1, slot2, slot3)
	if slot3 == slot3_0.FOE_CODE then
		slot0._aimAngle = math.rad2Deg * math.atan2(slot2.z - slot1.z, slot2.x - slot1.x)
	elseif slot3 == slot3_0.FRIENDLY_CODE then
		slot0._aimAngle = math.rad2Deg * math.atan2(slot1.z - slot2.z, slot1.x - slot2.x)
	end
end

slot4_0.getAngleRatio = function(slot0)
	return slot2_0.GetSpeedRatio(slot0._aoe:GetTimeRationExemptKey(), slot0._aoe:GetIFF())
end

slot4_0.GetAoeData = function(slot0)
	return slot0._aoe
end

slot4_0.UpdateBeamPos = function(slot0, slot1)
	slot0._aoe:SetPosition(Vector3(slot1.x + slot0._beamTemp.offset_x, 0, slot1.z + slot0._beamTemp.offset_z))
end

slot4_0.UpdateBeamAngle = function(slot0)
	slot0._angle = slot0._angle + slot0._beamTemp.delta_angle * slot0:getAngleRatio()

	slot0._aoe:SetAngle(slot0._angle + slot0._aimAngle)
end

slot4_0.AddCldUnit = function(slot0, slot1)
	slot0._cldList[slot1:GetUniqueID()] = slot1
end

slot4_0.RemoveCldUnit = function(slot0, slot1)
	slot0._cldList[slot1:GetUniqueID()] = nil
end

slot4_0.ChangeBeamState = function(slot0, slot1)
	slot0._beamState = slot1
end

slot4_0.GetBeamState = function(slot0)
	return slot0._beamState
end

slot4_0.GetCldUnitList = function(slot0)
	return slot0._cldList
end

slot4_0.BeginFocus = function(slot0)
	slot0._nextDamageTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._beamTemp.senior_delay
end

slot4_0.DealDamage = function(slot0)
	slot0._nextDamageTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._beamTemp.delta_delay
end

slot4_0.CanDealDamage = function(slot0)
	return slot0._nextDamageTime < pg.TimeMgr.GetInstance():GetCombatTime()
end

slot4_0.GetFXID = function(slot0)
	return slot0._bulletTemp.hit_fx
end

slot4_0.GetSFXID = function(slot0)
	return slot0._bulletTemp.hit_sfx
end

slot4_0.GetBulletID = function(slot0)
	return slot0._bulletID
end

slot4_0.GetBeamInfoID = function(slot0)
	return slot0._beamInfoID
end

slot4_0.GetBeamExtraParam = function(slot0)
	return slot0._bulletTemp.extra_param
end
