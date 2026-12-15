slot0 = class("ShiningMagicInvitationPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.rtMarks = slot0._tf:Find("AD/progress/items")
	slot0.rtFinish = slot0._tf:Find("AD/award/got")
	slot0.rtBtns = slot0._tf:Find("AD/btn_list")
	slot0.goBtn = slot0.rtBtns:Find("go")
	slot0.getBtn = slot0.rtBtns:Find("get")
	slot0.gotBtn = slot0.rtBtns:Find("got")
	slot0.red = slot0.rtBtns:Find("red")
end

slot0.OnDataSetting = function(slot0)
	slot0.curDay = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.lastTaskId = table.remove(slot0.taskGroup)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.goBtn, function ()
		local slot0
		slot0 = slot0_1.coreActivityUI:GetActivityIdByPageClass("ShiningMagicPacmanPage")

		if slot0 then
			slot0_1.coreActivityUI:verifyTabs(slot0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot0_1.finalTaskVO and slot0_1.finalTaskVO:getTaskStatus() == 1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.finalTaskVO)
		end
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	updateActivityTaskStatus(slot0.activity)
	slot0:RefreshTaskState()
	slot0:RefreshProgress()
	slot0:RefreshButtons()
end

slot0.RefreshTaskState = function(slot0_1)
	slot0_1.finalTaskVO = slot0_1.taskProxy:getTaskVO(slot0_1.lastTaskId)
	slot0_1.finishCount = math.max(slot0_1.activity.data3, 1) - (underscore.all(slot0_1.taskGroup, function (slot0)
		local slot1
		slot1 = slot0_1.taskProxy:getTaskVO(slot0)

		return not slot1 or slot1:isReceive()
	end) and 0 or 1)
end

slot0.RefreshProgress = function(slot0)
	local slot1
	slot1 = slot0.rtMarks.childCount
	slot2 = math.min(slot0.finishCount, slot1)

	for slot6 = 1, slot1 do
		setActive(slot0.rtMarks:GetChild(slot6 - 1):Find("mark"), slot6 <= slot2)
	end
end

slot0.RefreshButtons = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot9
	slot1 = slot0_1.finalTaskVO and slot0_1.finalTaskVO:getTaskStatus()
	slot1 = slot1 or 0
	slot2 = slot1 == 1
	slot3 = slot1 == 2
	slot4, slot5 = getActivityTask(slot0_1.activity)
	slot6 = slot4 and slot5 and not slot5:isFinish()

	setActive(slot0_1.goBtn, slot1 == 0)

	if slot2 then
		onButton(slot0_1, slot0_1.getBtn, function ()
			if slot0_1.finalTaskVO and slot0_1.finalTaskVO:getTaskStatus() == 1 then
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.finalTaskVO)
			end
		end, SFX_PANEL)
	end

	slot9 = slot2

	setActive(slot0_1.getBtn, slot9)
	setActive(slot0_1.red, slot2 or slot6)
	setActive(slot0_1.gotBtn, slot3)
	setActive(slot0_1.rtFinish, slot3)
end

return slot0
