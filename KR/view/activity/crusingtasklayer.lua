local slot0_0
slot0_0 = class("CrusingTaskLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CrusingTaskUI"
end

slot0_0.tempCache = function(slot0)
	return true
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.rtBg = slot0_1._tf:Find("bg")
	slot1 = slot0_1._tf:Find("window")
	slot0_1.itemQuick = slot1:Find("item_quick")
	slot0_1.btnBack = slot1:Find("btn_back")
	slot0_1.btnHelp = slot1:Find("btn_help")
	slot0_1.textPhase = slot1:Find("text_phase")
	slot0_1.sliderPt = slot1:Find("Slider")
	slot0_1.textComplete = slot1:Find("text_complete")
	slot2 = slot1:Find("view/content")
	slot0_1.taskGroupItemList = UIItemList.New(slot2, slot2:Find("tpl"))

	slot0_1.taskGroupItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTaskGroup(slot2, slot0_1.tempTaskGroup[slot1])
		end
	end)

	slot0_1.rtWeekToggles = slot1:Find("week_list")
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot6, slot8, slot1_1, slot5_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:emit(CrusingTaskMediator.ON_EXIT)
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(CrusingTaskMediator.ON_EXIT)
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("cruise_task_help_" .. pg.battlepass_event_pt[slot0_1.activity.id].map_name)
		})
	end, slot5_1)

	slot1_1 = getProxy(TaskProxy)

	for slot5_1, slot6_1 in pairs(slot0_1.taskGroupList) do
		local slot7_1
		slot7_1 = slot0_1.rtWeekToggles:Find(slot5_1)

		if slot5_1 > 0 then
			setText(slot7_1:Find("off/Text"), i18n("cruise_task_week", slot5_1))
			setText(slot7_1:Find("on/Text"), i18n("cruise_task_week", slot5_1))
		end

		setActive(slot7_1:Find("tip"), not slot6_1.isLock and PlayerPrefs.GetInt(string.format("cursing_%d_task_week_%d", slot0_1.activity.id, slot5_1), 0) == 0)
		onToggle(slot0_1, slot7_1, function (slot0)
			if slot0 then
				setActive(slot7_1:Find("tip"), false)
				PlayerPrefs.SetInt(string.format("cursing_%d_task_week_%d", slot0_1.activity.id, slot5_1), 1)

				slot0_1.weekToggle = slot5_1
				slot0_1.contextData.weekToggle = slot5_1
				slot0_1.tempTaskGroup = underscore.map(slot6_1.task_group, function (slot0)
					return underscore.map(slot0, function (slot0)
						assert(slot1_1:getTaskVO(slot0), "without this task:" .. slot0)

						return slot1_1:getTaskVO(slot0)
					end)
				end)

				table.sort(slot0_1.tempTaskGroup, CompareFuncs({
					function (slot0)
						return underscore.all(slot0, function (slot0)
							return slot0:isReceive()
						end) and 1 or 0
					end,
					function (slot0)
						return slot0[1].id
					end
				}))
				slot0_1.taskGroupItemList:align(#slot0_1.tempTaskGroup)
				slot0_1:updateTaskInfo()
			end
		end, SFX_PANEL)

		if slot7_1:Find("mask") then
			setActive(slot7_1:Find("mask"), slot6_1.isLock)
		end
	end

	slot2 = underscore.keys(slot0_1.taskGroupList)

	table.sort(slot2, function (slot0, slot1)
		return slot0 < slot1
	end)

	if slot0_1.contextData.weekToggle and not slot0_1.taskGroupList[slot0_1.contextData.weekToggle].isLock then
		slot0_1.weekToggle = slot0_1.contextData.weekToggle
		slot0_1.contextData.weekToggle = nil
	else
		slot0_1.weekToggle = table.remove(slot2, 1)

		for slot6, slot7 in ipairs(slot2) do
			slot8 = slot0_1.taskGroupList[slot7]

			if slot8.isLock then
				break
			elseif underscore.any(underscore.flatten(slot8.task_group), function (slot0)
				local slot1, slot2
				slot1 = slot1_1
				slot2 = slot1
				slot1 = slot1.getTaskVO(slot2, slot0)

				return slot1 and not slot1:isReceive()
			end) then
				slot0_1.weekToggle = slot7

				break
			end
		end
	end

	slot6 = slot0_1.weekToggle

	triggerToggle(slot0_1.rtWeekToggles:Find(slot6), true)

	for slot6, slot7 in ipairs(slot0_1.taskGroupList) do
		slot8 = slot0_1.rtWeekToggles:Find(slot6)

		SetCompomentEnabled(slot8, typeof(Toggle), not slot7.isLock)

		if not slot7.isLock then
			setGray(slot8, underscore.all(underscore.flatten(slot7.task_group), function (slot0)
				local slot1, slot2
				slot1 = slot1_1
				slot2 = slot1
				slot1 = slot1.getTaskVO(slot2, slot0)

				return slot1 and slot1:isReceive()
			end))
		end
	end

	slot0_1:updatePhaseInfo()
	LoadImageSpriteAtlasAsync(Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot0_1.ptId
	}):getIcon(), "", slot0_1.sliderPt:Find("icon"), true)
	onButton(slot0_1, slot0_1.itemQuick, function ()
		slot0_1:emit(slot0_0.ON_DROP, {
			count = 1,
			type = DROP_TYPE_ITEM,
			id = Item.QUICK_TASK_PASS_TICKET_ID
		})
	end, SFX_PANEL)
	LoadImageSpriteAtlasAsync(Drop.New({
		type = DROP_TYPE_ITEM,
		id = Item.QUICK_TASK_PASS_TICKET_ID
	}):getIcon(), "", slot0_1.itemQuick:Find("icon"), true)
	onButton(slot0_1, slot0_1.itemQuick:Find("plus"), function ()
		shoppingBatch(61017, {
			id = Item.QUICK_TASK_PASS_TICKET_ID
		}, 20, "build_ship_quickly_buy_stone")
	end)
	slot0_1:updateItemInfo()
	setText(slot0_1.textComplete:Find("Text"), i18n("cruise_task_tips"))
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1

	for slot5, slot6 in pairs(slot1:GetCrusingInfo()) do
		slot0[slot5] = slot6
	end

	slot0.taskGroupList = {}
	slot2 = pg.TimeMgr.GetInstance():GetServerOverWeek(slot1:getStartTime())
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot1:getConfig(slot6)) do
		slot8 = pg.battlepass_task_group[slot7]
		slot0.taskGroupList[slot8.group_mask] = {
			task_group = slot8.task_group,
			isLock = slot2 < slot8.group_mask
		}
	end
