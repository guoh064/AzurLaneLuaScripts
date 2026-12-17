local slot0_0
slot0_0 = class("EducateScheduleScene", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateScheduleUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.playerID = getProxy(PlayerProxy):getRawData().id
	slot0.educateProxy = getProxy(EducateProxy)
	slot0.char = slot0.educateProxy:GetCharData()
	slot0.curTime = slot0.educateProxy:GetCurTime()
	slot0.planProxy = slot0.educateProxy:GetPlanProxy()
	slot0.buffList = slot0.educateProxy:GetBuffList()
	slot0.natureIds = slot0.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_PERSONALITY)
	slot0.majorIds = slot0.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_MAJOR)
	slot0.minorIds = slot0.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_MINOR)

	slot0:getLocalGridData()

	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
end

slot0_0.clearLocalPlans = function(slot0)
	getProxy(EducateProxy):GetPlanProxy():ClearLocalPlansData()
	slot0:getLocalGridData()
	slot0:updateResultPanel()
	slot0:closeSelectPanel()
end

slot0_0.getLocalGridData = function(slot0)
	local slot1, slot10, slot12, slot13
	slot1 = slot0.char:GetNextWeekPlanCnt()
	slot0.gridData = {}

	for slot5 = 1, 6 do
		slot0.gridData[slot5] = {}

		for slot9 = 1, 3 do
			slot0.gridData[slot5][slot9] = EducateGrid.New({
				type = slot9 <= slot1 and EducateGrid.TYPE_EMPTY or EducateGrid.TYPE_LOCK
			})
		end
	end

	for slot5 = 1, 6 do
		slot0.selectDay = slot5

		for slot9 = 1, slot1 do
			slot0.selectIndex = slot9
			slot10 = PlayerPrefs.GetString(EducateConst.PLANS_DATA_KEY .. slot0.playerID .. "_" .. slot5 .. "_" .. slot9)

			if slot10 ~= "" then
				slot11 = string.split(slot10, "_")
				slot12 = tonumber(slot11[1])
				slot13 = tonumber(slot11[2])

				if slot0:checkLocalPlan(slot12, slot13) then
					slot0.gridData[slot5][slot9] = EducateGrid.New({
						id = slot12,
						type = slot13
					})
				end
			end
		end
	end

	slot0.selectDay = nil
	slot0.selectIndex = nil

	slot0:recoverSpecEventForPlans()
end

slot0_0.checkLocalPlan = function(slot0, slot1, slot2)
	local slot3
	if slot2 == EducateGrid.TYPE_PLAN or slot2 == EducateGrid.TYPE_PLAN_OCCUPY then
		slot3 = EducatePlan.New(slot1)
		slot4 = slot3:getConfig("pre_next")

		return slot0:CheckCondition(slot3) and not slot3:ExistNextPlanCanFill(slot0.char)
	end

	return false
end

slot0_0.recoverSpecEventForPlans = function(slot0)
	for slot5, slot6 in ipairs(slot0.educateProxy:GetEventProxy():GetPlanSpecEvents()) do
		for slot11, slot12 in ipairs(slot6:GetGridIndexs()) do
			slot0:setGridDataForPlan(slot12[1], slot12[2], EducateGrid.New({
				type = slot11 == 1 and EducateGrid.TYPE_EVENT or EducateGrid.TYPE_EVENT_OCCUPY,
				id = slot6.id
			}))
		end
	end
end

slot0_0.saveGridLocalData = function(slot0, slot1, slot2, slot3)
	PlayerPrefs.SetString(EducateConst.PLANS_DATA_KEY .. slot0.playerID .. "_" .. slot1 .. "_" .. slot2, slot3.id .. "_" .. slot3.type)
end

slot0_0.setGridDataForPlan = function(slot0, slot1, slot2, slot3)
	local slot5
	if not slot0.gridData[slot1][slot2]:IsEmpty() then
		slot0:clearGridData(slot1, slot2)
	end

	slot5 = slot3:GetOccupyGridCnt()

	if slot5 > 1 then
		for slot9 = 1, slot5 - 1 do
			slot0.gridData[slot1][slot2 + slot9] = EducateGrid.New({
				type = EducateGrid.TYPE_PLAN_OCCUPY,
				id = slot3.id
			})

			slot0:saveGridLocalData(slot1, slot2 + slot9, slot0.gridData[slot1][slot2 + slot9])
		end
	end

	slot0.gridData[slot1][slot2] = slot3

	slot0:saveGridLocalData(slot1, slot2, slot3)
