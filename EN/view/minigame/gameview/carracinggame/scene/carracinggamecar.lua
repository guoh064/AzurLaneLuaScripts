local slot0_0
slot0_0 = class("CarRacingGameCar")
slot0_0.State = CarRacingGameConst.CAR_CONDITION

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot0_1.id = slot2
	slot0_1.tf = slot1
	slot0_1.runningData = slot3
	slot0_1.car_arrow = slot1:Find("car_arrow")
	slot0_1.goBtn = slot0_1.car_arrow:Find("go")
	slot0_1.fixBtn = slot0_1.car_arrow:Find("fix")
	slot0_1.spineTF = slot0_1.tf:Find("spine")
	slot0_1.spineAnimUI = GetComponent(slot0_1.spineTF, "SpineAnimUI")
	slot0_1.playingAction = nil
	slot0_1.lunzi = slot0_1.tf:Find("lunzi")
	slot6 = slot0_1.tf
	slot0_1.weibu = slot6:Find("weibu")
	slot0_1._buttons = {
		slot0_1.goBtn,
		slot0_1.fixBtn
	}
	slot0_1._onClick = slot4
	slot0_1.config = CarRacingGameConst.CAR_CONFIG[slot2]
	slot0_1.speed = slot0_1.config.car_speed_normal
	slot0_1.upSpeed = slot0_1.config.car_speed_up

	for slot9, slot10 in ipairs(slot0_1._buttons) do
		onButton(nil, slot10, function ()
			if slot0_1._onClick then
				slot0_1:_onClick()
			end
		end, SFX_CONFIRM)
	end

	slot0_1.firstClickTime = 0
	slot0_1.NeedClickTime = 0
	slot0_1.state = nil
	slot0_1.lunziDis = nil
	slot0_1.stopCnt = 0

	slot0_1:SetSartPos(slot5 or slot1.anchoredPosition)
end

slot0_0.GetPosX = function(slot0)
	return slot0.tf.localPosition.x
end

slot0_0.GetPosY = function(slot0)
	return slot0.tf.localPosition.y
end

slot0_0.GetWeiBuPos = function(slot0)
	return slot0.weibu.localPosition
end

slot0_0.Prepare = function(slot0)
	slot0:SetPosition(0)

	slot0.firstClickTime = 0
	slot0.NeedClickTime = 0
	slot0.lunziDis = slot0.lunzi.localPosition.x
	slot0.stopCnt = 0

	setActive(slot0.tf, true)
end

slot0_0.SetFirstClickTime = function(slot0, slot1)
	slot0.firstClickTime = slot1
end

slot0_0.GetFirstClickTime = function(slot0)
	return slot0.firstClickTime
end

slot0_0.SetNeedClickTime = function(slot0, slot1)
	slot0.NeedClickTime = slot1
end

slot0_0.GetNeedClickTime = function(slot0)
	return slot0.NeedClickTime
end

slot0_0.AddStopCnt = function(slot0)
	slot0.stopCnt = slot0.stopCnt + 1
end

slot0_0.GetStopCnt = function(slot0)
	return slot0.stopCnt
end

slot0_0.GetLunZiDis = function(slot0)
	return slot0.lunziDis
end

slot0_0.getConfig = function(slot0, slot1)
	return slot0.config[slot1]
end

slot0_0.SetParent = function(slot0, slot1)
	setParent(slot0.tf, slot1)
end

slot0_0.SetState = function(slot0, slot1)
	slot0.state = slot1

	slot0:RefreshStateUI()
end

slot0_0.RefreshStateUI = function(slot0)
	setActive(slot0.fixBtn, slot0.state == slot0_0.State.breakdown)
	setActive(slot0.goBtn, slot0.state == slot0_0.State.speedup)
end

slot0_0.HideConditionUI = function(slot0)
	setActive(slot0.fixBtn, false)
	setActive(slot0.goBtn, false)
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0.distance = slot1

	setAnchoredPosition(slot0.tf, {
		x = slot1 + slot0.startPos.x,
		y = slot0.startPos.y
	})
end

slot0_0.SetSartPos = function(slot0, slot1)
	slot0.startPos = {
		x = slot1.x,
		y = slot1.y
	}
end

slot0_0.GetID = function(slot0)
	return slot0.id
end

slot0_0.GetState = function(slot0)
	return slot0.state
end

slot0_0.GetDistance = function(slot0)
	return slot0.distance
end

slot0_0.GetPosition = function(slot0)
	return slot0.tf.anchoredPosition
end

slot0_0.SetAction = function(slot0, slot1, slot2, slot3)
	local slot4
	slot2 = slot2 or 0
	slot3 = slot3 ~= false

	if slot0.playingAction == slot1 and slot0.playingLoop == slot3 and slot3 then
		return
	end

	slot0.playingAction = slot1
	slot0.playingLoop = slot3
	slot4 = slot0.spineAnimUI:GetAnimationState()

	if not slot4 then
		slot0.spineAnimUI:Start()

		slot4 = slot0.spineAnimUI:GetAnimationState()
	end

	slot4:SetAnimation(slot2, slot1, slot3)
end

slot0_0.GetSpeed = function(slot0)
	if slot0.state == slot0_0.State.accelerate then
		return slot0.upSpeed
	end

	if slot0.state == slot0_0.State.normal or slot0.state == slot0_0.State.speedup or slot0.state == slot0_0.State.breakdown or slot0.state == slot0_0.State.goline then
		return slot0.speed
	end

	return 0
end

slot0_0.IsGoLine = function(slot0)
	return slot0.state == slot0_0.State.goline
end

slot0_0.IsFinished = function(slot0)
	return slot0.state == slot0_0.State.finish
end

slot0_0.Clear = function(slot0)
	slot0.stopCnt = 0

	slot0:SetPosition(0)
	slot0:SetState(slot0_0.State.normal)
	setActive(slot0.tf, false)
end

slot0_0.Dispose = function(slot0)
	if slot0._disposed then
		return
	end

	slot0:Clear()

	for slot4, slot5 in ipairs(slot0._buttons) do
		removeOnButton(slot5)
	end

	slot0._buttons = {}
	slot0._onClick = nil
	slot0.runningData = nil
	slot0._disposed = true
end

return slot0_0
