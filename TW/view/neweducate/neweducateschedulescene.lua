local slot0_0
slot0_0 = class("NewEducateScheduleScene", import("view.newEducate.base.NewEducateBaseUI"))
slot0_0.PLAN_CNT = 5
slot0_0.TALENT_CNT = 4

slot0_0.getUIName = function(slot0)
	return "NewEducateScheduleUI"
end

slot0_0.init = function(slot0)
	local slot1, slot2, slot3
	slot0.rootTF = slot0._tf:Find("root")
	slot0.bgTF = slot0.rootTF:Find("bg")
	slot0.mainTF = slot0.rootTF:Find("main")
	slot0.leftTF = slot0.rootTF:Find("main/left")
	slot1 = slot0.leftTF:Find("title")
	slot0.titleRoundTF = slot1:Find("round_container/title_round")

	setText(slot1:Find("title_front"), i18n("child2_plan_title_front"))
	setText(slot1:Find("title_back"), i18n("child2_plan_title_back"))

	slot0.targetTF = slot0.leftTF:Find("target")

	slot0:InitPlanView()

	slot0.planCountTF = slot0.leftTF:Find("cell_title/Text")
	slot2 = slot0.leftTF:Find("cells")
	slot3 = slot0.leftTF:Find("cell_tpl")

	setActive(slot3, false)

	slot0.cells = {}

	for slot7 = 1, slot0_0.PLAN_CNT do
		slot0.cells[slot7] = {
			tf = cloneTplTo(slot3, slot2, slot7)
		}
	end

	slot0.rightTF = slot0.rootTF:Find("main/right")
	slot0.effectTF = slot0.rightTF:Find("effect")
	slot0.moneyTF = slot0.rightTF:Find("money")
	slot0.moodTF = slot0.rightTF:Find("mood")

	setText(slot0.rightTF:Find("attrs/attr_title/Text"), i18n("child2_attr_title"))

	slot0.attrsTF = slot0.rightTF:Find("attrs/attrs")

	setText(slot0.rightTF:Find("talent/talent_title/Text"), i18n("child2_talent_title"))

	slot0.talentsTF = slot0.rightTF:Find("talent/talents")
	slot0.statusTF = slot0.rightTF:Find("status")

	setText(slot0.statusTF:Find("status_title/Text"), i18n("child2_status_title"))

	slot0.tarotTF = slot0.rightTF:Find("tarot")

	setText(slot0.tarotTF:Find("title/Text"), i18n("child2_tarot_title"))

	slot0.tarotIconTF = slot0.tarotTF:Find("bg/icon")
	slot0.tarotNameTF = slot0.tarotTF:Find("bg/name")
	slot0.tarotEntryTF = slot0.tarotTF:Find("bg/entry")

	slot0:InitRightPanel()

	slot0.skipToggle = slot0.rightTF:Find("skip/skip_toggle")

	setText(slot0.rightTF:Find("skip/Text"), i18n("child_plan_skip"))

	slot0.skipToggleCom = slot0.skipToggle:GetComponent(typeof(Toggle))
	slot0.nextBtn = slot0.rightTF:Find("next")
	slot0.nextTempBtn = slot0.rightTF:Find("next_temp")
end

slot0_0.GetSkipLocalKey = function(slot0)
	return NewEducateConst.NEW_EDUCATE_SKIP_PLANS_ANIM .. "_" .. slot0.playerID .. "_" .. slot0.contextData.char.id
end

