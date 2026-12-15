slot0 = class("TempestaMedalCollectionScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "TempestaMedalCollectionUI"
end

slot0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.onBackPressed = function(slot0)
	if isActive(slot0.rtHelpPanel) then
		setActive(slot0.rtHelpPanel)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtHelpPanel, slot0._tf)

		return
	end

	slot0:closeView()
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/btn_back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.rtMainPanel = slot1:Find("main")
	slot3 = slot0_1.rtMainPanel

	onButton(slot0_1, slot3:Find("btn_help"), function ()
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtHelpPanel)
		setActive(slot0_1.rtHelpPanel, true)
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.rtHelpPanel = slot1:Find("help_panel")
	slot2 = slot0_1.rtHelpPanel

	setText(slot2:Find("window/Text"), i18n("pirate_wanted_help"))

	slot3 = slot0_1.rtHelpPanel

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
end

slot0.didEnter = function(slot0)
	slot0:updateTaskLayers()
end

slot0.updateTaskLayers = function(slot0_1)
	local slot2, slot3, slot4, slot8, slot10, slot1_1
	slot1_1 = getProxy(TaskProxy)
	slot3 = slot0_1.activity
	slot2 = underscore.map(slot3:getConfig("config_data"), function (slot0)
		local slot1
		slot1 = slot1_1:getTaskVO(slot0)

		if not slot1 then
			slot1 = Task.New({
				submit_time = 1,
				id = slot0
			})

			slot1:updateProgress(slot1:getConfig("target_num"))
		end

		return slot1
	end)

	for slot6, slot7_1 in ipairs(slot2) do
		slot8 = slot0_1.rtMainPanel:Find("tasks"):GetChild(slot6 - 1)

		if slot6 == #slot2 then
			local slot9_1
			setActive(slot8:Find("got"), slot7_1:isReceive())

			slot9_1 = Drop.Create(slot7_1:getConfig("award_display")[1])

			onButton(slot0_1, slot8, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot9_1)
			end, SFX_PANEL)
		else
			local slot9_1_1
			slot9_1_1 = {}
			slot9_1_1.type, slot9_1_1.id, slot9_1_1.count = unpack(slot7_1:getConfig("award_display")[1])

			updateDrop(slot8:Find("IconTpl"), slot9_1_1)
			onButton(slot0_1, slot8:Find("IconTpl"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot9_1_1)
			end, SFX_PANEL)
			setText(slot8:Find("Text"), slot7_1:getConfig("desc"))

			slot10 = slot7_1:getTaskStatus()

			setActive(slot8:Find("btn_go"), slot10 == 0)
			setActive(slot8:Find("btn_get"), slot10 == 1)
			setActive(slot8:Find("btn_got"), slot10 == 2)
			onButton(slot0_1, slot8:Find("btn_go"), function ()
				slot0_1:emit(TempestaMedalCollectionMediator.ON_TASK_GO, slot7_1)
			end, SFX_PANEL)
			onButton(slot0_1, slot8:Find("btn_get"), function ()
				slot0_1:emit(TempestaMedalCollectionMediator.ON_TASK_SUBMIT, slot7_1)
			end, SFX_PANEL)
		end
	end

	slot3 = #slot2 - 1
	slot4 = underscore.reduce(slot2, 0, function (slot0, slot1)
		return slot0 + (slot1:isReceive() and 1 or 0)
	end)

	setText(slot0_1.rtMainPanel:Find("progress/Text"), math.min(slot4, slot3) .. "/" .. slot3)

	if slot3 <= slot4 and not slot2[#slot2]:isReceive() then
		slot0_1:emit(TempestaMedalCollectionMediator.ON_TASK_SUBMIT, slot2[#slot2])
	end
end

slot0.willExit = function(slot0)
	if isActive(slot0.rtHelpPanel) then
		slot0:onBackPressed()
	end
end

return slot0