end

slot0_0.clearGridData = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.gridData[slot1][slot2]

	if slot3:GetOccupyGridCnt() > 1 then
		for slot8, slot9 in pairs(slot0.gridData[slot1]) do
			if (slot9:IsPlanOccupy() or slot9:IsPlan()) and slot9.id == slot3.id then
				slot0.gridData[slot1][slot8] = EducateGrid.New({
					type = EducateGrid.TYPE_EMPTY
				})

				slot0:saveGridLocalData(slot1, slot8, slot0.gridData[slot1][slot8])
			end
		end
	end

	slot0.gridData[slot1][slot2] = EducateGrid.New({
		type = EducateGrid.TYPE_EMPTY
	})

	slot0:saveGridLocalData(slot1, slot2, slot0.gridData[slot1][slot2])
end

slot0_0.findUI = function(slot0)
	slot0.bgTF = slot0._tf:Find("anim_root/bg")
	slot0.topTF = slot0._tf:Find("anim_root/top")
	slot0.returnBtn = slot0.topTF:Find("return_btn/return_btn")
	slot0.mainTF = slot0._tf:Find("anim_root/main")
	slot0.leftPanelTF = slot0.mainTF:Find("schedule_left")
	slot0.targetTF = slot0.leftPanelTF:Find("target")

	setText(slot0.targetTF:Find("title"), i18n("child_btn_target") .. ":")

	slot0.scheduleTF = slot0.leftPanelTF:Find("schedule")
	slot0.dayList = UIItemList.New(slot0.scheduleTF, slot0.leftPanelTF:Find("schedule/day_tpl"))
	slot0.monthText = slot0.leftPanelTF:Find("title/month")

	setText(slot0.leftPanelTF:Find("title/right/content/month"), i18n("word_month"))

	slot0.weekText = slot0.leftPanelTF:Find("title/right/content/week")
	slot0.skipToggle = slot0.leftPanelTF:Find("skip_toggle")
	slot0.skipToggleCom = slot0.skipToggle:GetComponent(typeof(Toggle))

	triggerToggle(slot0.skipToggle, PlayerPrefs.GetInt(EducateConst.SKIP_PLANS_ANIM_KEY .. "_" .. slot0.playerID) == 1)
	setActive(slot0.skipToggle, true)
	setText(slot0.skipToggle:Find("Text"), i18n("child_plan_skip"))

	slot0.skipEventToggle = slot0.leftPanelTF:Find("skip_toggle_event")
	slot0.skipEventToggleCom = slot0.skipEventToggle:GetComponent(typeof(Toggle))

	triggerToggle(slot0.skipEventToggle, PlayerPrefs.GetInt(EducateConst.SKIP_PLANS_EVENT_ANIM_KEY .. "_" .. slot0.playerID) == 1)
	setActive(slot0.skipEventToggle, true)
	setText(slot0.skipEventToggle:Find("Text"), i18n("child_plan_skip_event"))

	slot0.selectPanelTF = slot0.leftPanelTF:Find("select_panel")

	setActive(slot0.selectPanelTF, false)

	slot0.selectCloseBtn = slot0.selectPanelTF:Find("fold_btn")
	slot0.plansView = slot0.selectPanelTF:Find("scrollview")
	slot0.rightPanelTF = slot0.mainTF:Find("result_right")
	slot0.rightEmptyTF = slot0.rightPanelTF:Find("empty")

	setText(slot0.rightEmptyTF:Find("Text"), i18n("child_schedule_empty_tip"))

	slot0.rightContentTF = slot0.rightPanelTF:Find("content")
	slot0.buffUIList = UIItemList.New(slot0.rightContentTF:Find("buff_list"), slot0.rightContentTF:Find("buff_list/tpl"))
	slot0.avatarTF = slot0.rightContentTF:Find("avatar")
	slot0.avatarImage = slot0.avatarTF:Find("mask/Image")
	slot0.natureTF = slot0.rightContentTF:Find("nature/unlock")
	slot0.natureLockTF = slot0.rightContentTF:Find("nature/lock")

	setText(slot0.rightContentTF:Find("major_title/Text"), i18n("child_attr_name1"))
	setText(slot0.rightContentTF:Find("minor_title/Text"), i18n("child_attr_name2"))

	slot0.majorUIList = UIItemList.New(slot0.rightContentTF:Find("major"), slot0.rightContentTF:Find("major/tpl"))
	slot0.minorUIList = UIItemList.New(slot0.rightContentTF:Find("minor"), slot0.rightContentTF:Find("minor/tpl"))
	slot0.nextBtn = slot0.rightPanelTF:Find("next_btn")
	slot0.topPanel = EducateTopPanel.New(slot0.topTF:Find("top_right"), slot0.event)

	slot0.topPanel:Load()

	slot0.resPanel = EducateResPanel.New(slot0.topTF:Find("res"), slot0.event)

	slot0.resPanel:Load()
