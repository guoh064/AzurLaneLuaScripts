local slot0_0
slot0_0 = class("AuctionGameTaskItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.uiGoBtn, function ()
		local slot0
		slot0 = slot0_1.taskVO:getConfig("scene")

		if slot0 and #slot0 > 0 and slot0[2] and slot0[2].unlockActivityID and slot0[1] == "AUCTION_GAME_ENTRANCE" and getProxy(ContextProxy):getContextByMediator(AuctionGameEntranceMediator) then
			slot0_1:emit(BaseUI.ON_CLOSE)

			return
		end

		slot0_1:emit(AuctionGameTaskMediator.ON_TASK_GO, slot0_1.taskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiGetBtn, function ()
		slot0_1:emit(AuctionGameTaskMediator.ON_TASK_SUBMIT, slot0_1.taskVO)
	end, SFX_PANEL)

	slot0_1.rewardList = UIItemList.New(slot0_1.uiRewardList, slot0_1.uiRewardItem)
	slot1 = slot0_1.rewardList

	slot1:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot4 = slot0_1.taskVO
			slot5_2 = Drop.Create(slot4:getConfig("award_display")[slot1 + 1])

			updateDrop(slot2, slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.didEnter = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

slot0_0.SetData = function(slot0, slot1)
	local slot2, slot3
	slot0.taskVO = slot1

	setText(slot0.uiDescText, slot1:getConfig("desc"))

	slot2 = slot1:getConfig("target_num")
	slot3 = slot1:getProgress()

	if slot1:getConfig("sub_type") == TASK_SUB_TYPE_REPEATABLE then
		slot2 = 1
	end

	if slot3 > slot2 then
		slot3 = slot2
	end

	setText(slot0.uiProgressText, string.format("%s/%s", slot3, slot2))

	slot0.uiSlider.value = slot3 / slot2

	if slot1:isReceive() then
		setActive(slot0.uiGoBtn, false)
		setActive(slot0.uiGetBtn, false)
		setActive(slot0.uiGotBtn, true)
	else
		setActive(slot0.uiGotBtn, false)

		if slot1:isFinish() then
			setActive(slot0.uiGoBtn, false)
			setActive(slot0.uiGetBtn, true)
		else
			setActive(slot0.uiGoBtn, true)
			setActive(slot0.uiGetBtn, false)
		end
	end

	slot0.rewardList:align(#slot1:getConfig("award_display"))
	setActive(slot0.uiRepeatableGo, slot1:getConfig("type") == Task.TYPE_REPEATABLE)
end

return slot0_0