slot0_0.SetData = function(slot0)
	slot0.playerID = getProxy(PlayerProxy):getRawData().id
	slot0.planList = slot0.contextData.char:GetPlanList()
	slot0.attrIds = slot0.contextData.char:GetAttrIds()
	slot0.talents = slot0.contextData.char:GetTalentList()
	slot0.status = slot0.contextData.char:GetStatusList()
	slot0.unlockPlanNum = slot0.contextData.char:GetRoundData():getConfig("plan_num")
	slot0.moneyResId = slot0.contextData.char:GetResIdByType(NewEducateChar.RES_TYPE.MONEY)
	slot0.moodResId = slot0.contextData.char:GetResIdByType(NewEducateChar.RES_TYPE.MOOD)
	slot0.selectedCellIdx = 1
	slot0.discountInfos = slot0.contextData.char:GetPlanDiscountInfos()
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1.mainTF, {
		pbList = {
			slot0_1.mainTF:Find("bg")
		}
	})
	onButton(slot0_1, slot0_1.mainTF:Find("top/return_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.tarotTF:Find("bg"), function ()
		slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
			mediator = NewEducateTarotEntryMediator,
			viewComponent = NewEducateTarotEntryLayer
		}))
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.skipToggle, function (slot0)
		PlayerPrefs.SetInt(slot0_1:GetSkipLocalKey(), slot0 and 1 or 0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:OnClickNextBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextTempBtn, function ()
		slot0_1:OnClickNextBtn()
	end, SFX_PANEL)
	onScroll(slot0_1, slot0_1.statusTF:Find("status"), function (slot0)
		eachChild(slot0_1.statusUIList.container, function (slot0)
			triggerToggle(slot0, false)
		end)
	end)
	slot0_1:SetData()
	setActive(slot0_1.nextTempBtn, slot0_1.contextData.char:GetRoundData():NextIsTemp())
	triggerToggle(slot0_1.skipToggle, PlayerPrefs.GetInt(slot0_1:GetSkipLocalKey()) == 1)
	slot0_1:UpdateTitle()
	slot0_1:FlushPlanView()
	slot0_1:UpdateCells()

	slot0_1.isTarotChar = slot0_1.contextData.char:GetPermanentData():IsTarotType()

	setActive(slot0_1.tarotTF, slot0_1.isTarotChar)
	setActive(slot0_1.statusTF, not slot0_1.isTarotChar)
	slot0_1:FlushTarot()

	slot0_1.talentRoundIds = slot0_1.contextData.char:GetRoundData():GetTalentRoundIds()

	slot0_1.talentUIList:align(#slot0_1.talentRoundIds)
	slot0_1.statusUIList:align(#slot0_1.status)
	slot0_1:UpdateReuslt()
	slot0_1:CheckUpgradePlans()
end

slot0_0.CheckUpgradePlans = function(slot0_1)
	local slot1
	slot1 = underscore.select(slot0_1.planList, function (slot0)
		return slot0:GetNextId() and slot0_1.contextData.char:IsMatchComplex(slot0:getConfig("level_condition"))
	end)

	if #slot1 > 0 then
		local slot2_1
		slot2_1 = {}

		underscore.select(slot1, function (slot0)
			table.insert(slot2_1, slot0.id)
		end)
		slot0_1:emit(NewEducateScheduleMediator.ON_UPGRADE_PLANS, slot2_1)

		return
	end

	NewEducateGuideSequence.CheckGuide(slot0_1.__cname)
end

slot0_0.OnUpgradePlans = function(slot0)
	slot0.planList = getProxy(NewEducateProxy):GetCurChar():GetPlanList()

	slot0:FlushPlanView()
	NewEducateGuideSequence.CheckGuide(slot0.__cname)
end

slot0_0.InitPlanView = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.leftTF
	slot1 = slot1:Find("plan_view/content")
	slot2 = slot1:Find("tpl")

	setText(slot2:Find("condition/Text"), i18n("child2_plan_upgrade_condition"))

	slot0_1.planUIList = UIItemList.New(slot1, slot2)
	slot3 = slot0_1.planUIList

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePlan(slot1, slot2)
		end
	end)
end

slot0_0.InitRightPanel = function(slot0_1)
	local slot1, slot2, slot3
	slot3 = slot0_1.attrsTF
	slot0_1.attrUIList = UIItemList.New(slot0_1.attrsTF, slot3:Find("tpl"))
	slot1 = slot0_1.attrUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7, slot8, slot9, slot10
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.attrIds[slot1 + 1]
			slot4 = pg.child2_attr[slot3]

			LoadImageSpriteAsync("neweducateicon/" .. slot4.icon, "", slot2:Find("icon_bg/icon"))
			setScrollText(slot2:Find("name_mask/name"), slot4.name)
			setToggleEnabled(slot2, slot0_1.isTarotChar)

			if slot0_1.isTarotChar then
				setText(slot2:Find("info/content/name"), slot4.name)

				slot6, slot7 = NewEducateInfoPanel.GetArrtInfo(slot4.rank, slot0_1.contextData.char:GetAttr(slot3))

				setText(slot2:Find("info/content/value"), slot7)

				slot8 = slot0_1.contextData.char:GetBenefitData()
				slot9, slot10 = slot8:GetDisplayPctByDrop({
					type = NewEducateConst.DROP_TYPE.ATTR,
					id = slot3
				})

				setText(slot2:Find("info/content/desc"), i18n("child2_benefit_summary") .. slot9 .. "%" .. "\n" .. i18n("child2_benefit_summary2") .. slot10 .. "%")
			end
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAttr(slot1, slot2)
		end
	end)

	slot3 = slot0_1.talentsTF
	slot0_1.talentUIList = UIItemList.New(slot0_1.talentsTF, slot3:Find("tpl"))
	slot1 = slot0_1.talentUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:UpdateTalent(slot1, slot2)
		end
	end)

	slot1 = slot0_1.statusTF
	slot1 = slot1:Find("status/content/content")
	slot0_1.statusUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0_1.statusUIList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:UpdateStatus(slot1, slot2)
		end
	end)
