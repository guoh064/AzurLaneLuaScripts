local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("AutoPilotStay", slot0.Battle.IPilot)
slot0.Battle.AutoPilotStay = slot1_0
slot1_0.__name = "AutoPilotStay"

slot1_0.Ctor = function(slot0, ...)
	slot1_0.super.Ctor(slot0, ...)
end

slot1_0.GetDirection = function(slot0)
	if slot0:IsExpired() then
		slot0:Finish()
	end

	return Vector3.zero
end
