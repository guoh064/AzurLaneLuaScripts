slot0 = class("TecSpeedUpLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "TecSpeedUpUI"
end

slot0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initTaskPanel()
	slot0:initItem()
	setText(slot0.useCountText, 0)
end

slot0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:tryPlayGuide()
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.minusTimer then
		slot0.minusTimer:Stop()
	end

	if slot0.addTimer then
		slot0.addTimer:Stop(0)
	end
end

slot0.tryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0021")
end

slot0.initData = function(slot0)
	local slot2
	slot0.technologyProxy = getProxy(TechnologyProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.bagProxy = getProxy(BagProxy)
	slot0.shipBluePrintOnDev = nil

	for slot5, slot6 in pairs(slot0.technologyProxy:getBluePrints()) do
		if slot6:isDeving() then
			slot0.shipBluePrintOnDev = slot6

			break
		end
	end

	slot2 = slot0.shipBluePrintOnDev:getTaskIds()
	slot4 = slot0.shipBluePrintOnDev:getTaskStateById(slot2[4])
	slot0.expTaskID = nil

	if slot0.shipBluePrintOnDev:getTaskStateById(slot2[1]) == ShipBluePrint.TASK_STATE_START then
		slot0.expTaskID = slot2[1]
	elseif slot4 == ShipBluePrint.TASK_STATE_START then
		slot0.expTaskID = slot2[4]
	end

	slot0.expTaskVO = slot0.taskProxy:getTaskVO(slot0.expTaskID)
	slot0.bluePrintVersion = slot0.shipBluePrintOnDev:getConfig("blueprint_version")
	slot0.itemID = pg.gameset.technology_catchup_itemid.description[slot0.bluePrintVersion][1]
	slot0.itemExp = pg.gameset.technology_catchup_itemid.description[slot0.bluePrintVersion][2]
	slot0.curUseNum = 0
	slot0.maxUseNum = math.min(math.ceil((slot0.expTaskVO:getConfig("target_num") - slot0.expTaskVO:getProgress()) / slot0.itemExp), slot0.bagProxy:getItemCountById(slot0.itemID))
end

slot0.findUI = function(slot0)
	setText(slot0._tf:Find("Window/top/bg/obtain/title"), i18n("tec_speedup_title"))

	slot2 = slot0._tf:Find("Window")
	slot0.backBtn = slot2:Find("top/btnBack")
	slot0.bg = slot0._tf:Find("BG")
	slot3 = slot2:Find("Panel")
	slot4 = slot3:Find("Task")
	slot0.taskNameText = slot4:Find("Name/Text")
	slot0.expProgressText = slot4:Find("ExpProgressText")
	slot0.expProgressSlider = slot4:Find("Slider")
	slot0.taskText = slot4:Find("TaskText")
	slot0.progressNumText = slot4:Find("ProgressNumText")
	slot5 = slot3:Find("ItemPanel")
	slot0.itemIcon = slot5:Find("Item/Icon")
	slot0.itemCountText = slot5:Find("Item/CountText")
	slot0.itemNameText = slot5:Find("NameText")
	slot0.minusBtn = slot5:Find("UsePanel/MinusBtn")
	slot0.addBtn = slot5:Find("UsePanel/AddBtn")
	slot0.maxBtn = slot5:Find("UsePanel/MaxBtn")
	slot0.useCountText = slot5:Find("UsePanel/UseCountText")
	slot0.confirmBtn = slot2:Find("ConfirmBtn")
	slot0.helpBtn = slot2:Find("HelpBtn")
	slot0.helpPanel = slot2:Find("HelpPanel")
	slot0.helpText = slot0.helpPanel:Find("Text")

	setText(slot0.helpText, pg.gametip.tec_speedup_help_tip.tip)
end

slot0.addListener = function(slot0_1)
	local slot3, slot5, slot1_1, slot2_1, slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2
		if slot0_1.curUseNum == 0 then
			return
		end

		slot0, slot1 = slot0_1:isExpOverFlow()

		if slot0_1:isExpOverFlow() then
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("tec_speedup_overflow", slot1),
				onYes = function ()
					pg.m02:sendNotification(GAME.USE_TEC_SPEEDUP_ITEM, {
						blueprintid = slot0_1.shipBluePrintOnDev.id,
						itemid = slot0_1.itemID,
						number = slot0_1.curUseNum,
						taskID = slot0_1.expTaskID
					})
				end
			})
		else
			pg.m02:sendNotification(GAME.USE_TEC_SPEEDUP_ITEM, {
				blueprintid = slot0_1.shipBluePrintOnDev.id,
				itemid = slot0_1.itemID,
				number = slot0_1.curUseNum,
				taskID = slot0_1.expTaskID
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		if isActive(slot0_1.helpPanel) then
			setActive(slot0_1.helpPanel, false)
		else
			setActive(slot0_1.helpPanel, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		if slot0_1.curUseNum ~= slot0_1.maxUseNum then
			slot0_1.curUseNum = slot0_1.maxUseNum

			setText(slot0_1.useCountText, slot0_1.curUseNum)
			slot0_1:updateTaskPanel(slot0_1.curUseNum)
		end
	end, SFX_PANEL)

	slot1_1 = 0

	slot2_1 = function()
		if slot0_1.curUseNum > 0 then
			slot0_1.curUseNum = slot0_1.curUseNum - 1

			setText(slot0_1.useCountText, slot0_1.curUseNum)
			slot0_1:updateTaskPanel(slot0_1.curUseNum)
		end
	end

	onButton(slot0_1, slot0_1.minusBtn, slot2_1, SFX_PANEL)

	slot3 = GetOrAddComponent(slot0_1.minusBtn, typeof(EventTriggerListener))

	slot3:AddPointDownFunc(function (slot0, slot1)
		if not slot0_1.minusTimer then
			slot0_1.minusTimer = Timer.New(function ()
				if slot1_1 < 1 then
					slot1_1 = slot1_1 + 0.2
				else
					slot2_1()
				end
			end, 0.2, -1, 1)
		end

		slot0_1.minusTimer:Start()
	end)
	slot3:AddPointUpFunc(function (slot0, slot1)
		if slot0_1.minusTimer then
			slot1_1 = 0

			slot0_1.minusTimer:Stop()
		end
	end)

	slot4_1 = function()
		if slot0_1.curUseNum < slot0_1.maxUseNum then
			slot0_1.curUseNum = slot0_1.curUseNum + 1

			setText(slot0_1.useCountText, slot0_1.curUseNum)
			slot0_1:updateTaskPanel(slot0_1.curUseNum)
		end
	end

	onButton(slot0_1, slot0_1.addBtn, slot4_1, SFX_PANEL)

	slot5 = GetOrAddComponent(slot0_1.addBtn, typeof(EventTriggerListener))

	slot5:AddPointDownFunc(function (slot0, slot1)
		if not slot0_1.addTimer then
			slot0_1.addTimer = Timer.New(function ()
				if slot1_1 < 1 then
					slot1_1 = slot1_1 + 0.2
				else
					slot4_1()
				end
			end, 0.2, -1, 1)
		end

		slot0_1.addTimer:Start()
	end)
	slot5:AddPointUpFunc(function (slot0, slot1)
		if slot0_1.addTimer then
			slot1_1 = 0

			slot0_1.addTimer:Stop()
		end
	end)
end

slot0.initTaskPanel = function(slot0)
	setText(slot0.taskNameText, slot0.expTaskVO:getConfig("name"))
	setText(slot0.taskText, string.split(slot0.expTaskVO:getConfig("desc"), i18n("tech_catchup_sentence_pauses"))[2])

	slot3 = slot0.expTaskVO:getProgress()
	slot4 = slot0.expTaskVO:getConfig("target_num")

	setText(slot0.expProgressText, i18n("tec_speedup_progress", math.floor(slot3 / 10000), math.floor(slot4 / 10000)))

	slot5 = slot3 / slot4

	setSlider(slot0.expProgressSlider, 0, 1, slot5)
	setText(slot0.progressNumText, math.floor(slot5 * 100) .. "%")
end

slot0.updateTaskPanel = function(slot0, slot1)
	slot4 = slot0.expTaskVO:getConfig("target_num")
	slot5 = slot0.expTaskVO:getProgress() + slot0.curUseNum * slot0.itemExp

	setText(slot0.expProgressText, i18n("tec_speedup_progress", math.floor(slot5 / 10000), math.floor(slot4 / 10000)))

	slot6 = slot5 / slot4

	setSlider(slot0.expProgressSlider, 0, 1, slot6)
	setText(slot0.progressNumText, math.floor(slot6 * 100) .. "%")
end

slot0.initItem = function(slot0)
	slot1 = Item.getConfigData(slot0.itemID)

	GetImageSpriteFromAtlasAsync(slot1.icon, "", slot0.itemIcon)
	setText(slot0.itemCountText, slot0.bagProxy:getItemCountById(slot0.itemID))
	setText(slot0.itemNameText, slot1.name)
end

slot0.isExpOverFlow = function(slot0)
	local slot3, slot4
	slot3 = slot0.expTaskVO:getConfig("target_num")
	slot4 = slot0.expTaskVO:getProgress() + slot0.curUseNum * slot0.itemExp

	return slot3 < slot4, slot4 - slot3
end

return slot0
