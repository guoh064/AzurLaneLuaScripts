local slot0, slot3, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConfig
slot2_0 = slot0.Battle.BattleVariable
slot0.Battle.BattleCameraFocusChar = class("BattleCameraFocusChar")
slot0.Battle.BattleCameraFocusChar.__name = "BattleCameraFocusChar"
slot3 = slot0.Battle.BattleCameraFocusChar

slot3.Ctor = function(slot0)
	slot0._point = Vector3.zero
end

slot3.SetUnit = function(slot0, slot1)
	slot0._unit = slot1
end

slot3.GetCameraPos = function(slot0)
	local slot1
	slot1 = slot0._unit:GetPosition()

	slot0._point:Set(slot1.x, slot1.y, slot1.z)

	slot0._point.y = slot0._point.y + slot2_0.CameraFocusHeight
	slot0._point.z = slot0._point.z - slot0._point.y / slot2_0._camera_radian_x_tan

	if slot0._unit:GetIFF() == slot1_0.FOE_CODE then
		slot0._point.x = slot0._point.x + 7
	else
		slot0._point.x = slot0._point.x - 7
	end

	return slot0._point
end

slot3.Dispose = function(slot0)
	slot0._unit = nil
end
