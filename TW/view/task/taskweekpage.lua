local slot0_0
slot0_0 = class("TaskWeekPage", import(".TaskCommonPage"))
slot0_0.WEEK_TASK_TYPE_COMMON = 1
slot0_0.WEEK_TASK_TYPE_PT = 2

slot0_0.getUIName = function(slot0)
	return "TaskListForWeekPage"
end

slot0_0.RefreshWeekProgress = function(slot0)
	slot0:UpdateWeekProgress(slot0.contextData.weekTaskProgressInfo)
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnLoaded(slot0_1)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("task_progress")

	setActive(slot1, true)
	setText(slot1:Find("title"), i18n("week_task_title_label"))

	slot0_1.awardPreviewBtn = slot1:Find("award_preview")
	slot3 = slot0_1.awardPreviewBtn

	setText(slot3:Find("Text"), i18n("week_task_award_preview_label"))

	slot2 = slot1:Find("phase/Text")
	slot0_1.phaseTxt = slot2:GetComponent(typeof(Text))
	slot2 = slot1:Find("slider")
	slot0_1.progressSlider = slot2:GetComponent(typeof(Slider))
	slot2 = slot1:Find("slider/Text")
	slot0_1.progressTxt = slot2:GetComponent(typeof(Text))
	slot0_1.awardList = UIItemList.New(slot1:Find("awards"), slot1:Find("awards/itemtpl"))
	slot0_1.getBtn = slot1:Find("get_btn")
	slot2 = slot0_1.getBtn
	slot0_1.getBtnEnableTF = slot2:Find("enable")
	slot2 = slot0_1.getBtn
	slot0_1.getBtnDisableTF = slot2:Find("disable")
	slot0_1.tip = slot1:Find("tip")

	onButton(slot0_1, slot0_1.awardPreviewBtn, function ()
		slot0_1.contextData.ptAwardWindow:ExecuteAction("Display", slot0_1.contextData.weekTaskProgressInfo:GetAllPhaseDrops())
	end, SFX_PANEL)
end

slot0_0.onUpdateTask = function(slot0, slot1, slot2)
	slot0_0.super.onUpdateTask(slot0, slot1, slot2)

	slot2.name = slot0.taskCards[slot2].taskVO.id
end

slot0_0.Update = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot5
	if slot0_1.contextData.weekTaskProgressInfo:ReachMaxPt() and slot0_1:isShowing() then
		slot5 = pg.UIMgr.GetInstance()

		slot5:LoadingOn(false)
		slot0_1:DoDisablePtTaskAnim(function ()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:Flush(slot2_1)

			if slot3_1 then
				slot3_1(slot0_1.taskVOs or {})
			end
		end)
	elseif TaskScene.IsPassScenario() then
		slot0_1:Flush(slot2_1)

		if slot3_1 then
			slot3_1(slot0_1.taskVOs or {})
		end
	else
		setActive(slot0_1._tf, false)

		if slot3_1 then
			slot3_1({})
		end
	end
end

slot0_0.DoDisablePtTaskAnim = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot2_1
	slot2_1 = function(slot0_2, slot1_2)
		slot0_2:DoSubmitAnim(function ()
			setActive(slot0_2._go, false)
			slot1_2()
		end)
	end

	slot0_1._scrollView.enabled = false
	slot3 = {}
	slot4 = ipairs
	slot5 = slot0_1.taskVOs or {}

	for slot7, slot8 in slot4(slot5) do
		if slot8.isWeekTask then
			local slot9_1
			slot9_1 = slot0_1:GetCard(slot8.id)

			if slot9_1 then
				table.insert(slot3, function (slot0)
					slot2_1(slot9_1, slot0)
				end)
			end
		end
	end

	seriesAsync(slot3, function ()
		slot0_1._scrollView.enabled = true

		slot1_1()
	end)
end

slot0_0.GetCard = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.taskCards) do
		if slot6.taskVO.id == slot1 then
			return slot6
		end
	end

	return nil
end

slot0_0.Flush = function(slot0, slot1)
	local slot2
	slot0.taskVOs = {}
	slot2 = slot0.contextData.weekTaskProgressInfo

	slot0:UpdateWeekProgress(slot2)

	if not slot2:ReachMaxPt() then
		for slot7, slot8 in pairs(slot2:GetSubTasks()) do
			table.insert(slot0.taskVOs, slot8)
		end
	end

	for slot7, slot8 in pairs(slot0.contextData.taskVOsById) do
		if slot8:ShowOnTaskScene() and slot1[slot8:GetRealType()] then
			table.insert(slot0.taskVOs, slot8)
		end
	end

	table.sort(slot0.taskVOs, CompareFuncs({
		function (slot0)
			return -slot0:getTaskStatus(slot0)
		end,
		function (slot0)
			return pg.NewGuideMgr.GetInstance():IsBusy() and slot0.id == getDorm3dGameset("drom3d_weekly_task")[1] and 0 or 1
		end,
		function (slot0)
			return slot0.isWeekTask and 1 or 0
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0:Show()

	slot0._scrollView.enabled = true

	slot0._scrollView:SetTotalCount(#slot0.taskVOs, -1)
end

slot0_0.UpdateWeekProgress = function(slot0_1, slot1)
	local slot2, slot3, slot4_1
	slot0_1:UpdateWeekProgressGetBtn(slot1)

	slot0_1.phaseTxt.text = slot1:GetPhase() .. "/" .. slot1:GetTotalPhase()
	slot2 = slot1:GetProgress()
	slot3 = slot1:GetTarget()
	slot0_1.progressSlider.value = slot2 / slot3
	slot0_1.progressTxt.text = slot2 .. "/" .. slot3
	slot4_1 = slot1:GetDropList()

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot4_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(TaskMediator.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.awardList:align(#slot4_1)
end

slot0_0.UpdateWeekProgressGetBtn = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1:CanUpgrade()

	setGray(slot0_1.getBtn, not slot2_1, false)
	setActive(slot0_1.getBtnEnableTF, slot2_1)
	setActive(slot0_1.getBtnDisableTF, not slot2_1)
	setActive(slot0_1.tip, slot2_1)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0
		if slot2_1 then
			slot0 = slot0_1

			slot0:JudgeOverflow(slot1_1, function ()
				slot0_1:emit(TaskMediator.ON_SUBMIT_WEEK_PROGREE)
			end)
		end
	end, SFX_PANEL)
end

slot0_0.JudgeOverflow = function(slot0, slot1, slot2)
	local slot9
	slot3 = getProxy(PlayerProxy):getRawData()
	slot7, slot8 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1:GetDropList())

	if slot7 then
		slot9 = pg.MsgboxMgr.GetInstance()

		slot9:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("award_max_warning"),
			items = slot8,
			onYes = slot2
		})
	else
		slot2()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0._scrollView.onValueChanged:RemoveAllListeners()
end

slot0_0.RefreshWeekTaskPageBefore = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetCard(slot1)

	if slot2 then
		setActive(slot2._go, false)
	end
end

return slot0_0
