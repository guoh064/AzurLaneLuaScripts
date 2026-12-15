slot0 = class("PSSHei5TaskPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "PSSHei5TaskPage"
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_HEI5)

	for slot5, slot6 in pairs(slot0.activity:GetHei5Info()) do
		slot0[slot5] = slot6
	end

	slot0.taskGroupList = {}
	slot2 = pg.TimeMgr.GetInstance():GetServerDay(slot0.activity:getStartTime())
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot0.activity:getConfig(slot6)) do
		slot8 = pg.black_friday_battlepass_task_group[slot7]
		slot0.taskGroupList[slot8.group_mask] = {
			task_group = slot8.task_group,
			isLock = slot2 < slot8.group_mask
		}
	end

	updateCrusingHei5ActivityTask(slot0.activity)

	slot0.finishAll = slot0.phase == #slot0.awardList
end

slot0.initTplVar = function(slot0)
	slot0.btnGoText = "task_go"
	slot0.btnGetText = "task_get"
	slot0.taskDayText = "blackfriday_cruise_task_day"
	slot0.pticonAtlas = "ui/PSSHei5UI_atlas"
	slot0.pticonName = "battlepass_blackfriday"
end

slot0.OnLoaded = function(slot0)
	slot0:initTplVar()
	slot0:UpdateActivity()

	slot1 = slot0._tf:Find("frame")
	slot0.togglesTF = slot1:Find("week_list")
	slot0.toggleCount = slot0.togglesTF:Find("count")
	slot2 = slot1:Find("view/content")
	slot3 = slot2:Find("tpl")

	setText(slot3:Find("info/go/Text"), i18n(slot0.btnGoText))
	setText(slot3:Find("info/get/Text"), i18n(slot0.btnGetText))
	setText(slot3:Find("info/got/Text"), i18n("task_got"))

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
	local slot3, slot9, slot2_1
	if slot1 then
		slot0_1:UpdateActivity(slot1)
	end

	slot2_1 = getProxy(TaskProxy)

	for slot6_1, slot7_1 in pairs(slot0_1.taskGroupList) do
		local slot8_1
		slot8_1 = nil
		slot8_1 = (slot6_1 ~= 0 or slot0_1._tf:Find("frame/" .. slot6_1)) and slot0_1.toggleCount:Find(slot6_1)

		if slot6_1 > 0 then
			setText(slot8_1:Find("off/Text"), i18n(slot0_1.taskDayText, slot6_1))
			setText(slot8_1:Find("on/Text"), i18n(slot0_1.taskDayText, slot6_1))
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

	if slot0_1.weekToggle == 0 then
		triggerToggle(slot0_1._tf:Find("frame/0"), true)
	else
		triggerToggle(slot0_1.toggleCount:Find(slot0_1.weekToggle), true)
	end

	for slot7, slot8 in ipairs(slot0_1.taskGroupList) do
		slot9 = slot0_1.toggleCount:Find(slot7)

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

slot0.UpdateTaskGroup = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot1:Find("info")
	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		if not slot9:isReceive() then
			table.insert(slot4, slot9)
		end
	end

	slot0:UpdateTaskDisplay(slot3, #slot4 > 0 and table.remove(slot4, 1) or slot2[#slot2])
end

slot0.UpdateTaskDisplay = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot7_1
	setText(slot1:Find("desc"), string.format("%s(%d/%d)", slot2_1:getConfig("desc"), slot2_1:getProgress(), slot2_1:getConfig("target_num")))

	slot5 = Drop.Create(slot2_1:getConfig("award_display")[1])
	slot6 = slot0_1.finishAll and 2 or slot2_1:getTaskStatus()

	setActive(slot1:Find("go"), slot6 == 0)
	setActive(slot1:Find("get"), slot6 == 1)
	setActive(slot1:Find("got"), slot6 == 2)
	setText(slot1:Find("go/Text"), i18n("island_word_go"))
	setText(slot1:Find("get/Text"), i18n("handbook_research_final_task_btn_claim"))
	setText(slot1:Find("got/Text") or slot1:Find("got/Image/Text"), i18n("handbook_research_final_task_btn_finished"))

	slot7_1 = Drop.Create(slot2_1:getConfig("award_display")[1])

	setText(slot1:Find("icon/num"), "X" .. slot2_1:getConfig("award_display")[1][3])

	if slot0_1.pticonAtlas and slot0_1.pticonName then
		setImageSprite(slot1:Find("icon"), LoadSprite("ui/PSSHei5UI_atlas", "battlepass_blackfriday"), false)
	end

	onButton(slot0_1, slot1:Find("icon"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot7_1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("go"), function ()
		slot0_1:emit(PSSHei5Mediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(PSSHei5Mediator.ON_TASK_SUBMIT, slot2_1)
	end, SFX_CONFIRM)
end

slot0.OnDestroy = function(slot0)
end

return slot0
