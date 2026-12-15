slot0 = class("DormTaskPage", import("...base.BaseActivityPage"))

slot0.getResource = function(slot0)
	return {
		"ui/activityuipage/dormtaskpage_atlas"
	}
end

slot0.GetBgParams = function(slot0)
	return slot0.bg, "ui/activityuipage/dormtaskpage_atlas", "bg"
end

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.slider = slot0.bg:Find("slider"):GetComponent(typeof(Slider))
	slot0.step = slot0.bg:Find("step"):GetComponent(typeof(Text))
	slot0.stepMax = slot0.bg:Find("step_max"):GetComponent(typeof(Text))
	slot0.progress = slot0.bg:Find("progress"):GetComponent(typeof(Text))
	slot0.desc = slot0.bg:Find("desc"):GetComponent(typeof(Text))
	slot0.awardTF = slot0.bg:Find("award")
	slot0.awardGot = slot0.bg:Find("award_got")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_client").unlock_task

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot0_1.taskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.taskVO)
	end, SFX_PANEL)
	setText(slot0_1.stepMax, "/" .. #slot0_1.taskGroup)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot3_1
	slot0_1.taskIndex = slot0_1:getTaskIdx(slot0_1.activity)
	slot1 = slot0_1.taskGroup[slot0_1.taskIndex][1]
	slot0_1.taskVO = slot0_1.taskProxy:getTaskById(slot1) or slot0_1.taskProxy:getFinishTaskById(slot1)
	slot2 = slot0_1.taskVO:getConfig("award_display")[1]
	slot3_1 = {
		type = slot2[1],
		id = slot2[2],
		count = slot2[3]
	}

	updateDrop(slot0_1.awardTF, slot3_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	if slot0_1.step then
		setText(slot0_1.step, "DAY" .. slot0_1.taskIndex)
	end

	slot4 = slot0_1.taskVO:getProgress()
	slot5 = slot0_1.taskVO:getConfig("target_num")

	setText(slot0_1.desc, slot0_1.taskVO:getConfig("desc"))
	setText(slot0_1.progress, slot4 .. "/" .. slot5)
	setSlider(slot0_1.slider, 0, slot5, slot4)

	slot6 = slot0_1.taskVO:getTaskStatus()

	setActive(slot0_1.battleBtn, slot6 == 0)
	setActive(slot0_1.getBtn, slot6 == 1)
	setActive(slot0_1.gotBtn, slot6 == 2)
	setActive(slot0_1.awardGot, slot6 == 2)
end

slot0.getTaskIdx = function(slot0, slot1)
	local slot4, slot5
	slot2 = 1
	slot4 = #slot0.taskGroup
	slot5 = math.min(slot1:getNDay(), slot4)
	slot6 = true

	for slot10 = 1, slot5 do
		if not slot6 then
			break
		end

		slot2 = slot10

		if slot10 < slot5 then
			for slot14, slot15 in ipairs(slot0.taskGroup[slot10]) do
				if not slot0:isTaskFinished(slot15) then
					slot6 = false

					break
				end
			end
		end
	end

	return math.min(slot2, slot4)
end

slot0.isTaskFinished = function(slot0, slot1)
	local slot2, slot3
	if not slot0.taskProxy then
		slot0.taskProxy = getProxy(TaskProxy)
	end

	slot2 = slot0.taskProxy
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = slot0.taskProxy
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

return slot0
