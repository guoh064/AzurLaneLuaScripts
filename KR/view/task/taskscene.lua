local slot0_0, slot1_0
slot0_0 = class("TaskScene", import("..base.BaseUI"))
slot0_0.PAGE_TYPE_SCENARIO = "scenario"
slot0_0.PAGE_TYPE_BRANCH = "branch"
slot0_0.PAGE_TYPE_ROUTINE = "routine"
slot0_0.PAGE_TYPE_WEEKLY = "weekly"
slot0_0.PAGE_TYPE_ALL = "all"
slot0_0.PAGE_TYPE_ACT = "activity"
slot1_0 = {
	[slot0_0.PAGE_TYPE_SCENARIO] = {
		[1.0] = true
	},
	[slot0_0.PAGE_TYPE_BRANCH] = {
		nil,
		true,
		nil,
		nil,
		true,
		true
	},
	[slot0_0.PAGE_TYPE_ROUTINE] = {
		[3.0] = true,
		[36.0] = true
	},
	[slot0_0.PAGE_TYPE_WEEKLY] = {
		[4.0] = true,
		[13.0] = true
	},
	[slot0_0.PAGE_TYPE_ALL] = {
		true,
		true,
		true,
		true,
		true,
		true,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		true,
		[36.0] = true,
		[26.0] = true
	},
	[slot0_0.PAGE_TYPE_ACT] = {
		[36.0] = true,
		[6.0] = true,
		[26.0] = true,
		[16.0] = true
	}
}

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/taskui_atlas",
		"ui/iconcolorful",
		"ui/TaskEmptyListUI",
		"ui/TaskListPage",
		"ui/TaskListForWeekPage",
		"ui/ActivitybonusWindow"
	}

	table.insertto(slot1, slot0:GetTaskResourceList())

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.GetTaskResourceList = function(slot0)
	local slot1, slot2, slot8, slot16
	slot1 = {}
	slot2 = getProxy(TaskProxy)

	for slot6, slot7 in ipairs(slot2:getTasks()) do
		slot8 = slot0:GetTaskResource(slot7)

		if slot8 and not table.contains(slot1, slot8) then
			table.insert(slot1, slot8)
		end
	end

	for slot6, slot7 in ipairs(slot2:getFinishTasks()) do
		slot8 = slot0:GetTaskResource(slot7)

		if slot8 and not table.contains(slot1, slot8) then
			table.insert(slot1, slot8)
		end
	end

	for slot8, slot9 in ipairs(getProxy(AvatarFrameProxy):getAllAvatarFrame()) do
		for slot14, slot15 in ipairs(slot9.tasks) do
			slot16 = slot0:GetTaskResource(slot15)

			if slot16 and not table.contains(slot1, slot16) then
				table.insert(slot1, slot16)
			end
		end
	end

	return slot1
end

slot0_0.GetTaskResource = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getConfig("story_id")

	if slot2 and slot2 ~= "" then
		slot3 = slot1:getConfig("story_icon")

		if not slot3 or slot3 == "" then
			return "memoryicon/task_icon_default"
		else
			return "shipmodels/" .. slot3
		end
	end
end

slot0_0.getUIName = function(slot0)
	return "TaskScene"
end

slot0_0.setTaskVOs = function(slot0, slot1)
	slot0.contextData.taskVOsById = slot1
end

slot0_0.SetWeekTaskProgressInfo = function(slot0, slot1)
	slot0.contextData.weekTaskProgressInfo = slot1
end

slot0_0.init = function(slot0)
	slot0._topPanel = slot0._tf:Find("blur_panel/adapt/top")
	slot0._backBtn = slot0._topPanel:Find("back_btn")
	slot0._leftLength = slot0._tf:Find("blur_panel/adapt/left_length")
	slot0._tagRoot = slot0._tf:Find("blur_panel/adapt/left_length/frame/tagRoot")
	slot0.taskIconTpl = slot0._tf:Find("taskTagOb/task_icon_default")
	slot0.weekTip = slot0._tagRoot:Find("weekly/tip")
	slot0.oneStepBtn = slot0._tf:Find("blur_panel/adapt/top/GetAllButton")
	slot0.contextData.viewComponent = slot0
	slot0.pageTF = slot0._tf:Find("pages")
end

