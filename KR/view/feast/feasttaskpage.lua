local slot0_0
slot0_0 = class("FeastTaskPage", import("view.base.BaseSubView"))
slot0_0.PAGE_PT = 1
slot0_0.PAGE_TASK = 2

slot0_0.getUIName = function(slot0)
	return "FeastTaskPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.getAllBtn = slot0._tf:Find("main/getall")
	slot0.getAllTip = slot0.getAllBtn:Find("tip")
	slot0.levelTxt = slot0._tf:Find("main/level/Text"):GetComponent(typeof(Text))
	slot0.progressTxt = slot0._tf:Find("main/level/value/Text"):GetComponent(typeof(Text))
	slot0.progress = slot0._tf:Find("main/level/progress/bar")
	slot0.lastAwardItem = slot0._tf:Find("main/level/item")
	slot0.lastAwardLvTxt = slot0.lastAwardItem:Find("lock/Text"):GetComponent(typeof(Text))

	setText(slot0.lastAwardItem:Find("get"), i18n("feast_task_pt_get"))
	setText(slot0.lastAwardItem:Find("got"), i18n("feast_task_pt_got"))
	setText(slot0._tf:Find("main/tip"), i18n("feast_click_to_close"))
	setText(slot0._tf:Find("main/level/value/label"), i18n("feast_task_pt_label"))

	slot1 = slot0._tf
	slot0.taskTip = slot1:Find("main/toggles/task/tip")
	slot0.toggles = {
		slot0._tf:Find("main/toggles/pt"),
		slot0._tf:Find("main/toggles/task")
	}
	slot0.scrollRects = {
		slot0._tf:Find("main/pt/scrollrect"):GetComponent("LScrollRect"),
		slot0._tf:Find("main/task/scrollrect"):GetComponent("LScrollRect")
	}
	slot0.cardCls = {
		FeastPtCard,
		FeastTaskCard
	}
	slot0.cards = {
		{},
		{}
	}
	slot0.counts = {
		0,
		0
	}

	slot0:AddListener()
end

slot0_0.AddListener = function(slot0_1)
	slot0_1:bind(FeastScene.ON_TASK_UPDATE, function (slot0)
		if slot0_1:isShowing() then
			slot0_1:GenTaskData()
			slot0_1:UpdateLevel()

			if slot0_1.page == slot0_0.PAGE_TASK then
				slot0_1:SwitchPage(slot0_1.page)
			end
		end
	end)
	slot0_1:bind(FeastScene.ON_ACT_UPDATE, function (slot0)
		if slot0_1:isShowing() then
			slot0_1:GenPtData()
			slot0_1:UpdateLevel()

			if slot0_1.page == slot0_0.PAGE_PT then
				slot0_1:SwitchPage(slot0_1.page)
			end
		end
	end)
end

slot0_0.OnInit = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.scrollRects) do
		slot5.onInitItem = function(slot0)
			slot0_1:OnInitItem(slot4_1, slot0)
		end

		slot5.onUpdateItem = function(slot0, slot1)
			slot0_1:OnUpdateItem(slot4_1, slot0, slot1)
		end
	end

	for slot4_1_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1_1)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getAllBtn, function ()
		if slot0_1.page == slot0_0.PAGE_TASK then
			slot0_1:GetAllForTask()
		elseif slot0_1.page == slot0_0.PAGE_PT then
			slot0_1:GetAllForPt()
		end
	end, SFX_PANEL)
end

slot0_0.UpdateGetAllTip = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(FeastProxy)
	slot3 = false

	if slot1 == slot0_0.PAGE_PT then
		slot3 = slot2:ShouldTipPt()
	elseif slot1 == slot0_0.PAGE_TASK then
		slot3 = slot2:ShouldTipFeastTask()
	end

	setActive(slot0.getAllTip, slot3)
	setActive(slot0.taskTip, slot2:ShouldTipFeastTask())
end

slot0_0.GetAllForTask = function(slot0)
	local slot1, slot8
	slot1 = {}
	slot2 = getProxy(TaskProxy)

	for slot6, slot7 in ipairs(slot0.taskList) do
		slot8 = slot2:getTaskById(slot7)

		if slot8 and slot8:isFinish() and not slot8:isReceive() then
			table.insert(slot1, slot8)
		end
	end

	if #slot1 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("faest_nothing_to_get"))

		return
	end

	slot0:emit(FeastMediator.ON_SUBMIT_ONE_KEY, slot1)
end

