local slot0_0
slot0_0 = class("StarsCityOmenTaskWindow", import("view.base.BaseSubView"))
slot0_0.SKIP_TYPE_SCENE = 2
slot0_0.SKIP_TYPE_ACTIVITY = 3

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
end

slot0_0.getUIName = function(slot0)
	return "StarsCityOmenTaskWindow"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.btnClose = slot1:Find("window/btnClose")

	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:Hide()
	end, SOUND_BACK)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.page = findTF(slot0_1._tf, "window")
	slot0_1.list = findTF(slot0_1.page, "list/Viewport/Content")
	slot0_1.list_tpl = findTF(slot0_1.page, "list_tpl")
	slot0_1.uilist = UIItemList.New(slot0_1.list, slot0_1.list_tpl)

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateListItem(slot1, slot2)
		end
	end)

	slot0_1.year, slot0_1.month, slot0_1.day = ChineseCalendar.GetCurrYearMonthDay(pg.TimeMgr.GetInstance():GetServerTime())
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		staticBlur = true
	})

	slot0.activity = slot1
	slot0.nday = slot0.activity:getNDay()
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_client").unlock_task

	slot0.uilist:align(#slot0.taskGroup)
end

slot0_0.UpdateListItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot11, slot12, slot14, slot7_1, slot8_1, slot9_1, slot10_1
	slot3 = findTF(slot2, "default")
	slot5 = findTF(slot3, "tasks")
	slot6 = findTF(slot2, "lock")
	slot7_1 = findTF(slot6, "desc")
	slot8_1 = findTF(slot6, "lockText1")
	slot9_1 = findTF(slot6, "lockText2")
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

			setText(slot8_1:Find("Text"), i18n("OutPostOmenPage_task_tip1", slot0, slot1))
			setText(slot9_1:Find("Text"), i18n("OutPostOmenPage_task_tip1", slot0, slot1))
			setActive(slot7_1, false)
			setActive(slot8_1, true)
			setActive(slot9_1, true)
		end,
		function ()
			setText(slot7_1, i18n("OutPostOmenPage_task_tip2"))
			setActive(slot7_1, true)
			setActive(slot8_1, false)
			setActive(slot9_1, false)
		end
	})
end

slot0_0.UpdateTaskItem = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot14, slot10_1
	slot5 = slot3:Find("item")
	slot6 = slot0_1.taskGroup[slot1][slot2 + 1]
	slot7 = slot0_1.taskProxy:getTaskById(slot6)
	slot7 = slot7 or slot0_1.taskProxy:getFinishTaskById(slot6)
	slot8 = pg.task_data_template[slot6]
	slot9 = slot3:Find("got_mask")
	slot10_1 = Drop.Create(slot8.award_display[1])

	updateDrop(slot5, slot10_1)
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot10_1)
	end, SFX_PANEL)

	slot11 = slot7 and slot7:getProgress()
	slot11 = slot11 or 0
	slot12 = slot8.target_num

	setText(slot3:Find("description"), slot8.desc)
	setSlider(slot3:Find("progress"), 0, slot12, slot11)

	slot13, slot14 = slot0_1:GetProgressColor()

	setText(slot3:Find("progressText"), setColorStr(slot11, slot13) .. setColorStr("/" .. slot12, slot14))

	if slot7:getTaskStatus() == 2 then
		setActive(slot9, true)
	end
end

slot0_0.getDate = function(slot0, slot1, slot2)
	local slot3
	slot3 = pg.TimeMgr.GetInstance():CalcMonthDays(slot0.year, slot1)

	if slot3 < slot2 then
		slot2 = slot2 - slot3
		slot1 = slot1 + 1

		if slot1 > 12 then
			slot1 = 1
			slot0.year = slot0.year + 1
		end
	end

	return slot1, slot2
end

slot0_0.GetProgressColor = function(slot0)
	return "#FFFFFF", "#C3C3C3"
end

slot0_0.isTaskLock = function(slot0, slot1)
	local slot12
	if slot0.nday < slot1 then
		return 1
	end

	for slot5 = 1, slot1 - 1 do
		for slot10, slot11 in ipairs(slot0.taskGroup[slot5]) do
			slot12 = slot0.taskProxy:getTaskById(slot11)
			slot12 = slot12 or slot0.taskProxy:getFinishTaskById(slot11)

			if slot12:getTaskStatus() ~= 2 then
				return 2
			end
		end
	end

	return 0
end

slot0_0.Hide = function(slot0)
	if slot0:isShowing() then
		slot0_0.super.Hide(slot0)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end
end

return slot0_0