slot0_0.IsNewStyleTime = function()
	return pg.TimeMgr.GetInstance():parseTimeFromConfig({
		{
			2021,
			6,
			21
		},
		{
			0,
			0,
			0
		}
	}) <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.IsPassScenario = function()
	local slot2
	slot0 = pg.gameset.task_first_daily_pre_id.key_value
	slot1 = getProxy(TaskProxy)
	slot2 = _.select(_.values(slot1:getData()), function (slot0)
		return slot0:getConfig("type") == 1
	end)

	if #slot2 > 0 then
		table.sort(slot2, function (slot0, slot1)
			return slot0.id < slot1.id
		end)

		return slot0 < slot2[1].id
	else
		return true
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot5, slot7, slot8, slot6_1
	slot1 = TaskCommonPage.New(slot0_1.pageTF, slot0_1.event, slot0_1.contextData)
	slot0_1.emptyPage = TaskEmptyListPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.pages = {
		[slot0_0.PAGE_TYPE_SCENARIO] = slot1,
		[slot0_0.PAGE_TYPE_BRANCH] = slot1,
		[slot0_0.PAGE_TYPE_ROUTINE] = slot1,
		[slot0_0.PAGE_TYPE_WEEKLY] = slot0_0.IsNewStyleTime() and not slot0_1.contextData.weekTaskProgressInfo:IsMaximum() and TaskWeekPage.New(slot0_1.pageTF, slot0_1.event, slot0_1.contextData) or slot1,
		[slot0_0.PAGE_TYPE_ALL] = slot1,
		[slot0_0.PAGE_TYPE_ACT] = slot1
	}
	slot0_1.contextData.ptAwardWindow = TaskPtAwardPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	onButton(slot0_1, slot0_1._backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	setActive(slot0_1._tf:Find("stamp"), getProxy(TaskProxy):mingshiTouchFlagEnabled())

	if LOCK_CLICK_MINGSHI then
		setActive(slot0_1._tf:Find("stamp"), false)
	end

	slot5 = slot0_1._tf

	slot6_1 = function()
		getProxy(TaskProxy):dealMingshiTouchFlag(5)
	end

	slot7 = SFX_CONFIRM

	onButton(slot0_1, slot5:Find("stamp"), slot6_1, slot7)

	slot0_1.toggles = {}

	for slot6_1, slot7 in pairs(slot1_0) do
		slot8 = slot0_1._tagRoot
		slot8 = slot8:Find(slot6_1)

		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				slot0_1:UpdatePage(slot6_1)
			end
		end, SFX_PANEL)

		slot0_1.toggles[slot6_1] = slot8
	end

	slot3 = slot0_1.toggles[slot0_1.contextData.page or slot0_0.PAGE_TYPE_ALL]

	if slot0_1.toggles and slot3 then
		triggerToggle(slot3, true)
	end

	slot0_1:UpdateWeekTip()
end

slot0_0.refreshPage = function(slot0)
	slot0:UpdatePage(slot0._currentToggleType)
end

slot0_0.UpdatePage = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	slot2 = slot1_0[slot1]

	slot3_1 = function(slot0, slot1)
		if #slot1 <= 0 then
			slot0_1.emptyPage:ExecuteAction("ShowOrHide", true)
		elseif #slot1 > 0 and slot0_1.emptyPage:GetLoaded() then
			slot0_1.emptyPage:ExecuteAction("ShowOrHide", false)
		end

		slot0_1:updateOneStepBtn(slot0)
	end

	if slot0_1._currentToggleType and slot0_1._currentToggleType ~= slot1 then
		slot0_1.pages[slot0_1._currentToggleType]:ExecuteAction("Hide")
	end

	slot4_1 = slot0_1.pages[slot1]

	slot4_1:ExecuteAction("Update", slot1, slot2, function (slot0)
		slot3_1(slot4_1, slot0)
	end)

	slot0_1._currentToggleType = slot1
	slot0_1.contextData.page = slot1
end

slot0_0.addTask = function(slot0, slot1)
	slot0.contextData.taskVOsById[slot1.id] = slot1

	slot0:UpdatePage(slot0._currentToggleType)
end

slot0_0.removeTask = function(slot0, slot1)
	slot0.contextData.taskVOsById[slot1.id] = nil

	slot0:UpdatePage(slot0._currentToggleType)
end

slot0_0.updateTask = function(slot0, slot1)
	slot0:addTask(slot1)
end

slot0_0.ResetWeekTaskPage = function(slot0)
	local slot1
	slot1 = slot0.pages[slot0_0.PAGE_TYPE_WEEKLY]

	if slot0_0.IsNewStyleTime() and isa(slot1, TaskCommonPage) then
		if slot1:GetLoaded() and slot1:isShowing() then
			slot1:Hide()
		end

		slot0.pages[slot0_0.PAGE_TYPE_WEEKLY] = TaskWeekPage.New(slot0.pageTF, slot0.event, slot0.contextData)
	end

	slot0:RefreshWeekTaskPage()

	if slot0._currentToggleType ~= slot0_0.PAGE_TYPE_WEEKLY then
		slot0:UpdatePage(slot0._currentToggleType)
	end
