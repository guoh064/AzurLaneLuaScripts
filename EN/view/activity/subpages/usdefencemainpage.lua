local slot0_0
slot0_0 = class("USDefenceMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	slot0:initUI()
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:initData()
	slot0:submitFinishedTask()
end

slot0_0.OnDataSetting = function(slot0)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:updateAwardBtn()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.finalTaskID = slot0.activity:getConfig("config_client")[1]
	slot0.taskIDList = Clone(pg.task_data_template[slot0.finalTaskID].target_id)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskListView = USDefTaskWindowView.New(slot0.subViewContainer, slot0.event, slot0.activity)
end

slot0_0.initUI = function(slot0)
	slot0.awardTF = slot0.bg:Find("Item")
	slot0.activeTF = slot0.awardTF:Find("Active")
	slot0.finishedTF = slot0.awardTF:Find("Finished")
	slot0.achievedTF = slot0.awardTF:Find("Achieved")

	setActive(slot0.activeTF, false)
	setActive(slot0.finishedTF, false)
	setActive(slot0.achievedTF, false)

	slot0.achievementBtn = slot0.bg:Find("AchieveMentBtn")
	slot0.subViewContainer = slot0._tf:Find("SubViewContainer")
end

slot0_0.updateAwardBtn = function(slot0_1)
	local slot1
	slot1 = slot0_1:getFinalTaskStatus()

	if slot1 == 0 then
		setActive(slot0_1.activeTF, true)
		setActive(slot0_1.finishedTF, false)
		setActive(slot0_1.achievedTF, false)
		onButton(slot0_1, slot0_1.awardTF, function ()
			slot0_1.taskListView:Load()
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.achievementBtn, function ()
			slot0_1.taskListView:Load()
		end, SFX_PANEL)
	elseif slot1 == 1 then
		setActive(slot0_1.activeTF, false)
		setActive(slot0_1.finishedTF, true)
		setActive(slot0_1.achievedTF, false)
		onButton(slot0_1, slot0_1.awardTF, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.taskProxy:getTaskVO(slot0_1.finalTaskID))
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.achievementBtn, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.taskProxy:getTaskVO(slot0_1.finalTaskID))
		end, SFX_PANEL)
	elseif slot1 == 2 then
		setActive(slot0_1.activeTF, false)
		setActive(slot0_1.finishedTF, false)
		setActive(slot0_1.achievedTF, true)
		setButtonEnabled(slot0_1.awardTF, false)
		setButtonEnabled(slot0_1.achievementBtn, false)
	end
end

slot0_0.submitFinishedTask = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0.taskIDList) do
		slot6 = slot0.taskProxy:getTaskById(slot5)

		if slot6 and slot6:isFinish() then
			slot0:emit(ActivityMediator.ON_TASK_SUBMIT, slot6)
		end
	end
end

slot0_0.getFinalTaskStatus = function(slot0)
	return slot0.taskProxy:getTaskVO(slot0.finalTaskID):getTaskStatus()
end

return slot0_0
