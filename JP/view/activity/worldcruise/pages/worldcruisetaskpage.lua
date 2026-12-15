slot0 = class("WorldCruiseTaskPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldCruiseTaskPage"
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	for slot5, slot6 in pairs(slot0.activity:GetCrusingInfo()) do
		slot0[slot5] = slot6
	end

	slot0.taskGroupList = {}
	slot2 = pg.TimeMgr.GetInstance():GetServerOverWeek(slot0.activity:getStartTime())
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot0.activity:getConfig(slot6)) do
		slot8 = pg.battlepass_task_group[slot7]
		slot0.taskGroupList[slot8.group_mask] = {
			task_group = slot8.task_group,
			isLock = slot2 < slot8.group_mask
		}
	end

	updateCrusingActivityTask(slot0.activity)

	slot0.finishAll = slot0.phase == #slot0.awardList
end

slot0.OnLoaded = function(slot0)
	slot0:UpdateActivity()

	slot1 = slot0._tf:Find("frame")
	slot0.togglesTF = slot1:Find("week_list")
	slot2 = slot1:Find("view/content")
	slot3 = slot2:Find("tpl")

	setText(slot3:Find("info/go/Text"), i18n("task_go"))
	setText(slot3:Find("info/get/Text"), i18n("task_get"))
	setText(slot3:Find("info/got/Image/Text"), i18n("task_got"))

	slot4 = slot3:Find("content/extend_tpl")

	setText(slot4:Find("go/Text"), i18n("task_go"))
	setText(slot4:Find("get/Text"), i18n("task_get"))
	setText(slot4:Find("got/Image/Text"), i18n("task_got"))

	slot0.taskGroupItemList = UIItemList.New(slot2, slot3)
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1.taskGroupItemList

	slot1:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskGroup(slot2, slot0_1.tempTaskGroup[slot1])
		end
	end)
end

