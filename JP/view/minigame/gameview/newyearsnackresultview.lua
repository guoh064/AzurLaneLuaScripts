slot0 = class("NewYearSnackResultView", import(".SnackResultView"))

slot0.getUIName = function(slot0)
	return "NewYearSnackResult"
end

slot0.updateView = function(slot0_1)
	local slot1
	slot1 = slot0_1:calculateEXValue()

	if slot0_1.contextData.countTime > 0 then
		setText(slot0_1.timeText, slot0_1.contextData.countTime .. "s   + " .. setColorStr(slot1 .. "s", "#3068E6FF"))
	else
		setText(slot0_1.timeText, slot0_1.contextData.countTime .. "s")
	end

	setText(slot0_1.scoreText, slot0_1.contextData.score .. "   + " .. setColorStr(slot1, "#3068E6FF"))
	slot0_1.orderList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setImageSprite(slot2:Find("SnackImg"), GetSpriteFromAtlas("ui/minigameui/newyearsnackui_atlas", "snack_" .. slot0_1.contextData.orderIDList[slot1 + 1]))
		end
	end)
	slot0_1.orderList:align(#slot0_1.contextData.orderIDList)
	slot0_1.selectedList:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.contextData.selectedIDList[slot1 + 1]

			setImageSprite(slot2:Find("SnackImg"), GetSpriteFromAtlas("ui/minigameui/newyearsnackui_atlas", "snack_" .. slot3))

			slot5 = slot0_1.contextData.orderIDList[slot1 + 1]
			slot6 = slot2:Find("ErrorImg")

			setActive(slot2:Find("CorrectImg"), slot3 == slot5)
			setActive(slot6, slot3 ~= slot5)
		end
	end)
	slot0_1.selectedList:align(#slot0_1.contextData.selectedIDList)

	if slot0_1.contextData.countTime == 0 then
		setActive(slot0_1.continueBtn, false)
	end

	slot0_1.contextData.countTime = slot0_1.contextData.countTime + slot1
	slot0_1.contextData.score = slot0_1.contextData.score + slot1
end

return slot0
