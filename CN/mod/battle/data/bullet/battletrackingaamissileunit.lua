local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = Vector3.up
slot2_0 = slot0_0.Battle.BattleTargetChoise
slot3_0 = class("BattleTrackingAAMissileUnit", slot0_0.Battle.BattleBulletUnit)
slot3_0.__name = "BattleTrackingAAMissileUnit"
slot0_0.Battle.BattleTrackingAAMissileUnit = slot3_0

slot3_0.doAccelerate = function(slot0, slot1)
	local slot2, slot3
	slot2, slot3 = slot0:GetAcceleration(slot1)

	if slot2 == 0 and slot3 == 0 then
		return
	end

	if slot2 < 0 and slot0._speedLength + slot2 < 0 then
		slot0:reverseAcceleration()
	end

	slot0._speed:Set(slot0._speed.x + slot0._speedNormal.x * slot2 + slot0._speedCross.x * slot3, slot0._speed.y + slot0._speedNormal.y * slot2 + slot0._speedCross.y * slot3, slot0._speed.z + slot0._speedNormal.z * slot2 + slot0._speedCross.z * slot3)

	slot0._speedLength = slot0._speed:Magnitude()

	if slot0._speedLength ~= 0 then
		slot0._speedNormal:Copy(slot0._speed)
		slot0._speedNormal:Div(slot0._speedLength)
	end

	slot0._speedCross:Copy(slot0._speedNormal)
	slot0._speedCross:Cross2(slot1_0)
end

slot3_0.doTrack = function(slot0)
	local slot1, slot2, slot3, slot4, slot7, slot8, slot9
	if slot0:getTrackingTarget() == nil then
		slot2 = slot2_0.TargetWeightiest(slot0, nil, slot0:GetFilteredList())[1]

		if slot2 ~= nil then
			slot0:setTrackingTarget(slot2)
		end
	end

	slot1 = slot0:getTrackingTarget()

	if slot1 == nil or slot1 == -1 then
		return
	elseif not slot1:IsAlive() then
		slot0:CleanAimMark()
		slot0:setTrackingTarget(-1)

		return
	end

	slot2 = slot1:GetBeenAimedPosition()

	if not slot2 then
		return
	end

	slot3 = slot2 - slot0:GetPosition()

	slot3:SetNormalize()

	slot4 = Vector3.Normalize(slot0._speed)
	slot7 = slot0:GetSpeedRatio()
	slot8 = Vector3.Dot(slot4, slot3)
	slot9 = slot4.z * slot3.x - slot4.x * slot3.z

	slot0._speed:Set(slot0._speed.x * slot8 + slot0._speed.z * slot9, 0, slot0._speed.z * slot8 - slot0._speed.x * slot9)
end

slot3_0.doNothing = function(slot0)
	if slot0._gravity ~= 0 then
		slot0._verticalSpeed = slot0._verticalSpeed + slot0._gravity * slot0:GetSpeedRatio()
	end
end

slot3_0.GetFilteredList = function(slot0)
	return slot0:FilterAngle(slot0:FilterRange(slot2_0.TargetAllHarm(slot0)))
end

slot3_0.FilterRange = function(slot0, slot1)
	if not slot0._trackDist then
		return slot1
	end

	for slot5 = #slot1, 1, -1 do
		if slot0:IsOutOfRange(slot1[slot5]) then
			table.remove(slot1, slot5)
		end
	end

	return slot1
end

slot3_0.IsOutOfRange = function(slot0, slot1)
	if not slot0._trackDist then
		return true
	end

	return slot0._trackDist < slot0:GetDistance(slot1)
end

slot3_0.FilterAngle = function(slot0, slot1)
	if not slot0._trackAngle or slot0._trackAngle >= 360 then
		return slot1
	end

	for slot5 = #slot1, 1, -1 do
		if slot0:IsOutOfAngle(slot1[slot5]) then
			table.remove(slot1, slot5)
		end
	end

	return slot1
end

slot3_0.IsOutOfAngle = function(slot0, slot1)
	local slot7
	if not slot0._trackAngle or slot0._trackAngle >= 360 then
		return false
	end

	slot4 = slot1:GetPosition() - slot0:GetPosition()
	slot7 = math.acos(Vector3.Dot(slot4, slot0._speedNormal) / slot4:Magnitude())

	return slot0._trackRadian < slot7 or slot7 < -slot0._trackRadian
end

slot3_0.SetTrackingFXData = function(slot0, slot1)
	slot0._trackingFXData = slot1
end

slot3_0.InitSpeed = function(slot0_1, slot1)
	local slot3, slot4, slot2_1
	if slot0_1._yAngle == nil then
		if slot0_1._targetPos ~= nil then
			slot0_1._yAngle = slot1 + slot0_1._barrageAngle
		else
			slot0_1._yAngle = slot0_1._baseAngle + slot0_1._barrageAngle
		end
	end

	slot0_1:calcSpeed()

	slot2_1 = {}

	slot3 = function(slot0, slot1)
		local slot2
		for slot5, slot6 in ipairs(slot2_1) do
			slot6(slot0, slot1)
		end

		slot2 = slot0_1:getTrackingTarget()

		if slot2 and slot2 ~= -1 and not slot0_1._trackingFXData.aimingFX and slot0_1._trackingFXData.fxName and slot0_1._trackingFXData.fxName ~= "" then
			slot0_1._trackingFXData.aimingFX = slot0_0.Battle.BattleState.GetInstance():GetSceneMediator():GetCharacter(slot2:GetUniqueID()):AddFX(slot0_1._trackingFXData.fxName)
		end
	end

	if slot0_1:IsTracker() then
		slot4 = slot0_1._accTable.tracker
		slot0_1._trackAngle = 360
		slot0_1._trackDist = slot4.range

		if slot4.angular then
			slot0_1._trackRadian = math.deg2Rad * slot0_1._trackAngle * 0.5
		end

		table.insert(slot2_1, slot0_1.doTrack)
	end

	if slot0_1:HasAcceleration() then
		slot0_1._speedLength = slot0_1._speed:Magnitude()
		slot0_1._speedNormal = slot0_1._speed / slot0_1._speedLength
		slot0_1._speedCross = Vector3.Cross(slot0_1._speedNormal, slot1_0)

		table.insert(slot2_1, function (slot0, ...)
			slot0_1._speedLength = slot0_1._speed:Magnitude()
			slot0_1._speedNormal = slot0_1._speed / slot0_1._speedLength
			slot0_1._speedCross = Vector3.Cross(slot0_1._speedNormal, slot1_0)

			slot0_1.doAccelerate(slot0, ...)
		end)
	end

	if #slot2_1 == 0 then
		table.insert(slot2_1, slot0_1.doNothing)
	end

	slot0_1.updateSpeed = slot3
end

slot3_0.CleanAimMark = function(slot0)
	local slot1, slot3
	slot1 = slot0:getTrackingTarget()

	if slot1 and slot1 ~= -1 and slot0._trackingFXData.aimingFX then
		slot3 = slot0_0.Battle.BattleState.GetInstance():GetSceneMediator():GetCharacter(slot1:GetUniqueID())

		if slot3 then
			slot3:RemoveFX(slot0._trackingFXData.aimingFX)
		end

		slot0._trackingFXData.aimingFX = nil
	end
end

slot3_0.OutRange = function(slot0, ...)
	slot0:CleanAimMark()
	slot3_0.super.OutRange(slot0, ...)
end
