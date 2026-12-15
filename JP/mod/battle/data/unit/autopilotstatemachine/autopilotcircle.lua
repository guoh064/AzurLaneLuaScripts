local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = Vector3.up
slot2_0 = class("AutoPilotCircle", slot0.Battle.IPilot)
slot0.Battle.AutoPilotCircle = slot2_0
slot2_0.__name = "AutoPilotCircle"

slot2_0.Ctor = function(slot0, ...)
	slot2_0.super.Ctor(slot0, ...)
end

slot2_0.SetParameter = function(slot0, slot1, slot2)
	slot2_0.super.SetParameter(slot0, slot1, slot2)

	slot0._referencePoint = Vector3(slot1.x, 0, slot1.z)
	slot0._radius = slot1.radius

	if slot1.antiClockWise == true then
		slot0.GetDirection = slot2_0._antiClockWise
	else
		slot0.GetDirection = slot2_0._clockWise
	end
end

slot2_0._clockWise = function(slot0, slot1)
	if slot0:IsExpired() then
		slot0:Finish()

		return Vector3.zero
	end

	if slot0._radius < (slot1 - slot0._referencePoint).magnitude then
		return (slot0._referencePoint - slot1).normalized
	else
		slot3 = (slot0._referencePoint - slot1).normalized

		return Vector3(-slot3.z, 0, slot3.x)
	end
end

slot2_0._antiClockWise = function(slot0, slot1)
	if slot0._duration > 0 and slot0._duration < pg.TimeMgr.GetInstance():GetCombatTime() - slot0._startTime then
		slot0:Finish()

		return Vector3.zero
	end

	if slot0._radius < (slot1 - slot0._referencePoint).magnitude then
		return (slot0._referencePoint - slot1).normalized
	else
		slot3 = (slot0._referencePoint - slot1).normalized

		return Vector3(slot3.z, 0, -slot3.x)
	end
end
