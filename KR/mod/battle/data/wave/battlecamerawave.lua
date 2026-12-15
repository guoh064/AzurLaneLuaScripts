local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleCameraWave = class("BattleCameraWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleCameraWave.__name = "BattleCameraWave"
slot2_0 = slot0_0.Battle.BattleCameraWave

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.SetWaveData = function(slot0, slot1)
	slot2_0.super.SetWaveData(slot0, slot1)

	slot0._pause = slot0._param.pause
	slot0._cameraType = slot0._param.type or 0
	slot0._modelID = slot0._param.model or 900006
	slot0._duration = slot0._param.duration or 1
	slot0._zoomSize = slot0._param.zoomSize
	slot0._zoomBounce = slot0._param.zoomBounce
end

slot2_0.DoWave = function(slot0_1)
	local slot3, slot1_1
	slot2_0.super.DoWave(slot0_1)

	slot1_1 = slot0_0.Battle.BattleCameraUtil.GetInstance()

	if slot0_1._cameraType == 1 then
		slot3 = nil

		for slot7, slot8 in pairs(slot0_0.Battle.BattleDataProxy.GetInstance():GetUnitList()) do
			if slot8:GetTemplateID() == slot0_1._modelID then
				slot3 = slot8

				break
			end
		end

		slot1_1:FocusCharacter(slot3, slot0_1._duration, 0, true, not slot0_1._zoomBounce)

		if slot0_1._zoomSize then
			local slot4_1
			slot4_1 = slot0_1._duration * 0.5

			if slot0_1._zoomBounce then
				slot1_1:ZoomCamara(nil, slot1_0.CAST_CAM_OVERLOOK_SIZE, slot4_1)
				LeanTween.delayedCall(slot4_1, System.Action(function ()
					slot1_1:ZoomCamara(slot1_0.CAST_CAM_OVERLOOK_SIZE, slot0_1._zoomSize, slot4_1)
				end))
			else
				slot1_1:ZoomCamara(nil, slot0_1._zoomSize, slot0_1._duration, true)
			end
		end
	elseif slot0_1._cameraType == 0 then
		slot1_1:FocusCharacter(nil, slot0_1._duration, 0)
		slot1_1:ZoomCamara(nil, nil, slot0_1._duration)
	end

	slot1_1:BulletTime(slot1_0.SPEED_FACTOR_FOCUS_CHARACTER, nil)
	slot0_1:doPass()
end
