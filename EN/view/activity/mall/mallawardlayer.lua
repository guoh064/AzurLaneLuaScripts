local slot0_0
slot0_0 = class("MallAwardLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MallAwardUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiInputBtn, function ()
		slot0_1:emit(MallAwardMediator.INPUT_GOLD, slot0_1.activity.id, slot0_1.curGold)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiGetAllBtn, function ()
		local slot0
		slot0 = slot0_1.ptData:GetCurrTarget()

		slot0_1:emit(MallAwardMediator.GET_PT_AWARD, {
			cmd = 4,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot0
		})
	end, SFX_PANEL)

	slot0_1.storyTaskUIList = UIItemList.New(slot0_1.uiStoryTaskTF, slot0_1.uiTaskTpl)

	slot0_1.storyTaskUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskTpl(slot0_1.storyTaskList[slot1 + 1], slot2)
		end
	end)

	slot0_1.dailyTaskUIList = UIItemList.New(slot0_1.uiDailyTaskTF, slot0_1.uiTaskTpl)

	slot0_1.dailyTaskUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskTpl(slot0_1.dailyTaskList[slot1 + 1], slot2)
		end
	end)

	slot0_1.awardUIList = UIItemList.New(slot0_1.uiAwardTF, slot0_1.uiAwardTF:Find("tpl"))

	slot0_1.awardUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAwardTpl(slot1, slot2)
		end
	end)
	setText(slot0_1.uiInputHeaderText, i18n("mall_input_header"))
	setText(slot0_1.uiOwnHeaderText, i18n("common_already owned"))
	setText(slot0_1.uiGetAllBtnText, i18n("mall_get_all_btn"))
	setText(slot0_1.uiInputBtnText, i18n("mall_input_btn"))
	setActive(slot0_1.uiTaskTpl, false)
	setText(slot0_1.uiTaskTpl:Find("go/Text"), i18n("task_go"))
	setText(slot0_1.uiTaskTpl:Find("get/Text"), i18n("task_get"))
	setText(slot0_1.uiTaskTpl:Find("got/Text"), i18n("task_got"))
	setText(slot0_1.uiAwardTF:Find("tpl/target/icon/Text"), i18n("target_get_tip"))
	setText(slot0_1.uiAwardTF:Find("tpl/get/Text"), i18n("mall_award_can_get"))
	setText(slot0_1.uiAwardTF:Find("tpl/got/Text"), i18n("mall_award_got"))
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdateData()
	slot0:UpdateAwardView()
	slot0:UpdateTaskView()
end

slot0_0.UpdateData = function(slot0)
	slot1 = getProxy(ActivityProxy)
	slot0.activity = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot0.curGold = slot0.activity:GetGold()
	slot0.ptActivity = slot1:getActivityById(slot0.activity:getConfig("config_id"))
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
	slot0.ptDataUnlockStamps = slot0.ptData:GetDayUnlockStamps()
	slot0.inputGold = slot0.ptData.count
end

