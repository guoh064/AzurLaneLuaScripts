local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("CarRacingGameCameraMgr")
slot1_0, slot2_0 = nil
slot3_0 = 1

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._tf = slot1:Find("sceneContainer")
	slot0._data = slot2
	slot0._event = slot3
	slot0.content_width = slot2:GetRoadLen() + slot2:GetRoadList()[1]:GetRoadPos().x + CarRacingGameConst.CAMERA_PIANYI_WIDTH
end

slot0.Prepare = function(slot0_1)
	local slot1, slot2, slot4, slot5
	slot1 = pg.UIMgr.GetInstance().uiCamera.transform
	slot1 = slot1:Find("Canvas")
	slot2 = slot1:GetComponent(typeof(RectTransform)).rect.width / 2
	slot4 = math.max(CarRacingGameConst.NORMAL_WIDTH - slot2, 0)
	slot1_0 = {
		slot2 - slot0_1.content_width,
		slot4
	}
	slot2_0 = {
		0,
		0
	}
	slot0_1.listener = GetOrAddComponent(slot0_1._tf, typeof(EventTriggerListener))
	slot0_1.velocityXSmoothing = Vector2(0, 0)
	slot0_1.offsetPosition = slot0_1._tf.anchoredPosition
	slot0_1.viewportWidth = slot2 * 2
	slot0_1._wasAuto = false
	slot0_1._autoTransitionStart = nil
	slot0_1._autoTransitionElapsed = 0
	slot0_1._followScreenX = nil
	slot5 = slot0_1.listener

	slot5:AddBeginDragFunc(function (slot0, slot1)
		if PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1 then
			return
		end

		slot0_1.prevPosition = slot1.position
		slot0_1.scenePosition = slot0_1._tf.anchoredPosition
		slot0_1.velocityXSmoothing = Vector2(0, 0)
		slot0_1.offsetPosition = slot0_1._tf.anchoredPosition
	end)

	slot5 = slot0_1.listener

	slot5:AddDragFunc(function (slot0, slot1)
		if PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1 then
			return
		end

		slot0_1.offsetPosition.x = slot1.position.x - slot0_1.prevPosition.x + slot0_1.scenePosition.x
		slot0_1.offsetPosition.y = slot1.position.y - slot0_1.prevPosition.y + slot0_1.scenePosition.y
		slot0_1.offsetPosition.x = slot1_0[2] < slot0_1.offsetPosition.x and slot1_0[2] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.x = slot0_1.offsetPosition.x < slot1_0[1] and slot1_0[1] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.y = slot2_0[2] < slot0_1.offsetPosition.y and slot2_0[2] or slot0_1.offsetPosition.y
		slot0_1.offsetPosition.y = slot0_1.offsetPosition.y < slot2_0[1] and slot2_0[1] or slot0_1.offsetPosition.y
	end)
end

slot0.Step = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11
	slot1 = PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1
	slot2 = slot1 and not slot0._wasAuto
	slot3 = slot0._tf.anchoredPosition

	if slot1 then
		slot6 = slot0._data:GetCarPosx(slot0._data:GetFarCar())
		slot7 = slot0._data:GetCarPosx(slot0._data:GetNearCar())
		slot9 = math.max(0, math.min(CarRacingGameConst.CAMERA_AUTO_MAX_DISTANCE, slot0.viewportWidth - CarRacingGameConst.CAMERA_AUTO_EDGE_PADDING * 2))
		slot10 = slot0.viewportWidth * (CarRacingGameConst.CAMERA_AUTO_FOCUS_RATIO - 0.5)
		slot11 = nil

		if slot9 >= slot6 - slot7 then
			slot0._followScreenX = nil
			slot11 = slot10 - (slot7 + slot6) / 2
		else
			if slot2 then
				slot0._followScreenX = slot10 - slot9 / 2
			elseif not slot0._followScreenX then
				slot0._followScreenX = slot7 + slot3.x
			end

			slot11 = slot0._followScreenX - slot7
		end

		slot0.offsetPosition = Vector2(math.clamp(slot11, slot1_0[1], slot1_0[2]), 0)
	else
		slot0._autoTransitionStart = nil
		slot0._followScreenX = nil

		if slot0._wasAuto then
			slot0.offsetPosition = Vector2(slot3.x, slot3.y)
			slot0.velocityXSmoothing = Vector2(0, 0)
		end

		slot0.offsetPosition.x = math.clamp(slot0.offsetPosition.x, slot1_0[1], slot1_0[2])
		slot0.offsetPosition.y = math.clamp(slot0.offsetPosition.y, slot2_0[1], slot2_0[2])
	end

	slot0._wasAuto = slot1

	if slot2 then
		slot0.velocityXSmoothing = Vector2(0, 0)
		slot0._autoTransitionStart = Vector2(slot3.x, slot3.y)
		slot0._autoTransitionElapsed = 0
	end

	if slot0._autoTransitionStart then
		slot0._autoTransitionElapsed = math.min(slot0._autoTransitionElapsed + Time.deltaTime, slot3_0)
		slot4 = slot0._autoTransitionElapsed / slot3_0
		slot5 = slot4 * slot4 * (3 - 2 * slot4)
		slot6 = slot0._autoTransitionStart
		slot0._tf.anchoredPosition = Vector2(math.clamp(slot6.x + (slot0.offsetPosition.x - slot6.x) * slot5, slot1_0[1], slot1_0[2]), math.clamp(slot6.y + (slot0.offsetPosition.y - slot6.y) * slot5, slot2_0[1], slot2_0[2]))

		if slot4 >= 1 then
			slot0._autoTransitionStart = nil
		end

		return
	end

	slot4 = nil
	slot4, slot0.velocityXSmoothing = Vector2.SmoothDamp(slot3, slot0.offsetPosition, slot0.velocityXSmoothing, CarRacingGameConst.CAMERA_SMOOTH_TIME)
	slot4.x = math.clamp(slot4.x, slot1_0[1], slot1_0[2])
	slot4.y = math.clamp(slot4.y, slot2_0[1], slot2_0[2])
	slot0._tf.anchoredPosition = slot4
end

return slot0
