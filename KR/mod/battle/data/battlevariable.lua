local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleVariable = slot0.Battle.BattleVariable or {}
slot1_0 = slot0.Battle.BattleVariable
slot2_0 = slot0.Battle.BattleConfig

slot1_0.Init = function(slot0)
	local slot1, slot2
	slot1_0.speedRatioByIFF = {
		[0] = 1,
		1,
		[-1.0] = 1
	}
	slot1_0.focusExemptList = {}
	slot1_0.MapSpeedRatio = 1
	slot1_0.MapSpeedFacotrList = {}
	slot1_0.IFFFactorList = {}

	for slot4, slot5 in pairs(slot1_0.speedRatioByIFF) do
		slot1_0.IFFFactorList[slot4] = {}
	end

	slot1_0._lastCameraPos = nil
	slot1 = pg.UIMgr.GetInstance():GetMainCamera()

	if not slot0 then
		setActive(slot1, true)
	end

	slot1_0._camera = slot1:GetComponent(typeof(Camera))
	slot1_0._cameraTF = slot1_0._camera.transform
	slot1_0._uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
	slot2 = math.deg2Rad * slot1_0._cameraTF.localEulerAngles.x
	slot1_0._camera_radian_x_sin = math.sin(slot2)
	slot1_0._camera_radian_x_cos = math.cos(slot2)
	slot1_0._camera_radian_x_tan = slot1_0._camera_radian_x_sin / slot1_0._camera_radian_x_cos
	slot1_0.CameraNormalHeight = slot1_0._camera_radian_x_cos * slot2_0.CAMERA_SIZE + slot2_0.CAMERA_BASE_HEIGH
	slot1_0.CameraFocusHeight = slot1_0._camera_radian_x_cos * slot2_0.CAST_CAM_ZOOM_SIZE + slot2_0.CAMERA_BASE_HEIGH
end

slot1_0.Clear = function()
	slot1_0.speedRatioByIFF = nil
	slot1_0.focusExemptList = nil
	slot1_0.MapSpeedRatio = nil
	slot1_0.MapSpeedFacotrList = nil
	slot1_0.IFFFactorList = nil
	slot1_0._lastCameraPos = nil
	slot1_0._camera = nil
	slot1_0._cameraTF = nil
	slot1_0._uiCamera = nil
	slot1_0._camera_radian_x_sin = nil
	slot1_0._camera_radian_x_cos = nil
	slot1_0._camera_radian_x_tan = nil
	slot1_0.CameraNormalHeight = nil
	slot1_0.CameraFocusHeight = nil
end

slot3_0 = 0
slot4_0 = 0
slot5_0 = 0
slot6_0 = 0
slot7_0 = 0
slot8_0 = 0

slot1_0.UpdateCameraPositionArgs = function()
	local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot0 = slot1_0._cameraTF.position
	slot1 = CameraMgr.instance:GetCameraOrthographicSize(slot1_0._camera)

	if slot1_0._lastCameraPos == slot0 and slot1_0._lastCameraSize == slot1 then
		return
	else
		slot1_0._lastCameraPos = slot0
		slot1_0._lastCameraSize = slot1
	end

	slot2 = pg.CameraFixMgr.GetInstance()
	slot3 = slot1_0._camera:ScreenToWorldPoint(slot2.leftBottomVector)
	slot4 = slot1_0._camera:ScreenToWorldPoint(slot2.rightTopVector)
	slot5 = slot1_0._uiCamera:ScreenToWorldPoint(slot2.leftBottomVector)
	slot6 = slot1_0._uiCamera:ScreenToWorldPoint(slot2.rightTopVector)
	slot3_0 = slot3.x
	slot4_0 = slot5.x
	slot5_0 = (slot6.x - slot5.x) / (slot4.x - slot3.x)
	slot7 = slot3.y * 0.866 + slot3.z * 0.5
	slot6_0 = slot7
	slot7_0 = slot5.y
	slot8_0 = (slot6.y - slot5.y) / (slot4.y * 0.866 + slot4.z * 0.5 - slot7)
end

slot1_0.CameraPosToUICamera = function(slot0)
	slot1_0.CameraPosToUICameraByRef(slot0)

	return slot0
end

slot1_0.CameraPosToUICameraByRef = function(slot0)
	slot0.x = (slot0.x - slot3_0) * slot5_0 + slot4_0
	slot0.y = (slot0.y * 0.866 + slot0.z * 0.5 - slot6_0) * slot8_0 + slot7_0
	slot0.z = 0
end

slot1_0.UIPosToScenePos = function(slot0, slot1)
	local slot2, slot7, slot9, slot10
	slot2 = pg.CameraFixMgr.GetInstance()
	slot7 = slot1_0._uiCamera:ScreenToWorldPoint(Vector2(slot2:GetCurrentWidth() / 1920 * slot0.x, slot2:GetCurrentHeight() / 1080 * slot0.y))
	slot9 = (slot7.y - slot7_0) / slot8_0 + slot6_0
	slot10 = math.tan(30 * Mathf.Deg2Rad)

	slot1:Set((slot7.x - slot4_0) / slot5_0 + slot3_0, 0, slot9 / slot10 + slot9 * slot10 * 0.5)
end

slot1_0.AppendMapFactor = function(slot0, slot1)
	if slot1_0.MapSpeedFacotrList[slot0] ~= nil then
		slot1_0.RemoveMapFactor(slot0)
	end

	slot1_0.MapSpeedRatio = slot1_0.MapSpeedRatio * slot1
	slot1_0.MapSpeedFacotrList[slot0] = slot1
end

slot1_0.RemoveMapFactor = function(slot0)
	local slot1
	slot1 = slot1_0.MapSpeedFacotrList[slot0]

	if slot1 ~= nil then
		slot1_0.MapSpeedRatio = slot1_0.MapSpeedRatio / slot1
		slot1_0.MapSpeedFacotrList[slot0] = nil
	end
end

slot1_0.AppendIFFFactor = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1_0.IFFFactorList[slot0]

	if slot3[slot1] ~= nil then
		slot1_0.RemoveIFFFactor(slot0, slot1)
	end

	slot1_0.speedRatioByIFF[slot0] = slot1_0.speedRatioByIFF[slot0] * slot2
	slot3[slot1] = slot2
	slot1_0.focusExemptList = {}
end

slot1_0.RemoveIFFFactor = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1_0.IFFFactorList[slot0]
	slot3 = slot2[slot1]

	if slot3 ~= nil then
		slot1_0.speedRatioByIFF[slot0] = slot1_0.speedRatioByIFF[slot0] / slot3
		slot2[slot1] = nil
		slot1_0.focusExemptList = {}
	end
end

slot1_0.GetSpeedRatio = function(slot0, slot1)
	return slot1_0.focusExemptList[slot0] or slot1_0.speedRatioByIFF[slot1]
end

slot1_0.AddExempt = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot1_0.IFFFactorList[slot1][slot2]

	if slot4 ~= nil then
		slot1_0.focusExemptList[slot0] = slot1_0.speedRatioByIFF[slot1] / slot4
	end
end