end

slot0_0.updatePhaseInfo = function(slot0)
	local slot1
	setText(slot0.textPhase, i18n("cruise_task_phase", slot0.phase))

	if slot0.phase < #slot0.awardList then
		slot1 = slot0.phase == 0 and 0 or slot0.awardList[slot0.phase].pt
		slot2 = slot0.pt - slot1
		slot3 = slot0.awardList[slot0.phase + 1].pt - slot1

		setSlider(slot0.sliderPt, 0, slot3, slot2)
		setText(slot0.sliderPt:Find("Text"), slot2 .. "/" .. slot3)
	else
		setSlider(slot0.sliderPt, 0, 1, 1)
		setText(slot0.sliderPt:Find("Text"), "MAX")
	end
end

slot0_0.updateTaskInfo = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = 0
	slot2_1 = 0

	underscore.each(slot0.tempTaskGroup, function (slot0)
		underscore.each(slot0, function (slot0)
			slot2_1 = slot2_1 + 1

			if slot0:isReceive() then
				slot1_1 = slot1_1 + 1
			end
		end)
	end)
	setText(slot0.textComplete, slot1_1 .. "/" .. slot2_1)
end

slot0_0.updateItemInfo = function(slot0)
	setText(slot0.itemQuick, getProxy(BagProxy):getItemCountById(Item.QUICK_TASK_PASS_TICKET_ID))