end

slot0_0.UpdateTitle = function(slot0)
	if slot0.contextData.char:GetRoundData():IsEndless() then
		slot0:UpdateEndlessTitle()
	else
		slot0:UpdateNormalTitle()
	end

	setImageSprite(slot0.bgTF, LoadSprite("bg/" .. slot0.contextData.char:GetRoundData():getConfig("main_background")), false)
end

slot0_0.UpdateNormalTitle = function(slot0)
	local slot5
	slot2, slot3, slot4 = slot0.contextData.char:GetRoundData():GetProgressInfo()

	setText(slot0.titleRoundTF, slot2)
	setText(slot0.targetTF:Find("round"), i18n("child2_assess_round", slot3))

	slot5 = slot0.contextData.char:GetAttrSum()

	setText(slot0.targetTF:Find("target"), i18n("child2_schedule_target", slot5, slot4))
	setText(slot0.targetTF:Find("value"), (slot5 < slot4 and setColorStr(slot5, "#ff6767") or slot5) .. "/" .. slot4)
end

slot0_0.UpdateEndlessTitle = function(slot0)
	local slot5
	slot2, slot3, slot4 = slot0.contextData.char:GetRoundData():GetEndlessProgressInfos()

	setText(slot0.titleRoundTF, slot2)
	setText(slot0.targetTF:Find("round"), i18n("child2_assess_round", 0))

	slot5 = slot0.contextData.char:GetAttrSum()

	setText(slot0.targetTF:Find("target"), i18n("child2_schedule_target", slot5, slot4))
	setText(slot0.targetTF:Find("value"), (slot5 < slot4 and setColorStr(slot5, "#ff6767") or slot5) .. "/" .. slot4)
end

slot0_0.UpdateCells = function(slot0)
	for slot4, slot5 in ipairs(slot0.cells) do
		slot0:UpdateCell(slot4)
	end
end

slot0_0.UpdateCellReduce = function(slot0)
	for slot4, slot5 in ipairs(slot0.cells) do
		setActive(slot0.cells[slot4].tf:Find("unlock/reduce"), slot0.cells[slot4].plan and slot4 + 1 == slot0.selectedCellIdx)
	end
end

slot0_0.UpdateCell = function(slot0_1, slot1_1)
	local slot2, slot4, slot7, slot3_1
	slot2 = slot0_1.cells[slot1_1].tf
	slot3_1 = slot0_1.cells[slot1_1].plan
	slot2.name = slot1_1
	slot4 = slot1_1 <= slot0_1.unlockPlanNum

	setActive(slot2:Find("unlock"), slot4)
	setActive(slot2:Find("lock"), not slot4)

	if slot4 then
		setActive(slot2:Find("unlock/arrows"), false)
		setActive(slot2:Find("unlock/icon"), slot3_1)

		slot7 = slot2

		setActive(slot2.Find(slot7, "unlock/reduce"), slot3_1 and slot1_1 + 1 == slot0_1.selectedCellIdx)

		if slot3_1 then
			LoadImageSpriteAsync("neweducateicon/" .. slot3_1:getConfig("icon_square"), "", slot2:Find("unlock/icon"))
		end
	end

	onButton(slot0_1, slot2, function ()
		if slot3_1 and slot1_1 + 1 == slot0_1.selectedCellIdx then
			slot0_1.cells[slot1_1].plan = nil
			slot0_1.selectedCellIdx = math.max(slot0_1.selectedCellIdx - 1, 1)

			slot0_1:UpdateCell(slot1_1)
			slot0_1:UpdateCellReduce()
			slot0_1:UpdateReuslt()
		end
	end, SFX_PANEL)
