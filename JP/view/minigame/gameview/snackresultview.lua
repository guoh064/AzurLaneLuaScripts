slot0 = class("SnackResultView", import("...base.BaseSubView"))
slot0.EXTable = {
	[0] = 0,
	1,
	2,
	5
}

slot0.getUIName = function(slot0)
	return "SnackResult"
end

slot0.OnInit = function(slot0)
	slot0:initUI()
	slot0:updateView()
	slot0:Show()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.OnDestroy = function(slot0)
	slot0.lockBackPress = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.initUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:Find("Content")
	slot0_1.timeText = slot1:Find("Tip/Time/TimeText")
	slot0_1.scoreText = slot1:Find("Tip/Score/ScoreText")
	slot0_1.snackTpl = slot1:Find("SnackTpl")
	slot0_1.orderListContainer = slot1:Find("Order/OrderList")
	slot0_1.orderList = UIItemList.New(slot0_1.orderListContainer, slot0_1.snackTpl)
	slot0_1.selectedListContainer = slot1:Find("Select/SelectList")
	slot0_1.selectedList = UIItemList.New(slot0_1.selectedListContainer, slot0_1.snackTpl)
	slot0_1.submitBtn = slot1:Find("Buttons/SubmitBtn")
	slot0_1.continueBtn = slot1:Find("Buttons/ContinueBtn")

	onButton(slot0_1, slot0_1.submitBtn, function ()
		slot0_1.contextData.onSubmit(slot0_1:calculateLevel())
		slot0_1:Destroy()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.continueBtn, function ()
		slot0_1.contextData.onContinue()
		slot0_1:Destroy()
	end)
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
			setImageSprite(slot2:Find("SnackImg"), GetSpriteFromAtlas("ui/snackui_atlas", "snack_" .. slot0_1.contextData.orderIDList[slot1 + 1]))
		end
	end)
	slot0_1.orderList:align(#slot0_1.contextData.orderIDList)
	slot0_1.selectedList:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.contextData.selectedIDList[slot1 + 1]

			setImageSprite(slot2:Find("SnackImg"), GetSpriteFromAtlas("ui/snackui_atlas", "snack_" .. slot3))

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

slot0.calculateEXValue = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.contextData.selectedIDList) do
		if slot0.contextData.orderIDList[slot5] == slot6 then
			slot1 = slot1 + 1
		end
	end

	return slot0.contextData.correctNumToEXValue[slot1]
end

slot0.calculateLevel = function(slot0)
	if slot0.contextData.scoreLevel[4] <= slot0.contextData.score then
		return 1
	elseif slot0.contextData.scoreLevel[3] <= slot0.contextData.score then
		return 2
	elseif slot0.contextData.scoreLevel[2] <= slot0.contextData.score then
		return 3
	elseif slot0.contextData.scoreLevel[1] <= slot0.contextData.score then
		return 4
	end
end

return slot0
