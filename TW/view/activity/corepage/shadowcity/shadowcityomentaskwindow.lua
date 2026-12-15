local slot0_0
slot0_0 = class("ShadowCityOmenTaskWindow", import("view.activity.CorePage.OutPost.OutPostOmenTaskWindow"))

slot0_0.getUIName = function(slot0)
	return "ShadowCityOmenTaskWindow"
end

slot0_0.UpdateListItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot11, slot12, slot14, slot7_1, slot8_1, slot9_1, slot10_1
	slot3 = findTF(slot2, "default")
	slot5 = findTF(slot3, "tasks")
	slot6 = findTF(slot2, "lock")
	slot7_1 = findTF(slot6, "desc")
	slot8_1 = findTF(slot6, "lockItem_1/desc")
	slot9_1 = findTF(slot6, "lockItem_2/desc")
	slot10_1 = slot1 + 1
	slot14 = slot10_1

	setText(findTF(slot3, "day"), "DAY " .. slot14)

	for slot14 = 0, slot5.childCount - 1 do
		slot0_1:UpdateTaskItem(slot10_1, slot14, slot5:GetChild(slot14))
	end

	slot11 = slot0_1:isTaskLock(slot10_1)
	slot12 = slot11 ~= 0

	setActive(slot6, slot12)

	GetOrAddComponent(slot3, typeof(CanvasGroup)).alpha = slot12 and 0.5 or 1

	switch(slot11, {
		function ()
			local slot0, slot1
			slot0, slot1 = slot0_1:getDate(slot0_1.month, slot0_1.day + slot10_1 - slot0_1.nday)

			setText(slot7_1, i18n("OutPostOmenPage_task_tip1", slot0, slot1))
			setText(slot8_1, i18n("OutPostOmenPage_task_tip1", slot0, slot1))
			setText(slot9_1, i18n("OutPostOmenPage_task_tip1", slot0, slot1))
		end,
		function ()
			setText(slot7_1, i18n("OutPostOmenPage_task_tip2"))
			setText(slot8_1, i18n("OutPostOmenPage_task_tip2"))
			setText(slot9_1, i18n("OutPostOmenPage_task_tip2"))
		end
	})
end

slot0_0.UpdateTaskItem = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot13, slot9_1
	slot5 = slot3:Find("item")
	slot6 = slot0_1.taskGroup[slot1][slot2 + 1]
	slot7 = slot0_1.taskProxy:getTaskById(slot6)
	slot7 = slot7 or slot0_1.taskProxy:getFinishTaskById(slot6)
	slot8 = pg.task_data_template[slot6]
	slot9_1 = Drop.Create(slot8.award_display[1])

	updateDrop(slot5, slot9_1)
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)

	slot10 = slot7 and slot7:getProgress()
	slot10 = slot10 or 0
	slot11 = slot8.target_num

	setText(slot3:Find("description"), slot8.desc)
	setSlider(slot3:Find("progress"), 0, slot11, slot10)

	slot12, slot13 = slot0_0:GetProgressColor()

	if slot12 then
		slot10 = setColorStr(slot10, slot12) or slot10
	end

	if slot13 then
		slot11 = setColorStr(slot11, slot13) or slot11
	end

	setText(slot3:Find("progressText"), slot10 .. "/" .. slot11)
	setActive(slot3:Find("got_btn"), (slot7 and slot7:getTaskStatus() or 0) == 2)
end

slot0_0.GetProgressColor = function(slot0)
	return "#25A1FF", "#393A3C"
end

return slot0_0