end

slot0_0.RefreshWeekTaskPage = function(slot0)
	if slot0._currentToggleType == slot0_0.PAGE_TYPE_WEEKLY then
		slot0:UpdatePage(slot0._currentToggleType)
		slot0:UpdateWeekTip()
	end
end

slot0_0.RefreshWeekTaskPageBefore = function(slot0, slot1)
	if slot0._currentToggleType == slot0_0.PAGE_TYPE_WEEKLY then
		slot0.pages[slot0._currentToggleType]:RefreshWeekTaskPageBefore(slot1)
	end
end

slot0_0.RefreshWeekTaskProgress = function(slot0)
	local slot1
	slot1 = slot0.pages[slot0._currentToggleType]

	if isa(slot1, TaskWeekPage) and slot0.contextData.weekTaskProgressInfo:IsMaximum() then
		slot1:Destroy()

		slot0.pages[slot0_0.PAGE_TYPE_WEEKLY] = slot0.pages[slot0_0.PAGE_TYPE_SCENARIO]

		slot0:UpdatePage(slot0_0.PAGE_TYPE_WEEKLY)
	elseif slot0._currentToggleType == slot0_0.PAGE_TYPE_WEEKLY and isa(slot1, TaskWeekPage) then
		slot1:ExecuteAction("RefreshWeekProgress")
		slot0:UpdateWeekTip()
	end
end

slot0_0.UpdateWeekTip = function(slot0)
	local slot1, slot2
	slot1 = false

	if slot0_0.IsPassScenario() and slot0_0.IsNewStyleTime() then
		for slot5, slot6 in pairs(slot0.contextData.taskVOsById) do
			if (slot6:getConfig("type") == 4 or slot6:getConfig("type") == 13) and slot6:isFinish() and not slot6:isReceive() and slot6:ShowOnTaskScene() then
				slot1 = true

				break
			end
		end

		if not slot1 then
			slot2 = slot0.contextData.weekTaskProgressInfo

			if slot2:CanUpgrade() or slot2:AnySubTaskCanSubmit() then
				slot1 = true
			end
		end
	end

	setActive(slot0.weekTip, slot1)
end

slot0_0.GoToFilter = function(slot0, slot1)
	triggerToggle(slot0._tagRoot:Find(slot1), true)
end

slot0_0.onSubmit = function(slot0, slot1)
	if slot0.onShowAwards then
		return
	end

	slot0:emit(TaskMediator.ON_TASK_SUBMIT, slot1)
end

slot0_0.onSubmitForWeek = function(slot0, slot1)
	if slot0.onShowAwards then
		return
	end

	slot0:emit(TaskMediator.ON_SUBMIT_WEEK_TASK, slot1)
end

slot0_0.onSubmitForAvatar = function(slot0, slot1)
	if slot0.onShowAwards then
		return
	end

	slot0:emit(TaskMediator.ON_SUBMIT_AVATAR_TASK, slot1)
end

slot0_0.onGo = function(slot0, slot1)
	if slot0.onShowAwards then
		return
	end

	if isa(slot1, AvatarFrameTask) and slot1:IsActEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot0:emit(TaskMediator.ON_TASK_GO, slot1)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end

	if slot0.emptyPage then
		slot0.emptyPage:Destroy()

		slot0.emptyPage = nil
	end

	slot0.pages = nil

	slot0.contextData.ptAwardWindow:Destroy()

	slot0.contextData.ptAwardWindow = nil
	slot0.contextData.taskVOsById = nil
	slot0.contextData.weekTaskProgressInfo = nil
	slot0.contextData.viewComponent = nil
end

slot0_0.updateOneStepBtn = function(slot0, slot1_1)
	local slot3
	slot1_1 = slot1_1 or slot0.pages[slot0._currentToggleType]
	slot3 = #slot1_1:GetWaitToCheckList() >= 2

	if slot3 then
		onButton(slot0, slot0.oneStepBtn, function ()
			slot1_1:ExecuteOneStepSubmit()
		end, SFX_PANEL)
	else
		removeOnButton(slot0.oneStepBtn)
	end

	setActive(slot0.oneStepBtn, slot3)
end

return slot0_0
