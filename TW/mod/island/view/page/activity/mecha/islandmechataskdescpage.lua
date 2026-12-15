local slot0_0
slot0_0 = class("IslandMechaTaskDescPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandMechaTaskDescPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("list/content"), slot0._tf:Find("list/content/tpl"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2, slot3)
	slot0.startTime = slot1
	slot0.nday = slot2
	slot0.taskGroup = slot3

	slot0:UpdateList()
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.UpdateList = function(slot0_1)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		slot3 = slot0_1.taskGroup[slot1 + 1] or {}

		for slot7, slot8 in ipairs(slot3) do
			slot0_1:UpdateTask(slot1 + 1, slot8, slot2:Find("tpl_" .. slot7))
		end

		slot4 = slot1 + 1

		setText(slot2:Find("day"), slot4 < 10 and "0" .. slot4 or slot4)
	end)
	slot0_1.uiItemList:align(#slot0_1.taskGroup)
end

slot0_0.GetDayDesc = function(slot0, slot1)
	slot4 = string.split(pg.TimeMgr.GetInstance():STimeDescS(slot0.startTime + slot1 * 86400, "%Y/%m/%d/%H/%M/%S"), "/")

	return slot4[2], slot4[3]
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot8_1
	if not slot3 then
		return
	end

	slot4 = IslandTask.New({
		id = slot2,
		process_list = {}
	})

	setText(slot3:Find("Text"), slot4:getConfig("task_desc"))

	slot5, slot6, slot7 = IslandTaskActhelper.GetIslandTaskState(slot2)

	setText(slot3:Find("progress_1/Text"), slot5 .. "/" .. slot6)
	setFillAmount(slot3:Find("progress_1/bar"), slot5 / slot6)
	setActive(slot3:Find("lock"), slot0_1.nday < slot1)

	slot8_1 = slot4:GetAwards()[1]
	slot9 = slot3:Find("InventoryTpl_1")

	updateCustomDrop(slot9, slot8_1)
	onButton(slot0_1, slot9, function ()
		slot0_1:emit(IslandMediator.SHOW_MSG_BOX, {
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot8_1
		})
	end, SFX_PANEL)

	slot10, slot11 = slot0_1:GetDayDesc(slot1 - 1)

	setText(slot3:Find("lock/Text"), i18n("island_mecha_task_lock_tip", slot10, slot11))
	setActive(slot3.parent:Find("finish"), slot7 == 2)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