end

slot0_0.UpdatePlan = function(slot0_1, slot1, slot2)
	local slot4, slot7, slot9, slot11, slot3_1, slot5_1, slot6_1, slot8_1
	slot3_1 = slot0_1.showList[slot1 + 1]
	slot4 = slot3_1:GetNextId()

	setText(slot2:Find("name"), slot3_1:getConfig("name"))
	onButton(slot0_1, slot2, function ()
		slot0_1:OnClickPlan(slot3_1)
	end, SFX_PANEL)
	LoadImageSpriteAsync("neweducateicon/" .. slot3_1:getConfig("icon_rectangle"), "", slot2:Find("icon"))

	slot5_1 = slot3_1:GetCostShowInfos()
	slot6_1 = slot3_1:GetCostWithBenefit(slot0_1.discountInfos)
	slot7 = UIItemList.New(slot2:Find("normal/cost"), slot2:Find("normal/cost/tpl"))

	slot7:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot5_1[slot1 + 1]

			NewEducateHelper.UpdateVectorItem(slot2, slot3, "-")

			slot4 = slot6_1[slot1 + 1]

			if slot4.number ~= slot3.number then
				setText(slot2:Find("value"), "-" .. slot3.number .. ("(" .. slot4.number .. ")"))
			end
		end
	end)
	slot7:align(#slot5_1)
	LoadImageSpriteAsync("ui/neweducatescheduleui_atlas", slot3_1:GetAwardBg(), slot2:Find("normal/award"))

	slot8_1 = slot3_1:GetAwardShowInfos()
	slot9 = UIItemList.New(slot2:Find("normal/award"), slot2:Find("normal/award/tpl"))

	slot9:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot8_1[slot1 + 1]

			NewEducateHelper.UpdateVectorItem(slot2, slot3, slot3.number > 0 and "+" or "")
		end
	end)
	slot9:align(#slot8_1)
	setActive(slot2:Find("toggle"), slot4)

	if slot4 then
		local slot10_1
		slot10_1 = slot3_1:getConfig("condition_desc")
		slot11 = UIItemList.New(slot2:Find("condition/conditions"), slot2:Find("condition/conditions/tpl"))

		slot11:make(function (slot0, slot1, slot2)
			local slot3, slot5
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot10_1[slot1 + 1]
				slot5 = slot3[2]

				if not slot0_1.contextData.char:LogicalOperator({
					operator = "||",
					conditions = slot3[1]
				}) then
					slot5 = string.gsub(slot5, "f7f7f7", "ff6767")
				end

				setText(slot2:Find("name"), slot5)
				setActive(slot2:Find("icon"), false)
				setActive(slot2:Find("value"), false)
			end
		end)
		slot11:align(#slot10_1)
	end
end

slot0_0.OnClickPlan = function(slot0_1, slot1_1)
	if slot0_1.unlockPlanNum < slot0_1.selectedCellIdx then
		return
	end

	seriesAsync({
		function (slot0)
			local slot1, slot2, slot3
			slot1, slot2, slot3 = slot0_1:CalcPlanResult(slot1_1)

			if slot0_1.contextData.char:GetRes(slot0_1.moneyResId) + slot0_1.moneyResult + slot1 < 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("child_plan_check_tip4"))

				return
			end

			slot0()
		end
	}, function ()
		slot0_1.cells[slot0_1.selectedCellIdx].plan = slot1_1

		slot0_1:UpdateCell(slot0_1.selectedCellIdx)

		slot0_1.selectedCellIdx = slot0_1.selectedCellIdx + 1

		slot0_1:UpdateCellReduce()
		slot0_1:UpdateReuslt()
	end)
end

slot0_0.FlushPlanView = function(slot0)
	slot0.showList = underscore.select(slot0.planList, function (slot0)
		return slot0:IsShow()
	end)

	slot0.planUIList:align(#slot0.showList)
end

slot0_0.FlushTarot = function(slot0)
	slot0.tarotId = slot0.contextData.char:GetTarotId()

	setActive(slot0.tarotIconTF, slot0.tarotId)

	if slot0.tarotId then
		LoadImageSpriteAsync("neweducateicon/" .. pg.child2_benefit_list[slot0.tarotId].item_icon_little, "", slot0.tarotIconTF)
	end

	setText(slot0.tarotNameTF, slot0.tarotId and pg.child2_benefit_list[slot0.tarotId].name or "EMPTY")

	slot0.entries = slot0.contextData.char:GetBenefitData():GetListByType(NewEducateBuff.TYPE.ENTRY)

	setText(slot0.tarotEntryTF, i18n("child2_entry_summary") .. #slot0.entries)
end

slot0_0.UpdateEffect = function(slot0, slot1)
	setText(slot0.effectTF, string.gsub("$1", "$1", i18n("child2_mood_desc" .. slot0.contextData.char:GetMoodStage(slot1))))
end

slot0_0.UpdateTalent = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.talents[slot1 + 1]

	setActive(slot2:Find("unlock"), slot3)
	setActive(slot2:Find("lock"), not slot3)
	setImageAlpha(slot2, slot3 and 1 or 0.4)

	if slot3 then
		LoadImageSpriteAsync("neweducateicon/" .. slot3:getConfig("item_icon_little"), "", slot2:Find("unlock/icon"))
		setText(slot2:Find("unlock/name"), shortenString(slot3:getConfig("name"), 5))
		setText(slot2:Find("unlock/info/content/name"), slot3:getConfig("name"))
		setText(slot2:Find("unlock/info/content/desc"), slot3:getConfig("desc"))
	end
end

slot0_0.UpdateStatus = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot0.status[slot1 + 1]

	LoadImageSpriteAsync("neweducateicon/" .. slot3:getConfig("item_icon"), "", slot2:Find("icon"))

	slot5 = slot3:GetEndRound() - slot0.contextData.char:GetRoundData().round

	setText(slot2:Find("time/Text"), slot3:getConfig("during_time") == -1 and i18n("child2_status_time2") or i18n("child2_status_time1", slot5))
	setText(slot2:Find("info/content/name"), slot3:getConfig("name"))
	setText(slot2:Find("info/content/desc"), slot3:getConfig("desc"))
end

slot0_0.CalcPlanResult = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot2_1 = 0
	slot3_1 = 0

	underscore.each(slot1:GetCostWithBenefit(slot0_1.discountInfos), function (slot0_2)
		switch(slot0_2.type, {
			[NewEducateConst.DROP_TYPE.RES] = function ()
				if slot0_2.id == slot0_1.moneyResId then
					slot2_1 = slot2_1 + slot0_2.number
				elseif slot0_2.id == slot0_1.moodResId then
					slot3_1 = slot3_1 + slot0_2.number
				end
			end
		})
	end)

	slot4_1 = 0
	slot5_1 = 0
	slot6_1 = {}

	underscore.each(slot1:GetAwardShowInfos(), function (slot0_2)
		switch(slot0_2.type, {
			[NewEducateConst.DROP_TYPE.RES] = function ()
				if slot0_2.id == slot0_1.moneyResId then
					slot4_1 = slot4_1 + slot0_2.number
				elseif slot0_2.id == slot0_1.moodResId then
					slot5_1 = slot5_1 + slot0_2.number
				end
			end,
			[NewEducateConst.DROP_TYPE.ATTR] = function ()
				if not slot6_1[slot0_2.id] then
					slot6_1[slot0_2.id] = 0
				end

				slot6_1[slot0_2.id] = slot6_1[slot0_2.id] + slot0_2.number
			end
		})
	end)

	return slot4_1 - slot2_1, slot5_1 - slot3_1, slot6_1
end

slot0_0.CalcCurResult = function(slot0_1)
	slot0_1.attrResult = {}
	slot0_1.moneyResult = 0
	slot0_1.moodResult = 0

	underscore.each(slot0_1.cells, function (slot0)
		local slot1, slot2, slot3
		if slot0.plan then
			slot1, slot2, slot3 = slot0_1:CalcPlanResult(slot0.plan)
			slot0_1.moneyResult = slot0_1.moneyResult + slot1
			slot0_1.moodResult = slot0_1.moodResult + slot2

			for slot7, slot8 in pairs(slot3) do
				if not slot0_1.attrResult[slot7] then
					slot0_1.attrResult[slot7] = 0
				end

				slot0_1.attrResult[slot7] = slot0_1.attrResult[slot7] + slot8
			end
		end
	end)
end

slot0_0.GetColor = function(slot0, slot1)
	if slot1 == 0 then
		return "ffffff"
	else
		return slot1 > 0 and "2df7bc" or "ff6767"
	end
end

slot0_0.UpdateAttr = function(slot0, slot1, slot2)
	local slot4, slot7
	slot3 = slot0.attrIds[slot1 + 1]
	slot4 = slot0.contextData.char:GetAttr(slot3)
	slot5, slot6 = NewEducateInfoPanel.GetArrtInfo(pg.child2_attr[slot3].rank, slot4)

	setText(slot2:Find("rank/Text"), slot5)
	setImageColor(slot2:Find("rank"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot5][2]))
	setText(slot2:Find("before_value"), slot4)

	slot7 = slot0.attrResult[slot3]
	slot7 = slot7 or 0

	setText(slot2:Find("after_value"), slot4 + slot7)

	slot8 = slot0:GetColor(slot7)

	setImageColor(slot2:Find("arrow"), Color.NewHex(slot8))
	setTextColor(slot2:Find("after_value"), Color.NewHex(slot8))
end

slot0_0.UpdateReuslt = function(slot0)
	slot0.selectedCnt = underscore.reduce(slot0.cells, 0, function (slot0, slot1)
		return slot0 + (slot1.plan and 1 or 0)
	end)

	setText(slot0.planCountTF, slot0.selectedCnt .. "/" .. slot0.unlockPlanNum)
	slot0:CalcCurResult()

	slot1 = slot0.contextData.char:GetRes(slot0.moneyResId)

	setText(slot0.moneyTF:Find("before_value"), slot1)
	setText(slot0.moneyTF:Find("after_value"), slot1 + slot0.moneyResult)

	slot2 = slot0:GetColor(slot0.moneyResult)

	setImageColor(slot0.moneyTF:Find("arrow"), Color.NewHex(slot2))
	setTextColor(slot0.moneyTF:Find("after_value"), Color.NewHex(slot2))

	slot3 = slot0.contextData.char:GetRes(slot0.moodResId)

	setText(slot0.moodTF:Find("before_value"), slot3)

	slot4 = math.min(pg.child2_resource[slot0.moodResId].max_value, math.max(pg.child2_resource[slot0.moodResId].min_value, slot3 + slot0.moodResult))

	setText(slot0.moodTF:Find("after_value"), slot4)

	slot5 = slot0:GetColor(slot0.moodResult)

	setImageColor(slot0.moodTF:Find("arrow"), Color.NewHex(slot5))
	setTextColor(slot0.moodTF:Find("after_value"), Color.NewHex(slot5))
	slot0:UpdateEffect(slot4)
	slot0.attrUIList:align(#slot0.attrIds)
end

slot0_0.SetScheduleData = function(slot0, slot1)
	slot0.contextData.scheduleDataTable.OnScheduleDone = slot1
end

slot0_0.OnClickNextBtn = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = {}
	slot2_1 = ""
	slot3 = false

	if slot0_1.selectedCnt < slot0_1.unlockPlanNum then
		slot2_1 = i18n("child2_schedule_sure_tip")
		slot3 = true
	end

	if slot0_1.contextData.char:GetPoint() > 0 then
		slot2_1 = slot3 and i18n("child2_schedule_sure_tip3") or i18n("child2_schedule_sure_tip2")
	end

	table.insert(slot1, function (slot0)
		if slot2_1 ~= "" then
			slot0_1:emit(slot0_0.ON_BOX, {
				content = slot2_1,
				onYes = slot0
			})
		else
			slot0()
		end
	end)
	seriesAsync(slot1, function ()
		slot0_1:emit(NewEducateScheduleMediator.ON_SELECTED_PLANS, slot0_1.skipToggleCom.isOn, slot0_1.cells)
	end)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.mainTF, slot0.rootTF)
end

return slot0_0