slot0_0.UpdateAwardView = function(slot0)
	setActive(slot0.uiGetAllBtn, slot0.ptData:CanGetAward())
	setActive(slot0.uiInputBtn, slot0.curGold > 0)
	setActive(slot0.uiInputTip, slot0_0.IsInputTip())
	setText(slot0.uiOwnText, slot0.curGold)
	setText(slot0.uiInputText, slot0.inputGold)
	slot0.awardUIList:align(#slot0.ptData.dropList)

	if slot0.ptData.level > 0 then
		scrollToIndex(slot0.awardUIList.container.parent, slot0.ptData.level)
	end
end

slot0_0.UpdateAwardTpl = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7, slot8, slot9, slot6_1
	slot3 = slot1 + 1
	slot5 = slot0_1.ptData.targets[slot3]

	setText(slot2:Find("target/Text"), slot5)

	slot6_1 = Drop.Create(slot0_1.ptData.dropList[slot3])

	updateDrop(slot2:Find("award"), slot6_1)
	onButton(slot0_1, slot2:Find("award"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot6_1)
	end, SFX_PANEL)

	slot7 = slot3 <= slot0_1.ptData.level

	setActive(slot2:Find("got"), slot7)
	setActive(slot2:Find("get"), not slot7 and slot5 <= slot0_1.inputGold)

	slot8 = slot0_1.ptDataUnlockStamps[slot3]

	setActive(slot2:Find("lock"), slot8)

	if slot8 then
		slot9 = pg.TimeMgr.GetInstance()

		setActive(slot2:Find("lock"), slot9:GetServerTime() < slot8)
		setText(slot2:Find("lock/Text"), i18n("mall_unlock_date_tip2", slot9:STimeDescS(slot8, "%m"), slot9:STimeDescS(slot8, "%d")))
	end
end

slot0_0.UpdateTaskView = function(slot0)
	local slot1
	slot0.dailyTaskList = {}
	slot0.storyTaskList = {}
	slot1 = getProxy(TaskProxy)
	slot5 = "config_client"

	for slot5, slot6 in ipairs(slot0.activity:getConfig(slot5).story_task) do
		table.insert(slot0.storyTaskList, slot1:getTaskVO(slot6))
	end

	slot5 = "config_client"

	for slot5, slot6 in ipairs(slot0.activity:getConfig(slot5).daily_task) do
		table.insert(slot0.dailyTaskList, slot1:getTaskVO(slot6))
	end

	slot0:SortTaskList(slot0.storyTaskList)
	slot0:SortTaskList(slot0.dailyTaskList)
	slot0.storyTaskUIList:align(#slot0.storyTaskList)
	slot0.dailyTaskUIList:align(#slot0.dailyTaskList)
end

slot0_0.SortTaskList = function(slot0, slot1)
	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0:isReceive() and 1 or 0
		end,
		function (slot0)
			return slot0:isFinish() and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.UpdateTaskTpl = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6
	setText(slot2:Find("slider/desc"), slot1_1:getConfig("desc"))

	slot3 = slot1_1:getProgress()
	slot4 = slot1_1:getConfig("target_num")

	setText(slot2:Find("slider/progress"), slot3 .. "/" .. slot4)
	setSlider(slot2:Find("slider"), 0, 1, slot3 / slot4)
	onButton(slot0_1, slot2:Find("go"), function ()
		slot0_1:emit(MallAwardMediator.TASK_GO, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("get"), function ()
		slot0_1:emit(MallAwardMediator.SUBMIT_TASK, slot1_1)
	end, SFX_PANEL)

	slot5 = slot1_1:getTaskStatus()

	setActive(slot2:Find("go"), slot5 == 0)
	setActive(slot2:Find("get"), slot5 == 1)
	setActive(slot2:Find("got"), slot5 == 2)

	slot6 = slot1_1:getConfig("award_display")[1]

	setActive(slot2:Find("award"), slot6)

	if slot6 then
		local slot7_1
		slot7_1 = Drop.Create(slot6)

		updateDrop(slot2:Find("award"), slot7_1)
		onButton(slot0_1, slot2:Find("award"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.willExit = function(slot0)
	existCall(slot0.contextData.onExit)

	slot0.contextData.onExit = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.IsAwardTip = function()
	slot0 = getProxy(ActivityProxy)

	return Activity.IsActivityReady(slot0:getActivityById(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL):getConfig("config_id")))
end

slot0_0.IsInputTip = function()
	local slot0, slot1, slot3_1, slot4_1
	slot0 = getProxy(ActivityProxy)
	slot1 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot3_1 = ActivityPtData.New(slot0:getActivityById(slot1:getConfig("config_id")))
	slot4_1 = slot1:GetGold()

	return slot3_1:CanGetNextAward() and (function ()
		local slot0, slot1, slot2
		slot0, slot1, slot2 = slot3_1:GetResProgress()

		return slot1 <= slot0 + slot4_1
	end)()
end

slot0_0.IsTaskTip = function()
	local slot0, slot2_1
	slot0 = getProxy(ActivityProxy)
	slot0 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot2_1 = getProxy(TaskProxy)

	return underscore.any(table.mergeArray(slot0:getConfig("config_client").story_task, slot0:getConfig("config_client").daily_task), function (slot0)
		local slot1, slot2
		slot1 = slot2_1
		slot2 = slot1
		slot1 = slot1.getTaskById(slot2, slot0)

		return slot1 and slot1:isFinish() and not slot1:isReceive()
	end)
end

return slot0_0