slot0.Flush = function(slot0_1, slot1)
	local slot3, slot7, slot9, slot2_1
	if slot1 then
		slot0_1:UpdateActivity(slot1)
	end

	slot2_1 = getProxy(TaskProxy)

	for slot6_1, slot7_1 in pairs(slot0_1.taskGroupList) do
		local slot8_1
		slot8_1 = slot0_1.togglesTF:Find(slot6_1)

		if slot6_1 > 0 then
			setText(slot8_1:Find("off/Text"), i18n("cruise_task_week", slot6_1))
			setText(slot8_1:Find("on/Text"), i18n("cruise_task_week", slot6_1))
		end

		setActive(slot8_1:Find("tip"), not slot7_1.isLock and PlayerPrefs.GetInt(string.format("cursing_%d_task_week_%d", slot0_1.activity.id, slot6_1), 0) == 0)
		onToggle(slot0_1, slot8_1, function (slot0)
			if slot0 then
				setActive(slot8_1:Find("tip"), false)
				PlayerPrefs.SetInt(string.format("cursing_%d_task_week_%d", slot0_1.activity.id, slot6_1), 1)

				slot0_1.weekToggle = slot6_1
				slot0_1.contextData.weekToggle = slot6_1
				slot0_1.tempTaskGroup = underscore.map(slot7_1.task_group, function (slot0)
					return underscore.map(slot0, function (slot0)
						assert(slot2_1:getTaskVO(slot0), "without this task:" .. slot0)

						return slot2_1:getTaskVO(slot0)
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
			end
		end, SFX_PANEL)

		if slot8_1:Find("mask") then
			setActive(slot8_1:Find("mask"), slot7_1.isLock)
		end
	end

	slot3 = underscore.keys(slot0_1.taskGroupList)

	table.sort(slot3, function (slot0, slot1)
		return slot0 < slot1
	end)

	if slot0_1.contextData.weekToggle and not slot0_1.taskGroupList[slot0_1.contextData.weekToggle].isLock then
		slot0_1.weekToggle = slot0_1.contextData.weekToggle
		slot0_1.contextData.weekToggle = nil
	else
		slot0_1.weekToggle = table.remove(slot3, 1)

		for slot7, slot8 in ipairs(slot3) do
			slot9 = slot0_1.taskGroupList[slot8]

			if slot9.isLock then
				break
			elseif underscore.any(underscore.flatten(slot9.task_group), function (slot0)
				local slot1, slot2
				slot1 = slot2_1
				slot2 = slot1
				slot1 = slot1.getTaskVO(slot2, slot0)

				return slot1 and not slot1:isReceive()
			end) then
				slot0_1.weekToggle = slot8

				break
			end
		end
	end

	slot7 = slot0_1.weekToggle

	triggerToggle(slot0_1.togglesTF:Find(slot7), true)

	for slot7, slot8 in ipairs(slot0_1.taskGroupList) do
		slot9 = slot0_1.togglesTF:Find(slot7)

		SetCompomentEnabled(slot9, typeof(Toggle), not slot8.isLock)

		if not slot8.isLock then
			setGray(slot9, underscore.all(underscore.flatten(slot8.task_group), function (slot0)
				local slot1, slot2
				slot1 = slot2_1
				slot2 = slot1
				slot1 = slot1.getTaskVO(slot2, slot0)

				return slot1 and slot1:isReceive()
			end))
		end
	end

	slot0_1:Show()
end

slot0.UpdateTaskGroup = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7, slot8, slot9, slot4_1, slot5_1
	slot3 = slot1:Find("info")
	slot9 = "week"
	slot8 = true

	LoadImageSpriteAtlasAsync("ui/worldcruiseui_atlas", tostring(slot0_1.weekToggle), slot3:Find(slot9), slot8)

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
	slot0_1:UpdateTaskDisplay(slot3, slot5_1)
	setActive(slot3:Find("quick"), slot5_1:getConfig("quick_finish") > 0 and slot5_1:getTaskStatus() == 0)
	onButton(slot0_1, slot3:Find("quick"), function ()
		slot0_1:OnQuickClick(slot5_1)
	end, SFX_CONFIRM)
	setActive(slot3:Find("toggle_mark"), #slot4_1 > 0)

	if #slot4_1 > 0 then
		slot6 = slot1:Find("content")
		slot7 = UIItemList.New(slot6, slot6:Find("extend_tpl"))

		slot7:make(function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot0_1:UpdateTaskDisplay(slot2, slot4_1[slot1])
			end
		end)
		slot7:align(#slot4_1)
	end
end

slot0.UpdateTaskDisplay = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot6, slot5_1
	slot3 = slot2_1:getProgress()
	slot4 = slot2_1:getConfig("target_num")

	setSlider(slot1:Find("Slider"), 0, slot4, slot3)
	setText(slot1:Find("desc"), string.format("%s(%d/%d)", slot2_1:getConfig("desc"), slot3, slot4))

	slot5_1 = Drop.Create(slot2_1:getConfig("award_display")[1])

	updateDrop(slot1:Find("outline/mask/IconTpl"), slot5_1)
	onButton(slot0_1, slot1:Find("outline/mask/IconTpl"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot5_1
		})
	end, SFX_PANEL)

	slot6 = slot0_1.finishAll and 2 or slot2_1:getTaskStatus()

	setActive(slot1:Find("go"), slot6 == 0)
	setActive(slot1:Find("get"), slot6 == 1)
	setActive(slot1:Find("got"), slot6 == 2)
	setActive(slot1:Find("outline/mask/IconTpl/mask"), slot6 == 2)
	onButton(slot0_1, slot1:Find("go"), function ()
		slot0_1:emit(WorldCruiseMediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(WorldCruiseMediator.ON_TASK_SUBMIT, slot2_1)
	end, SFX_CONFIRM)
	setActive(slot1:Find("quick"), slot2_1:getConfig("quick_finish") > 0 and slot2_1:getTaskStatus() == 0)
	onButton(slot0_1, slot1:Find("quick"), function ()
		slot0_1:OnQuickClick(slot2_1)
	end, SFX_CONFIRM)
end

slot0.OnQuickClick = function(slot0_1, slot1_1)
	local slot2, slot3, slot4
	slot2 = getProxy(BagProxy):getItemCountById(Item.QUICK_TASK_PASS_TICKET_ID)
	slot3 = slot1_1:getConfig("quick_finish")

	if slot2 < slot3 then
		slot4 = pg.NewStyleMsgboxMgr.GetInstance()

		slot4:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("battlepass_task_quickfinish2", slot3 - slot2),
			onConfirm = function ()
				shoppingBatchNewStyle(Goods.CRUISE_QUICK_TASK_TICKET_ID, {
					id = Item.QUICK_TASK_PASS_TICKET_ID
				}, 20, "build_ship_quickly_buy_stone")
			end
		})
	else
		slot4 = pg.NewStyleMsgboxMgr.GetInstance()

		slot4:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("battlepass_task_quickfinish1", slot3, slot2),
			onConfirm = function ()
				slot0_1:emit(WorldCruiseMediator.ON_TASK_QUICK_SUBMIT, slot1_1)
			end
		})
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