end

slot0_0.addListener = function(slot0_1)
	local slot2, slot3
	slot2 = slot0_1.topTF

	setActive(slot2:Find("clear_btn"), false)

	slot3 = slot0_1.topTF

	onButton(slot0_1, slot3:Find("clear_btn"), function ()
		slot0_1:clearLocalPlans()
		slot0_1.resPanel:ActionInvoke("Flush")
	end, SFX_PANEL)

	slot3 = slot0_1.selectPanelTF

	onButton(slot0_1, slot3:Find("index_btn"), function ()
		slot0_1:emit(EducateScheduleMediator.OPEN_FILTER_LAYER, {
			indexDatas = Clone(slot0_1.contextData.indexDatas) or {},
			callback = function (slot0)
				slot0_1.typeIndex = slot0.typeIndex
				slot0_1.costIndex = slot0.costIndex
				slot0_1.awardResIndex = slot0.awardResIndex
				slot0_1.awardNatureIndex = slot0.awardNatureIndex
				slot0_1.awardAttr1Index = slot0.awardAttr1Index
				slot0_1.awardAttr2Index = slot0.awardAttr2Index

				slot0_1:updateIndexDatas()
				slot0_1:updatePlanList()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.returnBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectCloseBtn, function ()
		slot0_1:closeSelectPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = nil

		table.insert(slot0, function (slot0_3)
			if slot0_1:haveEmpty() then
				slot0_1:emit(slot0_0.EDUCATE_ON_MSG_TIP, {
					content = i18n("child_schedule_sure_tip"),
					onYes = function ()
						slot1_2 = true
					end,
					onExit = function ()
						if slot1_2 then
							slot0_3()
						end
					end
				})
			else
				slot0_3()
			end
		end)
		table.insert(slot0, function (slot0_3)
			if getProxy(EducateProxy):GetCharData().site > 0 then
				slot0_1:emit(slot0_0.EDUCATE_ON_MSG_TIP, {
					content = i18n("child_schedule_sure_tip2"),
					onYes = function ()
						slot0_3()
					end
				})
			else
				slot0_3()
			end
		end)
		seriesAsync(slot0, function ()
			slot0_1:executePlans(slot0_1.skipToggleCom.isOn, slot0_1.skipEventToggleCom.isOn)
		end)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.skipToggle, function (slot0)
		PlayerPrefs.SetInt(EducateConst.SKIP_PLANS_ANIM_KEY .. "_" .. slot0_1.playerID, slot0 and 1 or 0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.skipEventToggle, function (slot0)
		PlayerPrefs.SetInt(EducateConst.SKIP_PLANS_EVENT_ANIM_KEY .. "_" .. slot0_1.playerID, slot0 and 1 or 0)
	end, SFX_PANEL)
end

slot0_0.haveEmpty = function(slot0)
	for slot4 = 1, 6 do
		for slot8 = 1, 3 do
			if slot0.gridData[slot4][slot8]:IsEmpty() then
				return true
			end
		end
	end

	return false
end

slot0_0.allEmpty = function(slot0)
	local slot9
	for slot4 = 1, 6 do
		for slot8 = 1, 3 do
			slot9 = slot0.gridData[slot4][slot8]

			if not slot9:IsEmpty() and not slot9:IsLock() then
				return false
			end
		end
	end

	return true
end

slot0_0.executePlans = function(slot0, slot1, slot2)
	slot0:emit(EducateScheduleMediator.GET_PLANS, {
		gridData = slot0.gridData,
		isSkip = slot1,
		isSkipEvent = slot2
	})
end

slot0_0.didEnter = function(slot0)
	slot0:updateBg()
	slot0:initTimeTitle()
	slot0:initTargetText()
	slot0:updateIndexDatas()
	slot0:initSchedulePanel()
	slot0:initSelectPlans()
	slot0:initResultPanel()
	slot0:checkTips()
	slot0:OverlayPanel(slot0.mainTF, {
		pbList = {
			slot0.mainTF:Find("bg")
		}
	})
	slot0:OverlayPanel(slot0.topTF, {
		groupDelta = 1
	})
end

slot0_0.checkTips = function(slot0)
	slot0.newUnlcokPlanIds = EducateTipHelper.GetPlanUnlockTipIds()

	if #slot0.newUnlcokPlanIds > 0 then
		slot0:emit(slot0_0.EDUCATE_ON_UNLOCK_TIP, {
			type = EducateUnlockTipLayer.UNLOCK_TYPE_PLAN,
			list = slot0.newUnlcokPlanIds
		})
	end
end

slot0_0.updateBg = function(slot0)
	setImageSprite(slot0.bgTF, LoadSprite("bg/" .. slot0.char:GetBGName()), false)
end

slot0_0.initTimeTitle = function(slot0)
	slot1 = EducateHelper.GetTimeAfterWeeks(slot0.curTime, 1)

	setText(slot0.monthText, EducateHelper.GetShowMonthNumber(slot1.month))
	setText(slot0.weekText, i18n("word_which_week", i18n("number_" .. slot1.week)))
end

slot0_0.initTargetText = function(slot0)
	local slot1, slot2
	slot0.showAttrSubtype = 0
	slot1 = slot0.educateProxy:GetTaskProxy()

	if not slot1:CanGetTargetAward() then
		setText(slot0.targetTF:Find("Text"), i18n("child_task_finish_all"))
		setActive(slot0.targetTF:Find("icon"), false)
	else
		slot2 = slot1:FilterByGroup(slot1:GetTargetTasksForShow())[1]

		if not slot2 then
			setActive(slot0.targetTF, false)
		end

		setText(slot0.targetTF:Find("Text"), slot2:getConfig("name"))

		if slot2:GetType() == EducateTask.TYPE_ATTR then
			setActive(slot0.targetTF:Find("icon"), true)

			slot0.showAttrSubtype = slot2:getConfig("sub_type")

			GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. (type(slot0.showAttrSubtype) == "string" and slot0.showAttrSubtype or slot0.showAttrSubtype[1]), slot0.targetTF:Find("icon"))
		else
			setActive(slot0.targetTF:Find("icon"), false)
		end
	end
end

slot0_0.updateIndexDatas = function(slot0)
	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.contextData.indexDatas.typeIndex = slot0.typeIndex
	slot0.contextData.indexDatas.costIndex = slot0.costIndex
	slot0.contextData.indexDatas.awardResIndex = slot0.awardResIndex
	slot0.contextData.indexDatas.awardNatureIndex = slot0.awardNatureIndex
	slot0.contextData.indexDatas.awardAttr1Index = slot0.awardAttr1Index
	slot0.contextData.indexDatas.awardAttr2Index = slot0.awardAttr2Index
end

slot0_0.initSchedulePanel = function(slot0_1)
	slot0_1.dayList:make(function (slot0, slot1, slot2)
		local slot8, slot9
		if slot0 == UIItemList.EventInit then
			local slot3_2, slot7_2
			slot3_2 = slot1 + 1
			slot2.name = tostring(slot3_2)
			slot7_2 = slot2:Find("title")

			GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot3_2, slot7_2, true)

			for slot7_2 = 1, 3 do
				slot8 = slot2:Find("cells"):GetChild(slot7_2 - 1)
				slot9 = slot0_1.planProxy:GetGridBgName(slot3_2, slot7_2)

				GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot9[1], slot8:Find("empty"), true)
				GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot9[2], slot8:Find("plan/name_bg"), true)
				onButton(slot0_1, slot8, function ()
					local slot0
					slot0 = slot0_1.gridData[slot3_2][slot7_2]

					if slot0:IsEvent() or slot0:IsEventOccupy() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("child_schedule_event_tip"))
					else
						slot0_1:openSelectPanel(slot3_2, slot7_2)
					end
				end, SFX_PANEL)
			end
		end

		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateDayGrids(slot1, slot2)
		end
	end)
	slot0_1.dayList:align(6)
