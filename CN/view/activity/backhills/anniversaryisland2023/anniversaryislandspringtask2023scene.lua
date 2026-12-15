slot0 = class("AnniversaryIslandSpringTask2023Scene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AnniversaryIslandSpringTask2023UI"
end

slot0.init = function(slot0_1)
	slot0_1.taskListRect = GetComponent(slot0_1._tf:Find("TaskList/ScrollView"), "LScrollRect")

	slot0_1.taskListRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateTaskListItem(slot0, slot1)
	end

	setText(slot0_1._tf:Find("Desc/Text"), i18n("springtask_tip"))
	setActive(slot0_1._tf:Find("Top/Help"), false)
end

slot0.BuildTaskVOs = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = getProxy(ActivityProxy)
	slot1 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)
	slot2 = slot1:GetUnlockTaskIds()
	slot3_1 = slot1:GetConfigID()
	slot0_1.activityId = slot3_1
	slot4_1 = getProxy(ActivityTaskProxy)
	slot4_1 = slot4_1:getTaskVOsByActId(slot3_1)
	slot0_1.lockTasks = {}
	slot0_1.taskVOs = _.map(slot2, function (slot0_2)
		local slot1
		slot1 = _.detect(slot4_1, function (slot0)
			return slot0:GetConfigID() == slot0_2
		end)

		if not slot1 then
			slot1 = ActivityTask.New(slot3_1, {
				id = slot0_2
			})
			slot0_1.lockTasks[slot1] = true
		end

		return slot1
	end)

	table.sort(slot0_1.taskVOs, CompareFuncs({
		function (slot0)
			return slot0:isOver() and 1 or 0
		end,
		function (slot0)
			return slot0_1.lockTasks[slot0] and 1 or 0
		end,
		function (slot0)
			return slot0:GetConfigID()
		end
	}))
end

slot0.UpdateTaskListItem = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7, slot9, slot11, slot12, slot15, slot4_1, slot8_1, slot10_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.taskVOs[slot1 + 1]
	slot6 = pg.task_data_template[slot4_1:GetConfigID()]
	slot7 = slot4_1:isFinish()
	slot8_1 = slot4_1:isOver()
	slot9 = slot4_1:isSubmit()
	slot10_1 = slot6.award_display
	slot11 = slot4_1:getProgress()
	slot12 = slot4_1:getTargetNumber()

	setActive(slot3:Find("Lock"), slot0_1.lockTasks[slot4_1])
	setText(slot3:Find("BG/Progress"), slot11 .. "/" .. slot12)
	setSlider(slot3:Find("BG/ProgressBar"), 0, slot12, slot11)
	changeToScrollText(slot3:Find("BG/Name/Text"), slot6.name)
	setActive(slot3:Find("BG/Go"), not slot8_1 and not slot7)

	slot15 = slot3

	setActive(slot3.Find(slot15, "BG/Commit"), not slot8_1 and slot7 and slot9)

	slot15 = slot3

	setActive(slot3.Find(slot15, "BG/Reward"), not slot8_1 and slot7 and not slot9)
	setActive(slot3:Find("BG/Got"), slot8_1)
	UIItemList.StaticAlign(slot3:Find("BG/Items"), slot3:Find("BG/Items"):GetChild(0), #slot10_1, function (slot0, slot1, slot2)
		local slot3, slot4_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot10_1[slot1 + 1]
		slot4_2 = {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}

		updateDrop(slot2:Find("Icon"), slot4_2)
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot4_2)
		end)
		setActive(slot2:Find("Completed"), slot8_1)
	end)
	onButton(slot0_1, slot3:Find("BG/Go"), function ()
		slot0_1:emit(AnniversaryIslandSpringTask2023Mediator.TASK_GO, {
			taskVO = slot4_1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot3:Find("BG/Commit"), function ()
		slot0_1:emit(AnniversaryIslandSpringTask2023Mediator.SHOW_SUBMIT_WINDOW, slot4_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot3:Find("BG/Reward"), function ()
		slot0_1:emit(AnniversaryIslandSpringTask2023Mediator.SUBMIT_TASK, slot4_1)
	end, SFX_PANEL)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("springtask_help")
		})
	end, SFX_PANEL)
	slot0_1:BuildTaskVOs()
	slot0_1:UpdateView()
end

slot0.UpdateView = function(slot0)
	slot0.taskListRect:SetTotalCount(#slot0.taskVOs)
end

slot0.willExit = function(slot0)
end

return slot0