end

slot0_0.updateTaskGroup = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7, slot8, slot9, slot4_1, slot5_1
	slot3 = slot1:Find("info")
	slot9 = "week"
	slot8 = true

	LoadImageSpriteAtlasAsync("ui/crusingtaskui_atlas", tostring(slot0_1.weekToggle), slot3:Find(slot9), slot8)

	slot4_1 = {}

	for slot8, slot9 in ipairs(slot2) do
		if not slot9:isReceive() then
			table.insert(slot4_1, slot9)
		end
	end

	triggerToggle(slot3, false)

	if #slot4_1 > 0 then
		slot5_1 = table.remove(slot4_1, 1)

		if not slot5_1 then
			slot5_1 = slot2[#slot2]
		end
	end

	SetCompomentEnabled(slot3, typeof(Toggle), #slot4_1 > 0)
	slot0_1:updateTaskDisplay(slot3, slot5_1)
	setActive(slot3:Find("quick"), slot5_1:getConfig("quick_finish") > 0 and slot5_1:getTaskStatus() == 0)
	onButton(slot0_1, slot3:Find("quick"), function ()
		local slot0, slot1, slot2
		slot0 = getProxy(BagProxy):getItemCountById(Item.QUICK_TASK_PASS_TICKET_ID)
		slot1 = slot5_1:getConfig("quick_finish")

		if slot0 < slot1 then
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("battlepass_task_quickfinish2", slot1 - slot0),
				onYes = function ()
					shoppingBatch(61017, {
						id = Item.QUICK_TASK_PASS_TICKET_ID
					}, 20, "build_ship_quickly_buy_stone")
				end
			})
		else
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("battlepass_task_quickfinish1", slot1, slot0),
				onYes = function ()
					slot0_1:emit(CrusingTaskMediator.ON_TASK_QUICK_SUBMIT, slot5_1)
				end
			})
		end
	end, SFX_CONFIRM)
	setActive(slot3:Find("toggle_mark"), #slot4_1 > 0)

	if #slot4_1 > 0 then
		slot6 = slot1:Find("content")
		slot7 = UIItemList.New(slot6, slot6:Find("extend_tpl"))

		slot7:make(function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot0_1:updateTaskDisplay(slot2, slot4_1[slot1])
			end
		end)
		slot7:align(#slot4_1)
	end
end

slot0_0.updateTaskDisplay = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot6, slot5_1
	setText(slot1:Find("desc"), slot2_1:getConfig("desc"))

	slot3 = slot2_1:getProgress()
	slot4 = slot2_1:getConfig("target_num")

	setSlider(slot1:Find("Slider"), 0, slot4, slot3)
	setText(slot1:Find("Slider/Text"), slot3 .. "/" .. slot4)

	slot5_1 = slot2_1:getConfig("award_display")[1]
	slot5_1 = {
		type = slot5_1[1],
		id = slot5_1[2],
		count = slot5_1[3]
	}

	updateDrop(slot1:Find("IconTpl"), slot5_1)
	onButton(slot0_1, slot1:Find("IconTpl"), function ()
		slot0_1:emit(slot0_0.ON_DROP, slot5_1)
	end, SFX_PANEL)

	slot6 = slot2_1:getTaskStatus()

	setActive(slot1:Find("go"), slot6 == 0)
	setActive(slot1:Find("get"), slot6 == 1)
	setActive(slot1:Find("got"), slot6 == 2)
	setActive(slot1:Find("IconTpl/mask"), slot6 == 2)
	setActive(slot1:Find("IconTpl/mark"), slot6 == 2)
	onButton(slot0_1, slot1:Find("go"), function ()
		slot0_1:emit(CrusingTaskMediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(CrusingTaskMediator.ON_TASK_SUBMIT, slot2_1)
	end, SFX_CONFIRM)
end

slot0_0.updateCurrentTaskGroup = function(slot0)
	triggerToggle(slot0.rtWeekToggles:Find(slot0.weekToggle), true)
end

return slot0_0