end

slot0_0._updateGrid = function(slot0, slot1, slot2)
	setActive(slot1, not slot2:IsLock())

	if not slot2:IsLock() then
		setActive(slot1:Find("empty"), slot2:IsEmpty())

		slot1:GetComponent(typeof(Image)).enabled = not slot2:IsEmpty()

		setActive(slot1:Find("plan"), not slot2:IsEmpty())

		if slot2:IsPlan() or slot2:IsPlanOccupy() then
			LoadImageSpriteAsync("educateprops/" .. slot2.data:getConfig("icon"), "", slot1:Find("plan/icon"), true)
			setScrollText(slot1:Find("plan/name_bg/Text"), slot2.data:getConfig("name"))
		end

		if slot2:IsEvent() or slot2:IsEventOccupy() then
			LoadImageSpriteAsync("educateprops/" .. (slot2.data:getConfig("type_param")[1] or ""), "", slot1:Find("plan/icon"), true)
			setScrollText(slot1:Find("plan/name_bg/Text"), i18n("child_plan_event"))
		end
	end
end

slot0_0.updateDayGrids = function(slot0, slot1, slot2)
	slot3 = slot1 + 1

	for slot7 = 1, 3 do
		slot8 = slot2:Find("cells"):GetChild(slot7 - 1)
		slot8.name = tostring(slot7)

		slot0:_updateGrid(slot8, slot0.gridData[slot3][slot7])
	end
