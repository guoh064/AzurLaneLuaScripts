slot0 = class("UrExchangeTaskPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("AD/task_list/content"), slot0._tf:Find("AD/task_list/content/tpl"))
	slot0.getBtn = slot0._tf:Find("AD/get_btn")
	slot0.gotBtn = slot0._tf:Find("AD/got_btn")
	slot0.unfinishBtn = slot0._tf:Find("AD/unfinish_btn")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot1 = slot0.activity

	if not slot0:GetTaskById(slot1:getConfig("config_data")[1][1]) then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1.id
		})

		return true
	else
		return false
	end
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot7, slot8, slot3_1, slot4_1, slot5_1, slot9_1
	slot3_1 = _.map(slot0_1.activity:getConfig("config_data")[1], function (slot0)
		return slot0_1:GetTaskById(slot0)
	end)
	slot4_1 = table.remove(slot3_1, #slot3_1)

	slot5_1 = function(slot0)
		if slot0:isFinish() and not slot0:isReceive() then
			return 0
		elseif slot0:isReceive() then
			return 2
		else
			return 1
		end
	end

	table.sort(slot3_1, function (slot0, slot1)
		return slot5_1(slot0) < slot5_1(slot1)
	end)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot2, slot3_1[slot1 + 1])
		end
	end)
	slot0_1.uilist:align(#slot3_1)

	slot7 = slot4_1:isReceive()
	slot9_1 = slot3_1
	slot8 = _.all(slot9_1, function (slot0)
		return slot0:isFinish() and slot0:isReceive()
	end)
	slot9_1 = slot4_1:isFinish() and not slot7 and slot8

	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot9_1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot4_1)
		end
	end, SFX_PANEL)
	setActive(slot0_1.getBtn, slot9_1)
	setActive(slot0_1.unfinishBtn, not slot9_1 and not slot7)
	setActive(slot0_1.gotBtn, slot7)
end

slot0.GetTaskById = function(slot0, slot1)
	return getProxy(TaskProxy):getTaskById(slot1) or getProxy(TaskProxy):getFinishTaskById(slot1)
end

slot0.UpdateTask = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot4_1
	assert(slot2_1)
	setText(slot1:Find("Text"), slot2_1:getConfig("desc"))

	slot3 = slot2_1:getConfig("award_display")[1]

	assert(slot3, slot2_1.id)
	assert(slot3)

	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}
	slot5 = slot1:Find("item")

	updateDrop(slot5, slot4_1)
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)

	slot6 = slot2_1:isFinish()
	slot7 = slot2_1:isReceive()
	slot10 = slot1

	setActive(slot1.Find(slot10, "mark"), slot6 and not slot7)

	if slot6 and not slot7 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot2_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end

	slot10 = slot1

	setActive(slot1.Find(slot10, "progress_finish"), slot6 and slot7)

	slot8 = slot2_1:getProgress()
	slot9 = slot2_1:getConfig("target_num")

	setSlider(slot1:Find("progress"), 0, 1, slot8 / slot9)
	setText(slot1:Find("progress/Text"), slot6 and "" or slot8 .. "/" .. slot9)
end

return slot0
