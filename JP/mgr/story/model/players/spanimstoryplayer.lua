local slot0_0
slot0_0 = class("SpAnimStoryPlayer", import(".StoryPlayer"))

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	setActive(slot0.spAnimPanel, true)

	slot4 = pg.NewStoryMgr.GetInstance().skipBtn
	slot5 = pg.NewStoryMgr.GetInstance().autoBtn
	slot6 = pg.NewStoryMgr.GetInstance().recordBtn
	slot0.hideBtns = {}

	if isActive(slot4) and slot1:ShouldHideSkipBtn() then
		setActive(slot4, false)
		table.insert(slot0.hideBtns, slot4)
	end

	if isActive(slot5) then
		setActive(slot5, false)
		table.insert(slot0.hideBtns, slot5)
	end

	if isActive(slot6) then
		setActive(slot6, false)
		table.insert(slot0.hideBtns, slot6)
	end

	slot3()
end

slot0_0.OnEnter = function(slot0_1, slot1_1, slot2, slot3)
	seriesAsync({
		function (slot0)
			slot0_1:GetSpine(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:PlaySpAnim(slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.GetSpine = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot1:GetSpineName()
	slot0_1.spineChar = SpineAnimChar.New()
	slot4 = slot0_1.spineChar

	slot4:SetPaint(slot3)

	slot4 = slot0_1.spineChar

	slot4:Load(true, function (slot0)
		slot0:SetParent(slot0_1.spAnimPanel)
		slot0:SetLocalPosition(Vector3(0, 0, 0))
		slot2_1()
	end)

	slot0_1.prefab = slot3
end

slot0_0.PlaySpAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1.spineChar:SetActionCallBack(nil)

	if slot1:HasStopTime() then
		slot0_1:DelayCall(slot1:GetStopTime(), slot2_1)
	else
		slot3 = slot0_1.spineChar

		slot3:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot0_1.spineChar:SetActionCallBack(nil)
				slot2_1()
			end
		end)
	end

	slot0_1.spineChar:SetAction(slot1:GetActionName(), 0)

	if slot1:ShouldAdjustSpeed() then
		slot0_1:AdjustSpeed(slot1:GetSpeed())
	end
end

slot0_0.AdjustSpeed = function(slot0, slot1)
	slot2 = slot0:GetAnimationState()
	slot2.TimeScale = slot2.TimeScale * slot1
end

slot0_0.GetAnimationState = function(slot0)
	return slot0.spineChar:GetSkeletonGraphic().AnimationState
end

slot0_0.ReturnSpine = function(slot0)
	if slot0.spineChar == nil or slot0.prefab == nil then
		return
	end

	slot0:GetAnimationState().TimeScale = 1

	slot0.spineChar:Dispose()

	slot0.spineChar = nil
	slot0.prefab = nil
end

slot0_0.ClearSp = function(slot0)
	slot0:ReturnSpine()

	slot1 = pairs
	slot2 = slot0.hideBtns or {}

	for slot4, slot5 in slot1(slot2) do
		setActive(slot5, true)
	end

	slot0.hideBtns = {}
end

slot0_0.OnWillExit = function(slot0, slot1, slot2, slot3)
	slot0:ClearSp()
	slot3()
end

slot0_0.OnEnd = function(slot0)
	slot0:ClearSp()
end

slot0_0.RegisetEvent = function(slot0, slot1, slot2)
	slot0_0.super.RegisetEvent(slot0, slot1, slot2)
	triggerButton(slot0._go)
end

return slot0_0