end

slot0_0.initSelectPlans = function(slot0_1)
	local slot1, slot5
	slot1 = slot0_1.plansView
	slot0_1.plansRect = slot1:GetComponent("LScrollRect")
	slot0_1.planCards = {}

	slot0_1.plansRect.onInitItem = function(slot0)
		slot0_1.planCards[slot0] = EducateSchedulePlanCard.New(slot0, slot0_1)
	end

	slot0_1.plansRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0_1.planCards[slot1]

		if not slot2 then
			slot0_1.planCards[slot1] = EducateSchedulePlanCard.New(slot1, slot0_1)
		end

		slot3 = slot0_1.showPlans[slot0 + 1]
		slot4 = 0
		slot5 = slot0_1.gridData[slot0_1.selectDay][slot0_1.selectIndex]

		if slot5 and slot5:IsPlanOccupy() or slot5:IsPlan() then
			slot4 = slot5.id
		end

		slot2:update(slot3, slot4)
	end

	slot0_1.plansRect.onReturnItem = function(slot0, slot1)
	end

	for slot4_1 = 1, 3 do
		slot5 = slot0_1.selectPanelTF
		slot5 = slot5:Find("day/cells")

		onButton(slot0_1, slot5:GetChild(slot4_1 - 1), function ()
			local slot0
			slot0 = slot0_1.gridData[slot0_1.selectDay][slot4_1]

			if slot0:IsEvent() or slot0:IsEventOccupy() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("child_schedule_event_tip"))
			else
				slot0_1.selectIndex = slot4_1

				slot0_1:updateSelectdDay()
				slot0_1:updatePlanList()
			end
		end, SFX_PANEL)
	end
end

slot0_0.openSelectPanel = function(slot0, slot1, slot2)
	LoadImageSpriteAsync("ui/educatescheduleui_atlas", slot1, slot0.selectPanelTF:Find("day/title"), true)
	setActive(slot0.selectPanelTF, true)
	setActive(slot0.scheduleTF, false)

	slot0.selectDay = slot1
	slot0.selectIndex = slot2

	slot0:updateSelectdDay()
	slot0:updatePlanList()
end

slot0_0.updateSelectdDay = function(slot0)
	local slot5
	for slot4 = 1, 3 do
		slot5 = slot0.selectPanelTF:Find("day/cells"):GetChild(slot4 - 1)
		slot7 = slot0.planProxy:GetGridBgName(slot0.selectDay, slot4)

		GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot7[1], slot5:Find("empty"), true)
		GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot7[2], slot5:Find("plan/name_bg"), true)
		setActive(slot5:Find("selected"), slot0.selectIndex == slot4)
		slot0:_updateGrid(slot5, slot0.gridData[slot0.selectDay][slot4])
	end
