slot0 = class("TaiyuanAlterItemPage", import(".TemplatePage.SkinTemplatePage"))

slot0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot6_1, slot7_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot6_1:getProgress()
	slot9 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))

	slot10, slot11 = slot0_1:GetProgressColor()

	setText(slot2:Find("progressText"), "<color=#E95545>" .. (slot10 and setColorStr(slot8, slot10) or slot8) .. "</color><color=#6D8189>" .. (slot11 and setColorStr("/" .. slot9, slot11) or "/" .. slot9) .. "</color>")
	setSlider(slot2:Find("progress"), 0, slot9, slot8)

	slot12 = slot2:Find("go_btn")
	slot13 = slot2:Find("get_btn")
	slot14 = slot2:Find("got_btn")
	slot15 = slot6_1:getTaskStatus()

	setActive(slot12, slot15 == 0)
	setActive(slot13, slot15 == 1)
	setActive(slot14, slot15 == 2)
	onButton(slot0_1, slot12, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot13, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
	end, SFX_PANEL)
end

return slot0
