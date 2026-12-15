local slot0_0
slot0_0 = class("BossRushPassedLayer", import("view.challenge.ChallengePassedLayer"))
slot0_0.GROW_TIME = 0.55

slot0_0.getUIName = function(slot0)
	return "BossRushPassedUI"
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1.tweenObjs = {}
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1._tf)
	slot0_1:updateSlider(slot0_1.curIndex)
	slot0_1:moveSlider(slot0_1.curIndex)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot1 = slot0_1._tf
	slot1 = slot1:GetComponent("DftAniEvent")

	slot1:SetEndEvent(function (slot0)
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	LeanTween.cancel(go(slot0.slider))

	for slot4, slot5 in ipairs(slot0.tweenObjs) do
		LeanTween.cancel(slot5)
	end

	slot0.tweenObjs = {}
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0._tf)
end

slot0_0.initData = function(slot0)
	slot0.curIndex = slot0.contextData.curIndex
end

slot0_0.updateSlider = function(slot0, slot1)
	local slot3, slot4, slot6, slot2_1, slot7_1, slot8_1
	slot2_1 = slot1 or slot0.curIndex
	slot3 = slot0.contextData.maxIndex

	if slot3 < slot2_1 then
		slot2_1 = slot2_1 % slot3 == 0 and slot3 or slot2_1 % slot3
	end

	slot4 = 1 / (slot3 - 1)
	slot0.sliderSC.value = (slot2_1 - 1) * slot4
	slot6 = GetComponent(slot0.squareTpl, typeof(LayoutElement)).preferredWidth
	slot7_1 = slot6 * 0.5
	slot8_1 = (slot0.squareContainer.rect.width - slot6) * slot4

	slot0.squareList:make(function (slot0, slot1, slot2)
		local slot6, slot7, slot8, slot9, slot3_2, slot4_2, slot5_2
		slot3_2 = slot2:Find("UnFinished")
		slot4_2 = slot2:Find("Finished")
		slot5_2 = slot2:Find("Challengeing")
		slot6 = slot2:Find("Arrow")

		slot7 = function()
			setActive(slot4_2, true)
			setActive(slot3_2, false)
			setActive(slot5_2, false)
		end

		slot8 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, true)
			setActive(slot5_2, false)
		end

		slot9 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, false)
			setActive(slot5_2, true)
		end

		if slot0 == UIItemList.EventUpdate then
			if slot1 + 1 < slot2_1 then
				setActive(slot6, false)
				slot7()
			elseif slot1 + 1 == slot2_1 then
				setActive(slot6, true)
				slot9()
			elseif slot2_1 < slot1 + 1 then
				setActive(slot6, false)
				slot8()
			end

			setAnchoredPosition(slot2, {
				y = 0,
				x = slot7_1 + slot8_1 * slot1
			})
		end
	end)
	slot0.squareList:align(slot3)
end

slot0_0.moveSlider = function(slot0_1, slot1)
	local slot3, slot4, slot7, slot2_1
	slot2_1 = slot1 or slot0_1.curIndex
	slot3 = slot0_1.contextData.maxIndex

	if slot3 < slot2_1 then
		slot2_1 = slot2_1 % slot3 == 0 and slot3 or slot2_1 % slot3
	end

	slot4 = 1 / (slot3 - 1)
	slot7 = LeanTween.value(go(slot0_1.slider), (slot2_1 - 1) * slot4, slot2_1 * slot4, slot0_0.GROW_TIME)
	slot7 = slot7:setDelay(1.4)
	slot7 = slot7:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.sliderSC.value = slot0
	end))

	slot7:setOnComplete(System.Action(function ()
		slot0_1:updateSlider(slot2_1 + 1)
	end))
end

return slot0_0
