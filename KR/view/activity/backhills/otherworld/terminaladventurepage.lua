local slot0_0
slot0_0 = class("TerminalAdventurePage", import("view.base.BaseSubView"))
slot0_0.BIND_PT_ACT_ID = ActivityConst.OTHER_WORLD_TERMINAL_PT_ID
slot0_0.BIND_TASK_ACT_ID = ActivityConst.OTHER_WORLD_TERMINAL_TASK_ID

slot0_0.getUIName = function(slot0)
	return "TerminalAdventurePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0._tf.name = tostring(OtherworldTerminalLayer.PAGE_ADVENTURE)
	slot0.levelTF = slot0._tf:Find("frame/level")

	setText(slot0.levelTF:Find("title/content/Text"), i18n("adventure_award_title"))
	setText(slot0.levelTF:Find("progress/title"), i18n("adventure_progress_title"))
	setText(slot0.levelTF:Find("lv"), i18n("adventure_lv_title"))

	slot0.ptIconTF = slot0.levelTF:Find("progress/Image")
	slot0.ptValueTF = slot0.levelTF:Find("progress/value")
	slot0.ptLvTF = slot0.levelTF:Find("lv/Text")
	slot0.awardView = slot0.levelTF:Find("awards/view")
	slot0.awardUIList = UIItemList.New(slot0.awardView:Find("content"), slot0.awardView:Find("content/tpl"))
	slot0.recordTF = slot0._tf:Find("frame/record")

	setText(slot0.recordTF:Find("title/content/Text"), i18n("adventure_record_title"))
	setText(slot0.recordTF:Find("grade"), i18n("adventure_record_grade_title"))

	slot0.recordGradeTF = slot0.recordTF:Find("grade/Text")
	slot0.taskUIList = UIItemList.New(slot0.recordTF:Find("form"), slot0.recordTF:Find("form/tpl"))

	setText(slot0._tf:Find("frame/tip"), i18n("adventure_award_end_tip"))

	slot0.getBtn = slot0._tf:Find("frame/get_all_btn")

	setText(slot0.getBtn:Find("Text"), i18n("adventure_get_all"))

	slot0.getGreyBtn = slot0._tf:Find("frame/get_all_btn_grey")

	setText(slot0.getGreyBtn:Find("Text"), i18n("adventure_get_all"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0_0.BIND_PT_ACT_ID)

	assert(slot1, "not exist bind pt act, id" .. slot0_0.BIND_PT_ACT_ID)

	slot0_1.ptData = ActivityPtData.New(slot1)
	slot0_1.taskActivity = getProxy(ActivityProxy):getActivityById(slot0_0.BIND_TASK_ACT_ID)

	assert(slot0_1.taskActivity, "not exist bind task act, id" .. slot0_0.BIND_TASK_ACT_ID)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0
		slot0 = slot0_1.ptData:GetCurrTarget()

		slot0_1:emit(OtherworldTerminalMediator.ON_GET_PT_ALL_AWARD, {
			actId = slot0_0.BIND_PT_ACT_ID,
			arg1 = slot0
		})
	end, SFX_PANEL)
	slot0_1:InitPtUI()
	slot0_1:UpdatePtView()
	slot0_1:InitTaskUI()
	slot0_1:UpdateTaskView()
end

slot0_0.InitPtUI = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1.ptData
	slot2 = slot2:GetRes()

	LoadImageSpriteAsync(slot2:getIcon(), "", slot0_1.ptIconTF, false)

	slot1 = slot0_1.awardUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot7, slot8, slot10
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot3 = slot1 + 1
			slot4 = slot0_1.ptData.dropList[slot3]
			slot5 = slot0_1.ptData.targets[slot3]
			slot6_2 = Drop.New({
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			})

			updateDrop(slot2:Find("IconTpl"), slot6_2, {
				hideName = true
			})
			onButton(slot0_1.binder, slot2:Find("IconTpl"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)

			slot7 = slot0_1.ptData:GetLevel()

			setActive(slot2:Find("IconTpl/got"), slot3 <= slot7)
			setText(slot2:Find("lv"), "Lv:" .. slot3)
			setActive(slot2:Find("lv0"), slot3 == 1)

			slot8 = slot2:Find("progress")

			setActive(slot8:Find("left"), slot3 ~= 1)
			setActive(slot8:Find("right"), slot3 == #slot0_1.ptData.targets)

			if slot3 <= slot7 then
				setSlider(slot8, 0, 1, 1)
			else
				slot10 = slot3 == 1 and 0 or slot0_1.ptData.targets[slot3 - 1]

				setSlider(slot8, 0, 1, (slot0_1.ptData.count - slot10) / (slot0_1.ptData.targets[slot3] - slot10))
			end
		end
	end)
end

slot0_0.UpdatePt = function(slot0, slot1)
	slot0.ptData = ActivityPtData.New(slot1)

	slot0:UpdatePtView()
end

slot0_0.UpdatePtView = function(slot0)
	slot1 = slot0.ptData:CanGetAward()

	setActive(slot0.getBtn, slot1)
	setActive(slot0.getGreyBtn, not slot1)

	slot2 = slot0.ptData:GetLevel()
	slot3, slot4 = slot0.ptData:GetResProgress()

	setText(slot0.ptValueTF, math.max(slot4 - slot3, 0))
	setText(slot0.ptLvTF, slot2)
	slot0.awardUIList:align(#slot0.ptData.targets)
	scrollTo(slot0.awardView, slot2 / #slot0.ptData.targets, 0)
end

slot0_0.InitTaskUI = function(slot0_1)
	local slot1
	slot1 = slot0_1.taskActivity
	slot0_1.taskIds = slot1:getConfig("config_data")
	slot1 = slot0_1.taskUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			slot4 = getProxy(TaskProxy):getTaskById(slot0_1.taskIds[slot1 + 1])

			setText(slot2:Find("name"), slot4:getConfig("desc"))
			setText(slot2:Find("value"), slot4:getProgress())
		end
	end)
end

slot0_0.UpdateTask = function(slot0, slot1)
	slot0.taskActivity = slot1

	slot0:UpdateTaskView()
end

slot0_0.UpdateTaskView = function(slot0)
	slot0.taskUIList:align(#slot0.taskIds)
	setText(slot0.recordGradeTF, slot0:GetAdventureGrade())
end

slot0_0.GetAdventureGrade = function(slot0)
	local slot14
	for slot5, slot6 in ipairs(slot0.taskActivity:getConfig("config_client")) do
		if #slot6[2] > 0 then
			for slot10, slot11 in ipairs(slot6[2]) do
				slot13 = slot11[2]
				slot14 = getProxy(TaskProxy):getTaskById(slot11[1])

				if slot14 and slot13 <= slot14:getProgress() then
					return slot6[1]
				end
			end
		else
			return slot6[1]
		end
	end

	return ""
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.IsTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(slot0_0.BIND_PT_ACT_ID)

	if not slot0 or slot0:isEnd() then
		return false
	end

	return ActivityPtData.New(slot0):CanGetAward()
end

return slot0_0