end

slot0_0.updatePlanList = function(slot0)
	if slot0.selectIndex ~= 0 then
		slot0.showPlans = slot0:filter(slot0.planProxy:GetShowPlans(slot0.char:GetNextWeekStage(), slot0.selectDay, slot0.selectIndex))

		slot0:sortPlans()
		slot0.plansRect:SetTotalCount(#slot0.showPlans, -1)
	end
end

slot0_0.sortPlans = function(slot0_1)
	table.sort(slot0_1.showPlans, CompareFuncs({
		function (slot0)
			return table.contains(slot0_1.newUnlcokPlanIds, slot0.id) and 0 or 1
		end,
		function (slot0)
			return slot0:IsMatchAttr(slot0_1.char) and 0 or 1
		end,
		function (slot0)
			return slot0:CheckResultBySubType(EducateConst.DROP_TYPE_ATTR, slot0_1.showAttrSubtype) and 0 or 1
		end,
		function (slot0)
			return -slot0:getConfig("rare")
		end,
		function (slot0)
			return slot0.id
		end
	}))

	slot0_1.newUnlcokPlanIds = {}
end

slot0_0.OnPlanCardClick = function(slot0, slot1)
	slot2, slot3 = slot0:CheckCondition(slot1)

	if slot2 then
		slot0:setGridDataForPlan(slot0.selectDay, slot0.selectIndex, EducateGrid.New({
			type = EducateGrid.TYPE_PLAN,
			id = slot1.id
		}))
		slot0:updateSelectdDay()
		slot0:updateResultPanel()
		slot0:closeSelectPanel()
	else
		pg.TipsMgr.GetInstance():ShowTips(slot3)
	end
end

slot0_0.filter = function(slot0_1, slot1)
	return underscore.select(slot1, function (slot0)
		return EducatePlanIndexConst.filterByType(slot0, slot0_1.typeIndex) and EducatePlanIndexConst.filterByCost(slot0, slot0_1.costIndex) and EducatePlanIndexConst.filterByAwardRes(slot0, slot0_1.awardResIndex) and EducatePlanIndexConst.filterByAwardNature(slot0, slot0_1.awardNatureIndex) and EducatePlanIndexConst.filterByAwardAttr1(slot0, slot0_1.awardAttr1Index) and EducatePlanIndexConst.filterByAwardAttr2(slot0, slot0_1.awardAttr2Index)
	end)
end

slot0_0.closeSelectPanel = function(slot0)
	setActive(slot0.selectPanelTF, false)
	setActive(slot0.scheduleTF, true)
	slot0.dayList:align(6)
end

slot0_0.CheckCondition = function(slot0, slot1)
	local slot2
	slot2 = slot0.gridData[slot0.selectDay][slot0.selectIndex]

	if slot2:IsEvent() or slot2:IsEventOccupy() then
		return false, i18n("child_schedule_event_tip")
	end

	slot3 = slot2.data
	slot4, slot5, slot6 = slot1:GetCost()

	if slot6 > 1 and not slot0:CheckRemainGrid(slot6, slot2.id) then
		return false, i18n("child_plan_check_tip1")
	end

	if not slot1:IsMatchAttr(slot0.char) then
		return false, i18n("child_plan_check_tip2")
	end

	if not slot1:IsInStage(slot0.char:GetNextWeekStage()) then
		return false, i18n("child_plan_check_tip6")
	end

	if not slot1:IsMatchPre(slot0.planProxy:GetHistoryCntById(slot1:getConfig("pre")[1])) then
		return false, i18n("child_plan_check_tip3")
	end

	slot8, slot9 = slot0:getPlansCost()
	slot10 = 0
	slot11 = 0

	if slot2:IsPlan() or slot2:IsPlanOccupy() then
		slot10, slot11 = slot3:GetCost()
	end

	if slot0.char.money < slot8 + slot4 - slot10 then
		return false, i18n("child_plan_check_tip4")
	end

	return true
end

slot0_0.CheckRemainGrid = function(slot0, slot1, slot2)
	local slot3, slot8
	slot3 = slot0.selectIndex + slot1 - 1

	if slot3 > 3 then
		return false
	end

	for slot7 = slot0.selectIndex + 1, slot3 do
		slot8 = slot0.gridData[slot0.selectDay][slot7]

		if not slot8:IsEmpty() and (not slot8:IsPlanOccupy() or slot8.id ~= slot2) then
			return false
		end
	end

	return true
end

slot0_0.showBuffBox = function(slot0, slot1)
	slot0:emit(slot0_0.EDUCATE_ON_ITEM, {
		drop = {
			number = 1,
			type = EducateConst.DROP_TYPE_BUFF,
			id = slot1
		}
	})
end

slot0_0.initResultPanel = function(slot0_1)
	local slot1, slot2, slot3, slot7, slot8, slot9
	slot0_1.resPanel:ActionInvoke("FlushAddValue", "", "")
	slot0_1.buffUIList:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			onButton(slot0_1, slot2, function ()
				slot0_1:showBuffBox(slot0_1.buffList[slot1_2 + 1].id)
			end, SFX_PANEL)
		end
	end)
	slot0_1.buffUIList:align(#slot0_1.buffList)

	slot1 = slot0_1.natureTF:Find("content")
	slot2 = slot0_1.avatarTF:Find("progress")
	slot3 = slot0_1.char:GetPaintingName()
	slot8 = slot3
	slot7 = true

	setImageSprite(slot0_1.avatarTF:Find("mask/Image"), LoadSprite("squareicon/" .. slot8), slot7)

	for slot7, slot8 in ipairs(slot0_1.natureIds) do
		slot9 = slot1:GetChild(slot7 - 1)

		setActive(slot9:Find("tip"), false)

		slot9.name = slot8

		setScrollText(slot9:Find("mask/Text"), pg.child_attr[slot8].name .. " " .. slot0_1.char:GetAttrById(slot8))
	end

	slot0_1.majorUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.majorIds[slot1 + 1]
			slot2.name = slot3

			GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot3, slot2:Find("icon"), true)
			setScrollText(slot2:Find("name_mask/name"), pg.child_attr[slot3].name)

			slot4 = slot0_1.char:GetAttrInfo(slot3)

			setText(slot2:Find("grade/Text"), slot4)
			setText(slot2:Find("before_value"), slot0_1.char:GetAttrById(slot3))
			setActive(slot2:Find("gradient"), false)
			setImageColor(slot2:Find("grade"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot4][2]))
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = tonumber(slot2.name)
			slot4 = slot0_1.char:GetAttrById(slot3)

			if slot0_1.attrResults and slot0_1.attrResults[slot3] then
				setActive(slot2:Find("gradient"), true)
				setImageColor(slot2:Find("arrow"), Color.NewHex("9efffe"))
				setText(slot2:Find("after_value"), setColorStr(slot4 + slot0_1.attrResults[slot3], "#9efffe"))
			else
				setActive(slot2:Find("gradient"), false)
				setImageColor(slot2:Find("arrow"), Color.NewHex("dddedf"))
				setText(slot2:Find("after_value"), setColorStr(slot4, "#ffffff"))
			end
		end
	end)
	slot0_1.minorUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.minorIds[slot1 + 1]
			slot2.name = slot3

			GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot3, slot2:Find("icon"), true)
			setText(slot2:Find("value"), slot0_1.char:GetAttrById(slot3))
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = tonumber(slot2.name)
			slot4 = slot0_1.char:GetAttrById(slot3)

			setText(slot2:Find("name"), pg.child_attr[slot3].name)

			if slot0_1.attrResults and slot0_1.attrResults[slot3] then
				slot4 = slot4 .. setColorStr("+" .. slot0_1.attrResults[slot3], "#9efffe")
			end

			setText(slot2:Find("value"), slot4)
		end
	end)

	slot0_1.resResult = {}
	slot0_1.attrResults = {}

	slot0_1:updateResultPanel()
