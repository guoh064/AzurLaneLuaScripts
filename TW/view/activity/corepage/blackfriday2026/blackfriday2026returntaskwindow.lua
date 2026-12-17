slot0 = class("BlackFriday2026ReturnTaskWindow", import("view.activity.CorePage.OutPost.OutPostOmenTaskWindow"))

slot0.getUIName = function(slot0)
	return "BlackFriday2026ReturnTaskWindow"
end

slot0.UpdateListItem = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7, slot10, slot11, slot8_1, slot9_1
	slot3 = findTF(slot2, "default")
	slot6 = findTF(findTF(slot3, "tasks"), "item_1")
	slot7 = findTF(slot2, "lock")
	slot8_1 = findTF(slot7, "desc")
	slot9_1 = slot1 + 1

	GetImageSpriteFromAtlasAsync("ui/blackfriday2026returnpage_atlas", "day_" .. slot9_1, findTF(slot3, "day/dayimage"), true)
	slot0_1:UpdateTaskItem(slot9_1, slot6)

	slot10 = slot0_1:isTaskLock(slot9_1)
	slot11 = slot10 ~= 0

	setActive(slot7, slot11)

	GetOrAddComponent(slot3, typeof(CanvasGroup)).alpha = slot11 and 0.5 or 1

	switch(slot10, {
		function ()
			local slot0, slot1
			slot0, slot1 = slot0_1:getDate(slot0_1.month, slot0_1.day + slot9_1 - slot0_1.nday)

			setText(slot8_1, i18n("OutPostOmenPage_task_tip1", slot0, slot1))
		end,
		function ()
			setText(slot8_1, i18n("OutPostOmenPage_task_tip2"))
		end
	})
end

slot0.UpdateTaskItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot7_1
	slot3 = slot2:Find("item")
	slot4 = slot0_1.taskGroup[slot1][1]
	slot5 = slot0_1.taskProxy:getTaskById(slot4)
	slot5 = slot5 or slot0_1.taskProxy:getFinishTaskById(slot4)
	slot6 = pg.task_data_template[slot4]
	slot7_1 = Drop.Create(slot6.award_display[1])

	updateDrop(slot3, slot7_1)
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot5 and slot5:getProgress()
	slot8 = slot8 or 0
	slot9 = slot6.target_num

	setText(slot2:Find("mask/description"), slot6.desc)
	setSlider(slot2:Find("progress"), 0, slot9, slot8)
	setText(slot2:Find("progressText"), slot8 .. "/" .. slot9)
	setActive(slot2:Find("got"), slot5 and slot5:getTaskStatus() == 2 or false)
end

return slot0
