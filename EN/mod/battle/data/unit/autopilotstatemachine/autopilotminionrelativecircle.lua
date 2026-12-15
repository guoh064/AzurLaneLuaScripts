local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = Vector3.up
slot2_0 = class("AutoPilotMinionRelativeCircle", slot0_0.Battle.IPilot)
slot0_0.Battle.AutoPilotMinionRelativeCircle = slot2_0
slot2_0.__name = "AutoPilotMinionRelativeCircle"

slot2_0.Ctor = function(slot0, ...)
	slot2_0.super.Ctor(slot0, ...)
end

slot2_0.SetParameter = function(slot0, slot1, slot2)
	slot2_0.super.SetParameter(slot0, slot1, slot2)

	slot0._radius = slot1.radius

	if slot1.antiClockWise == true then
		slot0.GetDirection = slot2_0._antiClockWise
	else
		slot0.GetDirection = slot2_0._clockWise
	end

	slot0._nextBuffID = slot1.buffID
end

slot2_0._clockWise = function(slot0, slot1)
	local slot2, slot3, slot5
	if slot0:IsExpired() then
		slot0:Finish()

		return Vector3.zero
	end

	slot2 = slot0._pilot:GetTarget():GetMaster()

	if not slot2:IsAlive() then
		if slot0._nextBuffID then
			slot0._pilot:GetTarget():AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0._nextBuffID))
		end

		return Vector3.zero
	end

	slot3 = slot2:GetPosition()

	if slot0._radius < (slot1 - slot3).magnitude then
		return (slot3 - slot1).normalized
	else
		slot5 = (slot3 - slot1).normalized

		return Vector3(-slot5.z, 0, slot5.x)
	end
end

slot2_0._antiClockWise = function(slot0, slot1)
	local slot2, slot3, slot5
	if slot0._duration > 0 and slot0._duration < pg.TimeMgr.GetInstance():GetCombatTime() - slot0._startTime then
		slot0:Finish()

		return Vector3.zero
	end

	slot2 = slot0._pilot:GetTarget():GetMaster()

	if not slot2:IsAlive() then
		if slot0._nextBuffID then
			slot0._pilot:GetTarget():AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0._nextBuffID))
		end

		return Vector3.zero
	end

	slot3 = slot2:GetPosition()

	if slot0._radius < (slot1 - slot3).magnitude then
		return (slot3 - slot1).normalized
	else
		slot5 = (slot3 - slot1).normalized

		return Vector3(slot5.z, 0, -slot5.x)
	end
end