end

slot0_0.updateResultPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot8, slot9
	slot1 = slot0_1:allEmpty()

	setActive(slot0_1.rightEmptyTF, slot1)
	setActive(slot0_1.rightContentTF, not slot1)

	if not slot1 then
		slot0_1.attrResults, slot0_1.resResult = slot0_1:getPlansResult()

		slot0_1.majorUIList:align(#slot0_1.majorIds)
		slot0_1.minorUIList:align(#slot0_1.minorIds)

		slot2, slot3 = slot0_1:getPlansCost()
		slot4 = slot0_1.resResult[EducateChar.RES_MONEY_ID]
		slot4 = slot4 or 0
		slot5 = slot0_1.resResult[EducateChar.RES_MOOD_ID]
		slot5 = slot5 or 0

		slot0_1.resPanel:ActionInvoke("FlushAddValue", slot5 - slot3 >= 0 and "+" .. slot5 - slot3 or slot5 - slot3, slot4 - slot2 >= 0 and "+" .. slot4 - slot2 or slot4 - slot2)

		slot8 = EducateHelper.IsShowNature()

		setActive(slot0_1.natureTF, slot8)
		setActive(slot0_1.natureLockTF, not slot8)

		if slot8 then
			slot9 = slot0_1.natureTF

			eachChild(slot9:Find("content"), function (slot0)
				local slot1, slot2
				slot1 = tonumber(slot0.name)

				if slot0_1.attrResults and slot0_1.attrResults[slot1] and slot0_1.attrResults[slot1] ~= 0 then
					slot2 = slot0_1.attrResults[slot1]

					setActive(slot0:Find("tip"), true)
					setImageColor(slot0:Find("tip"), Color.NewHex(slot2 > 0 and "39bfff" or "a9a9a9"))
					setText(slot0:Find("tip/Text"), (slot2 > 0 and "+" or "") .. slot2)
				else
					setActive(slot0:Find("tip"), false)
				end
			end)
		end
	end
end

slot0_0.getPlansResult = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.gridData) do
		for slot11, slot12 in ipairs(slot7) do
			if slot12:IsPlan() then
				for slot16, slot17 in ipairs(slot12.data:GetResult()) do
					if slot17[1] == EducateConst.DROP_TYPE_ATTR then
						slot1[slot17[2]] = (slot1[slot17[2]] or 0) + slot17[3]
					elseif slot17[1] == EducateConst.DROP_TYPE_RES then
						slot2[slot17[2]] = (slot2[slot17[2]] or 0) + slot17[3]
					end
				end
			end
		end
	end

	return slot1, slot2
end

slot0_0.getPlansCost = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = 0
	slot3 = {}

	for slot7, slot8 in pairs(slot0.gridData) do
		for slot12, slot13 in pairs(slot8) do
			if slot13:IsPlan() then
				slot14, slot15 = slot13.data:GetCost()
				slot1 = slot1 + slot14
				slot2 = slot2 + slot15
			end
		end
	end

	return slot1, slot2
end

slot0_0.getRemainGridCnt = function(slot0, slot1, slot2)
	local slot4
	slot4 = 1

	for slot8, slot9 in pairs(slot0.gridData[slot1]) do
		if slot2 < slot8 and slot9:IsEmpty() then
			slot4 = slot4 + 1
		end
	end

	return slot4
end

slot0_0.DoRecommend = function(slot0)
	local slot15
	slot1 = slot0.char:GetAttrSortIds()

	for slot5, slot6 in pairs(slot0.gridData) do
		for slot10, slot11 in pairs(slot6) do
			if slot11:IsEmpty() then
				slot12, slot13 = slot0:getPlansCost()
				slot15 = slot0.planProxy:GetRecommendPlan(slot5, slot10, slot0.char, slot12, slot13, slot0:getRemainGridCnt(slot5, slot10), slot1)

				if slot15 then
					slot0:setGridDataForPlan(slot5, slot10, EducateGrid.New({
						type = EducateGrid.TYPE_PLAN,
						id = slot15.id
					}))
				end
			end
		end
	end

	slot0:updateResultPanel()
	slot0:closeSelectPanel()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.selectPanelTF) then
		slot0:closeSelectPanel()
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
	local slot4
	slot0.topPanel:Destroy()

	slot0.topPanel = nil

	slot0.resPanel:Destroy()

	slot0.resPanel = nil

	slot0:UnOverlayPanel(slot0.mainTF, slot0._tf:Find("anim_root"))

	slot4 = slot0._tf
	slot5 = slot4
	slot4 = slot4.Find

	slot0:UnOverlayPanel(slot0.topTF, slot4(slot5, "anim_root"))

	for slot4, slot5 in pairs(slot0.planCards) do
		slot5:dispose()
	end
end

return slot0_0