slot0_0.GetAllForPt = function(slot0)
	local slot1
	if not slot0.ptActData:CanGetAward() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("faest_nothing_to_get"))

		return
	end

	slot1 = slot0.ptActData:GetCurrTarget()

	slot0:emit(FeastMediator.EVENT_PT_OPERATION, {
		cmd = 4,
		activity_id = slot0.ptActData:GetId(),
		arg1 = slot1
	})
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.scrollRects[slot1]:SetTotalCount(slot0.counts[slot1] or 0)

	slot0.page = slot1

	slot0:UpdateGetAllTip(slot1)
	slot0:UpdateLevel()
end

slot0_0.UpdateLevel = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.ptActData:GetCurrLevel()
	slot0.levelTxt.text = slot1
	slot2 = 0
	slot3 = 0

	if not slot0.ptActData:IsMaxLevel() then
		slot4 = slot0.ptActData:GetPtTarget(slot1)
		slot3 = slot0.ptActData:GetNextLevelTarget() - slot4
		slot0.progressTxt.text = math.min(slot0.ptActData.count - slot4, slot3) .. "/" .. slot3
	else
		slot3 = 1
		slot2 = 1
		slot0.progressTxt.text = "MAX"
	end

	setFillAmount(slot0.progress, slot2 / slot3)

	slot4 = slot0.page == slot0_0.PAGE_PT

	setActive(slot0.lastAwardItem, slot4)

	if slot4 then
		slot0:UpdateLastAward()
	end
end

slot0_0.UpdateLastAward = function(slot0_1)
	local slot1, slot2_1, slot3_1, slot4_1
	slot1 = slot0_1.lastAwardItem:Find("award")
	slot2_1 = slot0_1.ptActData:GetLastAward()

	updateDrop(slot1, slot2_1)

	slot3_1 = slot0_1.ptActData.targets
	slot4_1 = slot0_1.ptActData:GetDroptItemState(#slot3_1)
	slot0_1.lastAwardLvTxt.text = i18n("feast_task_pt_level", #slot3_1)

	setActive(slot0_1.lastAwardItem:Find("lock"), slot4_1 == ActivityPtData.STATE_LOCK)
	setActive(slot0_1.lastAwardItem:Find("get"), slot4_1 == ActivityPtData.STATE_CAN_GET)
	setActive(slot0_1.lastAwardItem:Find("got"), slot4_1 == ActivityPtData.STATE_GOT)
	onButton(slot0_1, slot1, function ()
		local slot0
		if slot4_1 == ActivityPtData.STATE_CAN_GET then
			slot0 = slot0_1.ptActData:GetPtTarget(#slot3_1)

			slot0_1:emit(FeastMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptActData:GetId(),
				arg1 = slot0
			})
		else
			slot0_1:emit(BaseUI.ON_DROP, slot2_1)
		end
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:GenPtData()
	slot0:GenTaskData()
	triggerToggle(slot0.toggles[slot0_0.PAGE_PT], true)
end

slot0_0.GenPtData = function(slot0)
	slot0.ptActData = getProxy(FeastProxy):GetPtActData()
	slot0.counts[slot0_0.PAGE_PT] = #slot0.ptActData.targets
end

slot0_0.GenTaskData = function(slot0)
	local slot1_1
	slot1_1 = getProxy(FeastProxy)
	slot0.taskList = slot1_1:GetTaskList()
	slot1_1 = getProxy(TaskProxy)

	table.sort(slot0.taskList, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7
		slot2 = slot1_1:getTaskById(slot0)
		slot2 = slot2 or slot1_1:getFinishTaskById(slot0)
		slot3 = slot1_1:getTaskById(slot1)
		slot3 = slot3 or slot1_1:getFinishTaskById(slot1)
		slot4 = slot2:isReceive() and 1 or 0
		slot5 = slot3:isReceive() and 1 or 0

		if slot4 == slot5 then
			slot6 = slot2:IsActRoutineType() and 1 or 0
			slot7 = slot3:IsActRoutineType() and 1 or 0

			if slot6 == slot7 then
				return slot0 < slot1
			else
				return slot7 < slot6
			end
		else
			return slot4 < slot5
		end
	end)

	slot0.counts[slot0_0.PAGE_TASK] = #slot0.taskList
end

slot0_0.OnInitItem = function(slot0, slot1, slot2)
	slot0.cards[slot1][slot2] = slot0.cardCls[slot1].New(slot2, slot0)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0.cards[slot1][slot3]

	if not slot4 then
		slot0:OnInitItem(slot1, slot3)

		slot4 = slot0.cards[slot1][slot3]
	end

	slot5 = nil

	if slot1 == slot0_0.PAGE_PT then
		slot5 = slot0.ptActData
	elseif slot1 == slot0_0.PAGE_TASK then
		slot5 = slot0.taskList[slot2 + 1]
	end

	slot4:Flush(slot5, slot2 + 1)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
