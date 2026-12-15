local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = Vector3.up
slot2_0 = class("AutoPilotHiveRelativeCircle", slot0.Battle.IPilot)
slot0.Battle.AutoPilotHiveRelativeCircle = slot2_0
slot2_0.__name = "AutoPilotHiveRelativeCircle"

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
end

slot2_0._clockWise = function(slot0, slot1)
	local slot2, slot3
	if slot0:IsExpired() then
		slot0:Finish()

		return Vector3.zero
	end

	slot2 = slot0._pilot:GetHiveUnit()

	if not slot2:IsAlive() then
		slot0._pilot:OnHiveUnitDead()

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
	local slot2, slot3
	if slot0._duration > 0 and slot0._duration < pg.TimeMgr.GetInstance():GetCombatTime() - slot0._startTime then
		slot0:Finish()

		return Vector3.zero
	end

	slot2 = slot0._pilot:GetHiveUnit()

	if not slot2:IsAlive() then
		slot0._pilot:OnHiveUnitDead()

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
