local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("ShipBluePrintScene", import("..base.BaseUI"))
slot1_0 = pg.ship_data_blueprint
slot2_0 = pg.ship_data_template
slot3_0 = pg.ship_data_breakout
slot4_0 = 3
slot5_0 = -10
slot6_0 = 2.3
slot7_0 = 0.3

slot0_0.getUIName = function(slot0)
	return "ShipBluePrintUI"
end

slot0_0.setVersion = function(slot0, slot1)
	slot0.version = slot1
end

slot0_0.setShipVOs = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.getShipById = function(slot0, slot1)
	return slot0.shipVOs[slot1]
end

slot0_0.setTaskVOs = function(slot0, slot1)
	slot0.taskVOs = slot1
end

slot0_0.getTaskById = function(slot0, slot1)
	return slot0.taskVOs[slot1] or Task.New({
		id = slot1
	})
end

slot0_0.getItemById = function(slot0, slot1)
	return getProxy(BagProxy):getItemById(slot1) or Item.New({
		count = 0,
		id = slot1
	})
end

slot0_0.setShipBluePrints = function(slot0, slot1)
	slot0.bluePrintByIds = slot1
end

slot0_0.updateShipBluePrintVO = function(slot0, slot1)
	if slot1 then
		slot0.bluePrintByIds[slot1.id] = slot1
	end

	slot0:initShips()
end

slot0_0.init = function(slot0)
	slot0.main = slot0._tf:Find("main")
	slot0.centerPanel = slot0.main:Find("center_panel")
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.top = slot0.blurPanel:Find("adapt")
	slot0.topPanel = slot0.top:Find("top")
	slot0.topBg = slot0.blurPanel:Find("top_bg")
	slot0.backBtn = slot0.top:Find("top/back")
	slot0.leftPanle = slot0.top:Find("left_panel")
	slot0.bottomPanel = slot0.top:Find("bottom_panel")
	slot0.rightPanel = slot0.top:Find("right_panel")
	slot0.shipContainer = slot0.bottomPanel:Find("ships/bg/content")
	slot0.shipTpl = slot0.bottomPanel:Find("ship_tpl")
	slot0.versionBtn = slot0.bottomPanel:Find("ships/bg/version/version_btn")
	slot0.eyeTF = slot0.leftPanle:Find("eye")
	slot0.painting = slot0._tf:Find("main/center_panel/painting")
	slot0.nameTF = slot0.centerPanel:Find("name")
	slot0.shipName = slot0.nameTF:Find("name_mask/Text")
	slot0.shipType = slot0.nameTF:Find("type")
	slot0.englishName = slot0.nameTF:Find("english_name")
	slot0.shipInfoStarTpl = slot0.nameTF:Find("star_tpl")

	setActive(slot0.shipInfoStarTpl, false)

	slot0.stars = slot0.nameTF:Find("stars")
	slot0.initBtn = slot0.leftPanle:Find("property_panel/btns/init_toggle")
	slot0.attrBtn = slot0.leftPanle:Find("property_panel/btns/attr_toggle")
	slot0.attrDisableBtn = slot0.leftPanle:Find("property_panel/btns/attr_toggle/disable")
	slot0.initPanel = slot0.leftPanle:Find("property_panel/init_panel")
	slot0.propertyPanel = PropertyPanel.New(slot0.initPanel, 32)

	setText(slot0.initPanel:Find("property_title1/Text"), i18n("blueprint_combatperformance"))
	setText(slot0.initPanel:Find("property_title2/Text"), i18n("blueprint_shipperformance"))

	slot0.skillRect = slot0.leftPanle:Find("property_panel/init_panel/skills_rect")
	slot0.skillPanel = slot0.leftPanle:Find("property_panel/init_panel/skills_rect/skills")
	slot0.skillTpl = slot0.skillPanel:Find("skilltpl")
	slot0.skillArrLeft = slot0.leftPanle:Find("property_panel/init_panel/arrow1")
	slot0.skillArrRight = slot0.leftPanle:Find("property_panel/init_panel/arrow2")
	slot0.simulationBtn = slot0.leftPanle:Find("property_panel/init_panel/property_title2/simulation")
	slot0.attrPanel = slot0.leftPanle:Find("property_panel/attr_panel")
	slot0.modAdditionPanel = slot0.leftPanle:Find("property_panel/attr_panel")
	slot0.modAdditionContainer = slot0.modAdditionPanel:Find("scroll_rect/content")
	slot0.modAdditionTpl = slot0.modAdditionContainer:Find("addition_tpl")
	slot0.preViewBtn = slot0.attrPanel:Find("pre_view")
	slot0.stateInfo = slot0.centerPanel:Find("state_info")
	slot0.startBtn = slot0.centerPanel:Find("state_info/start_btn")
	slot0.lockPanel = slot0.centerPanel:Find("state_info/lock_panel")
	slot0.lockBtn = slot0.lockPanel:Find("lock")
	slot0.finishedBtn = slot0.centerPanel:Find("state_info/finished_btn")
	slot0.progressPanel = slot0.centerPanel:Find("state_info/progress")

	setText(slot0.progressPanel:Find("label"), i18n("blueprint_researching"))

	slot0.progressContainer = slot0.progressPanel:Find("content")
	slot0.progressTpl = slot0.progressContainer:Find("item")
	slot0.openCondition = slot0.centerPanel:Find("state_info/open_condition")
	slot0.speedupBtn = slot0._tf:Find("main/speedup_btn")
	slot0.taskListPanel = slot0.rightPanel:Find("task_list")
	slot0.taskContainer = slot0.rightPanel:Find("task_list/scroll/content")
	slot0.taskTpl = slot0.taskContainer:Find("task_tpl")
	slot0.modPanel = slot0.rightPanel:Find("mod_panel")
	slot0.attrContainer = slot0.modPanel:Find("desc/atrrs")
	slot0.levelSlider = slot0.modPanel:Find("title/slider"):GetComponent(typeof(Slider))
	slot0.levelSliderTxt = slot0.modPanel:Find("title/slider/Text")
	slot0.preLevelSlider = slot0.modPanel:Find("title/pre_slider"):GetComponent(typeof(Slider))
	slot0.modLevel = slot0.modPanel:Find("title/level_bg/Text"):GetComponent(typeof(Text))
	slot0.needLevelTxt = slot0.modPanel:Find("title/Text"):GetComponent(typeof(Text))
	slot0.phantomPanel = slot0.rightPanel:Find("phantom_panel")
	slot0.rtPhantomQuestContainer = slot0.phantomPanel:Find("desc/content")
	slot0.questTpl = slot0.rtPhantomQuestContainer:GetChild(0)
	slot0.btnPhantom = slot0.top:Find("phantomBtn")
	slot0.calcPanel = slot0.modPanel:Find("desc/calc_panel")
	slot0.calcMinusBtn = slot0.calcPanel:Find("calc/base/minus")
	slot0.calcPlusBtn = slot0.calcPanel:Find("calc/base/plus")
	slot0.calcTxt = slot0.calcPanel:Find("calc/base/count/Text")
	slot0.calcMaxBtn = slot0.calcPanel:Find("calc/max")
	slot0.itemInfo = slot0.calcPanel:Find("item_bg")
	slot0.itemInfoIcon = slot0.itemInfo:Find("icon")
	slot0.itemInfoCount = slot0.itemInfo:Find("kc")
	slot0.modBtn = slot0.calcPanel:Find("confirm_btn")
	slot0.fittingBtn = slot0.modPanel:Find("desc/fitting_btn")
	slot0.fittingBtnEffect = slot0.fittingBtn:Find("anim/ShipBlue02")
	slot0.fittingPanel = slot0.rightPanel:Find("fitting_panel")

	setActive(slot0.fittingPanel, false)

	slot0.fittingAttrPanel = slot0.fittingPanel:Find("desc/middle")
	slot0.phasePic = slot0.fittingPanel:Find("title/phase")
	slot0.phaseSlider = slot0.fittingPanel:Find("desc/top/slider"):GetComponent(typeof(Slider))
	slot0.phaseSliderTxt = slot0.fittingPanel:Find("desc/top/precent")
	slot0.prePhaseSlider = slot0.fittingPanel:Find("desc/top/pre_slider"):GetComponent(typeof(Slider))
	slot0.fittingNeedMask = slot0.fittingPanel:Find("desc/top/mask")
	slot0.fittingCalcPanel = slot0.fittingPanel:Find("desc/bottom")
	slot0.fittingCalcMinusBtn = slot0.fittingCalcPanel:Find("calc/base/minus")
	slot0.fittingCalcPlusBtn = slot0.fittingCalcPanel:Find("calc/base/plus")
	slot0.fittingCalcTxt = slot0.fittingCalcPanel:Find("calc/base/count/Text")
	slot0.fittingCalcMaxBtn = slot0.fittingCalcPanel:Find("calc/max")
	slot0.fittingItemInfo = slot0.fittingCalcPanel:Find("item_bg")
	slot0.fittingItemInfoIcon = slot0.fittingItemInfo:Find("icon")
	slot0.fittingItemInfoCount = slot0.fittingItemInfo:Find("kc")
	slot0.fittingConfirmBtn = slot0.fittingCalcPanel:Find("confirm_btn")
	slot0.fittingCancelBtn = slot0.fittingCalcPanel:Find("cancel_btn")
	slot0.msgPanel = slot0.blurPanel:Find("msg_panel")

	setActive(slot0.msgPanel, false)

	slot0.versionPanel = slot0._tf:Find("version_panel")

	setActive(slot0.versionPanel, false)

	slot0.preViewer = slot0._tf:Find("preview")
	slot0.preViewerFrame = slot0._tf:Find("preview/frame")

	setText(slot0.preViewerFrame:Find("bg/title/Image"), i18n("word_preview"))
	setActive(slot0.preViewer, false)

	slot0.sea = slot0.preViewerFrame:Find("sea")
	slot0.rawImage = slot0.sea:GetComponent("RawImage")

	setActive(slot0.rawImage, false)

	slot0.seaLoading = slot0.preViewerFrame:Find("bg/loading")
	slot0.healTF = slot0._tf:Find("resources/heal")
	slot0.healTF.transform.localPosition = Vector3(-360, 50, 40)

	setActive(slot0.healTF, false)

	slot0.stages = slot0.preViewerFrame:Find("stageScrollRect/stages")
	slot0.breakView = slot0.preViewerFrame:Find("content/Text")
	slot0.previewAttrPanel = slot0._tf:Find("preview/attrs_panel/attr_panel")
	slot0.previewAttrContainer = slot0.previewAttrPanel:Find("content")

	setText(slot0._tf:Find("preview/attrs_panel/Text"), i18n("meta_energy_preview_tip"))
	setText(slot0._tf:Find("preview/attrs_panel/desc"), i18n("meta_energy_preview_title"))

	slot0.helpBtn = slot0.top:Find("helpBtn")
	slot0.exchangeBtn = slot0.top:Find("exchangeBtn")
	slot0.itemUnlockBtn = slot0.top:Find("itemUnlockBtn")
	slot0.bottomWidth = slot0.bottomPanel.rect.height
	slot0.topWidth = slot0.topPanel.rect.height * 2
	slot0.taskTFs = {}
	slot0.leanTweens = {}
	slot0.unlockPanel = slot0.blurPanel:Find("unlock_panel")

	setActive(slot0.unlockPanel, false)

	slot0.svQuickExchange = BlueprintQuickExchangeView.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	local slot8, slot1_1, slot2_1
	slot1_1 = getProxy(TechnologyProxy):getConfigMaxVersion()

	if not slot0_1.contextData.shipBluePrintVO then
		slot2_1 = {}

		for slot6 = 1, slot1_1 do
			slot2_1[slot6] = 0
		end

		for slot6, slot7 in pairs(slot0_1.bluePrintByIds) do
			slot8 = slot7:getConfig("blueprint_version")
			slot2_1[slot8] = slot2_1[slot8] + (slot7.state == ShipBluePrint.STATE_UNLOCK and 1 or 0)

			if slot7.state == ShipBluePrint.STATE_DEV then
				slot0_1.contextData.shipBluePrintVO = slot0_1.contextData.shipBluePrintVO or slot7

				break
			end
		end

		if not slot0_1.contextData.shipBluePrintVO then
			for slot6 = 1, slot1_1 do
				slot0_1.version = slot6

				if slot2_1[slot6] <= 4 then
					break
				end
			end

			slot0_1:emit(ShipBluePrintMediator.SET_TECHNOLOGY_VERSION, slot0_1.version)
		end
	end

	slot0_1:switchHide()
	slot0_1:initShips()
	onButton(slot0_1, slot0_1.speedupBtn, function ()
		slot0_1:emit(ShipBluePrintMediator.ON_CLICK_SPEEDUP_BTN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.startBtn, function ()
		if not slot0_1.contextData.shipBluePrintVO then
			return
		end

		slot0_1:emit(ShipBluePrintMediator.ON_START, slot0_1.contextData.shipBluePrintVO.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.finishedBtn, function ()
		if not slot0_1.contextData.shipBluePrintVO then
			return
		end

		slot0_1:emit(ShipBluePrintMediator.ON_FINISHED, slot0_1.contextData.shipBluePrintVO.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.itemUnlockBtn, function ()
		if not slot0_1.contextData.shipBluePrintVO then
			return
		end

		slot0_1:showUnlockPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.preViewBtn, function ()
		slot0_1:openPreView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.seaLoading, function ()
		if not slot0_1.previewer then
			slot0_1:showBarrage()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.preViewer, function ()
		slot0_1:closePreview()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.eyeTF, function ()
		if slot0_1.isSwitchAnim then
			return
		end

		slot0_1:switchHide()
		slot0_1:switchState(slot7_0, not slot0_1.flag)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.main, function ()
		if slot0_1.isSwitchAnim then
			return
		end

		if not slot0_1.flag then
			slot0_1:switchHide()
			slot0_1:switchState(slot7_0, not slot0_1.flag)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[isActive(slot0_1.fittingPanel) and "help_shipblueprintui_luck" or "help_shipblueprintui"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exchangeBtn, function ()
		slot0_1.svQuickExchange:Load()
		slot0_1.svQuickExchange:ActionInvoke("Show")
		slot0_1.svQuickExchange:ActionInvoke("UpdateBlueprint", slot0_1.contextData.shipBluePrintVO)
	end)
	setText(slot0_1.modPanel:Find("switch/Text"), i18n("tech_shadow_change_button_1"))
	onButton(slot0_1, slot0_1.modPanel:Find("switch"), function ()
		slot0_1:switchState(slot7_0, true, function ()
			slot0_1.isPhantom = true

			setActive(slot0_1.phantomPanel, slot0_1.isPhantom)
			setActive(slot0_1.modPanel, not slot0_1.isPhantom)
		end)
	end, SFX_PANEL)
	setText(slot0_1.phantomPanel:Find("switch/Text"), i18n("tech_shadow_change_button_2"))
	onButton(slot0_1, slot0_1.phantomPanel:Find("switch"), function ()
		slot0_1:switchState(slot7_0, true, function ()
			slot0_1.isPhantom = false

			setActive(slot0_1.phantomPanel, slot0_1.isPhantom)
			setActive(slot0_1.modPanel, not slot0_1.isPhantom)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnPhantom, function ()
		slot0_1:emit(ShipBluePrintMediator.OPEN_PHANTOM_LAYER, slot0_1.version)
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1.blurPanel, {
		pbList = {
			slot0_1.rightPanel:Find("task_list"),
			slot0_1.rightPanel:Find("mod_panel"),
			slot0_1.leftPanle:Find("property_panel"),
			slot0_1.bottomPanel:Find("ships/bg")
		}
	})
	setText(slot0_1.msgPanel:Find("window/top/bg/infomation/title"), i18n("title_info"))
	onButton(slot0_1, slot0_1.msgPanel:Find("window/top/btnBack"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.msgPanel, slot0_1.top)
		setActive(slot0_1.msgPanel, false)
	end, SFX_CANCEL)
	setText(slot0_1.msgPanel:Find("window/confirm_btn/Text"), i18n("text_confirm"))
	onButton(slot0_1, slot0_1.msgPanel:Find("window/confirm_btn"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.msgPanel, slot0_1.top)
		setActive(slot0_1.msgPanel, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.msgPanel:Find("bg"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.msgPanel, slot0_1.top)
		setActive(slot0_1.msgPanel, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.unlockPanel:Find("window/top/btnBack"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.unlockPanel, slot0_1.top)
		setActive(slot0_1.unlockPanel, false)
	end, SFX_CANCEL)
	setText(slot0_1.unlockPanel:Find("window/confirm_btn/Text"), i18n("text_confirm"))
	setText(slot0_1.unlockPanel:Find("window/cancel_btn/Text"), i18n("text_cancel"))
	setText(slot0_1.unlockPanel:Find("window/top/bg/infomation/title"), i18n("title_info"))
	onButton(slot0_1, slot0_1.unlockPanel:Find("window/cancel_btn"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.unlockPanel, slot0_1.top)
		setActive(slot0_1.unlockPanel, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.unlockPanel:Find("bg"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.unlockPanel, slot0_1.top)
		setActive(slot0_1.unlockPanel, false)
	end, SFX_CANCEL)
	GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "version_" .. slot0_1.version, slot0_1.versionBtn)
	slot0_1:updateVersionBtnTip()

	if slot1_1 > 1 then
		onButton(slot0_1, slot0_1.versionBtn, function ()
			if slot0_1.cbTimer then
				return
			end

			setActive(slot0_1.versionPanel, true)
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.versionPanel)
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.versionPanel:Find("bg"), function ()
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.versionPanel, slot0_1._tf)
			setActive(slot0_1.versionPanel, false)
		end, SFX_CANCEL)

		slot2_1 = UIItemList.New(slot0_1.versionPanel:Find("window/content"), slot0_1.versionPanel:Find("window/content/version_1"))

		slot2_1:make(function (slot0, slot1_2, slot2)
			slot1_2 = slot1_2 + 1

			if slot0 == UIItemList.EventUpdate then
				slot2.name = "version_" .. slot1_2

				GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "newVersion_" .. slot1_2, slot2:Find("image"))

				if slot0_1.version == slot1_2 then
					setActive(slot2:Find("choose"), true)
				else
					setActive(slot2:Find("choose"), false)
				end

				onButton(slot0_1, slot2, function ()
					slot0_1.version = slot1_2

					slot0_1:emit(ShipBluePrintMediator.SET_TECHNOLOGY_VERSION, slot0_1.version)

					slot0_1.contextData.shipBluePrintVO = nil

					GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "version_" .. slot0_1.version, slot0_1.versionBtn)
					slot0_1:initShips()
					slot0_1:updateVersionBtnTip()
					slot2_1:align(slot1_1)
					pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.versionPanel, slot0_1._tf)
					setActive(slot0_1.versionPanel, false)
				end, SFX_CANCEL)
			end
		end)
		slot2_1:align(slot1_1)
		slot0_1:updateVersionPanelBtnTip()
	end

	LeanTween.alpha(rtf(slot0_1.skillArrLeft), 0.25, 1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
	LeanTween.alpha(rtf(slot0_1.skillArrRight), 0.25, 1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()
end

slot0_0.updateVersionBtnTip = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(TechnologyProxy)
	slot2 = slot1:getConfigMaxVersion()
	slot3 = {}

	for slot7 = 1, slot2 do
		if slot7 ~= slot0.version then
			table.insert(slot3, slot7)
		end
	end

	setActive(slot0.versionBtn:Find("tip"), slot1:CheckPursuingCostTip(slot3))
end

slot0_0.updateVersionPanelBtnTip = function(slot0)
	local slot1, slot2, slot8
	slot1 = getProxy(TechnologyProxy)
	slot2 = slot1:getConfigMaxVersion()

	for slot6 = 1, slot2 do
		slot8 = slot0.versionPanel:Find("window/content/version_" .. slot6 .. "/tip")

		setActive(slot8, slot1:CheckPursuingCostTip({
			slot6
		}))
	end
end

slot0_0.updateAllPursuingCostTip = function(slot0)
	slot0:updateVersionBtnTip()
	slot0:updateVersionPanelBtnTip()

	for slot4, slot5 in pairs(slot0.bluePrintItems) do
		slot5:updatePursuingTip()
	end
end

slot0_0.switchHide = function(slot0)
	local slot1
	slot1 = not slot0.flag

	LeanTween.cancel(slot0.bottomPanel)
	LeanTween.cancel(slot0.topPanel)
	LeanTween.cancel(slot0.topBg)

	if slot1 then
		LeanTween.moveY(slot0.bottomPanel, 0, slot7_0)
		LeanTween.moveY(slot0.topPanel, 0, slot7_0)
		LeanTween.moveY(slot0.topBg, 0, slot7_0)
	else
		LeanTween.moveY(slot0.bottomPanel, -slot0.bottomWidth, slot7_0)
		LeanTween.moveY(slot0.topPanel, slot0.topWidth, slot7_0)
		LeanTween.moveY(slot0.topBg, slot0.topWidth, slot7_0)
	end

	setActive(slot0.nameTF, slot1)
	setActive(slot0.stateInfo, slot1)
	setActive(slot0.helpBtn, slot1)
	setActive(slot0.exchangeBtn, slot1)
	setActive(slot0.btnPhantom, slot1)
	setImageAlpha(slot0.itemUnlockBtn, slot1 and 1 or 0)
	setImageRaycastTarget(slot0.itemUnlockBtn, slot1)
	setImageAlpha(slot0.speedupBtn, slot1 and 1 or 0)
	setImageRaycastTarget(slot0.speedupBtn, slot1)
end

slot0_0.switchState = function(slot0_1, slot1_1, slot2, slot3_1, slot4)
	local slot5
	slot5 = {}

	if slot0_1.flag then
		table.insert(slot5, function (slot0)
			slot0_1.flag = false

			slot0_1:switchUI(slot1_1, {
				-slot0_1.leftPanle.rect.width - 400,
				slot0_1.rightPanel.rect.width + 400
			}, slot0)
		end)
	end

	table.insert(slot5, function (slot0)
		existCall(slot3_1)

		return slot0()
	end)

	if slot2 then
		table.insert(slot5, function (slot0)
			slot0_1.flag = true

			if slot0_1.isFate or slot0_1.isPhantom then
				slot0_1:switchUI(slot1_1, {
					-slot0_1.leftPanle.rect.width - 400,
					0,
					-slot0_1.leftPanle.rect.width / 2
				}, slot0)
			else
				slot0_1:switchUI(slot1_1, {
					0,
					0,
					0
				}, slot0)
			end
		end)
	end

	seriesAsync(slot5, slot4)
end

slot0_0.switchUI = function(slot0_1, slot1_1, slot2_1, slot3_1)
	LeanTween.cancel(slot0_1.leftPanle)
	LeanTween.cancel(slot0_1.rightPanel)
	LeanTween.cancel(slot0_1.centerPanel)

	slot0_1.isSwitchAnim = true

	parallelAsync({
		function (slot0)
			LeanTween.moveX(slot0_1.leftPanle, slot2_1[1], slot1_1):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			LeanTween.moveX(slot0_1.rightPanel, slot2_1[2], slot1_1):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			if slot2_1[3] then
				LeanTween.moveX(slot0_1.centerPanel, slot2_1[3], slot1_1):setOnComplete(System.Action(slot0))
			else
				slot0()
			end
		end
	}, function ()
		slot0_1.isSwitchAnim = false

		return slot3_1()
	end)
end

slot0_0.createShipItem = function(slot0, slot1_1)
	local slot2, slot5
	slot2 = {
		init = function (slot0)
			slot0._go = slot1_1
			slot0._tf = tf(slot1_1)
			slot0.icon = slot0._tf:Find("icon")
			slot0.state = slot0._tf:Find("state")
			slot0.count = slot0._tf:Find("count")
			slot0.tip = slot0._tf:Find("tip")
		end,
		update = function (slot0_2, slot1_2, slot2)
			SetCompomentEnabled(slot0_2._tf, typeof(Toggle), slot1_2.id > 0)

			slot0_2.shipBluePrintVO = slot1_2

			setActive(slot0_2.state, slot0_2.shipBluePrintVO.id > 0)
			setActive(slot0_2.count, slot0_2.shipBluePrintVO.id > 0)

			if slot0_2.shipBluePrintVO.id > 0 then
				local slot4_2
				LoadSpriteAsync("shipdesignicon/" .. slot0_2.shipBluePrintVO:getShipVO():getPainting(), "", function (slot0)
					if slot0_2.shipBluePrintVO.id > 0 and string.find(slot0.name, slot0_2.shipBluePrintVO:getShipVO():getPainting()) then
						setImageSprite(slot0_2.icon, slot0)
					end
				end)

				slot4_2 = {
					tip = false,
					pursuing = slot1_2:isPursuing(),
					fate = slot1_2:canFateSimulation()
				}

				switch(slot1_2.state, {
					[ShipBluePrint.STATE_LOCK] = function ()
						slot4_2.state = "lock" .. (slot1_2:getUnlockItem() and "_item" or "")
					end,
					[ShipBluePrint.STATE_DEV] = function ()
						slot4_2.state = "research"
					end,
					[ShipBluePrint.STATE_DEV_FINISHED] = function ()
						slot4_2.state = slot4_2.fate and "fate" or "dev"
						slot4_2.tip = true
					end,
					[ShipBluePrint.STATE_UNLOCK] = function ()
						slot4_2.state = slot4_2.fate and "fate" or "dev"
					end
				})
				setText(slot0_2.count, slot2.count > 999 and "999+" or slot2.count)
				setActive(slot0_2.count:Find("icon"), not slot4_2.pursuing)
				setActive(slot0_2.count:Find("icon_2"), slot4_2.pursuing)
				setText(slot0_2.state:Find("dev/Text"), slot0_2.shipBluePrintVO.level)

				if slot4_2.fate then
					GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "icon_phase_" .. slot0_2.shipBluePrintVO.fateLevel, slot0_2.state:Find("fate/Image"), true)
				end

				eachChild(slot0_2.state, function (slot0)
					setActive(slot0, slot0.name == slot4_2.state)
				end)
				setActive(slot0_2.tip, slot4_2.tip)

				return
			end

			LoadSpriteAsync("shipdesignicon/empty", "", function (slot0)
				if slot0_2.shipBluePrintVO.id < 0 then
					setImageSprite(slot0_2.icon, slot0)
				end
			end)
			setActive(slot0_2.tip, false)
		end,
		updateSelectedStyle = function (slot0, slot1)
			LeanTween.cancel(slot0.icon)
			LeanTween.moveY(slot0.icon, slot1 and 0 or -25, 0.1)
		end,
		updatePursuingTip = function (slot0)
			setActive(slot0.count:Find("icon_2/tip"), slot0.shipBluePrintVO.id > 0 and slot0.shipBluePrintVO:isPursuingCostTip())
		end
	}

	slot2:init()

	slot5 = slot2.count

	onButton(slot0, slot5:Find("icon_2"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("blueprint_catchup_by_gold_help")
		})
	end, SFX_PANEL)

	return slot2
end

slot0_0.initShips = function(slot0_1)
	local slot1, slot3
	slot0_1:checkStory()
	slot0_1:filterBlueprints()

	if not slot0_1.itemList then
		slot0_1.bluePrintItems = {}
		slot3 = slot0_1.shipContainer
		slot0_1.itemList = UIItemList.New(slot0_1.shipContainer, slot3:Find("ship_tpl"))
		slot1 = slot0_1.itemList

		slot1:make(function (slot0, slot1, slot2_2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				onToggle(slot0_1, slot2_2, function (slot0)
					if slot0 then
						if slot0_1.cbTimer then
							slot0_1.cbTimer:Stop()

							slot0_1.cbTimer = nil
						end

						slot0_1:clearLeanTween()

						slot0_1.contextData.shipBluePrintVO = slot0_1.bluePrintItems[slot2_2].shipBluePrintVO

						if slot0_1.nowShipId ~= slot0_1.contextData.shipBluePrintVO.id then
							slot0_1.nowShipId = slot0_1.contextData.shipBluePrintVO.id

							slot0_1:switchState(slot7_0, true, function ()
								slot0_1:setSelectedBluePrint()
							end)
						else
							slot0_1:setSelectedBluePrint()
						end
					end

					slot0_1.bluePrintItems[slot2_2]:updateSelectedStyle(slot0)
				end, SFX_PANEL)

				slot0_1.bluePrintItems[slot2_2] = slot0_1.bluePrintItems[slot2_2] or slot0_1:createShipItem(slot2_2)
				slot3 = slot0_1.filterBlueprintVOs[slot1 + 1]

				if slot3.id > 0 then
					slot0_1.bluePrintItems[slot2_2]:update(slot3, slot0_1:getItemById(slot3:getItemId()))
					slot0_1.bluePrintItems[slot2_2]:updatePursuingTip()
				else
					slot0_1.bluePrintItems[slot2_2]:update(slot3, nil)
				end

				triggerToggle(slot2_2, false)
			end
		end)
	end

	setActive(slot0_1.shipContainer, false)
	slot0_1.itemList:align(#slot0_1.filterBlueprintVOs)
	setActive(slot0_1.shipContainer, true)

	if not slot0_1.contextData.shipBluePrintVO or underscore.all(slot0_1.filterBlueprintVOs, function (slot0)
		return slot0_1.contextData.shipBluePrintVO.id ~= slot0.id
	end) then
		slot0_1.contextData.shipBluePrintVO = slot0_1.filterBlueprintVOs[1]
	end

	eachChild(slot0_1.shipContainer, function (slot0)
		if slot0_1.contextData.shipBluePrintVO.id == slot0_1.bluePrintItems[slot0].shipBluePrintVO.id then
			triggerToggle(slot0, true)
		end
	end)
end

slot0_0.filterBlueprints = function(slot0)
	local slot1
	if slot0.contextData.shipBluePrintVO then
		slot0.version = slot0.contextData.shipBluePrintVO:getConfig("blueprint_version")

		slot0:emit(ShipBluePrintMediator.SET_TECHNOLOGY_VERSION, slot0.version)
	end

	slot0.filterBlueprintVOs = {}
	slot1 = 0

	for slot5, slot6 in pairs(slot0.bluePrintByIds) do
		if slot6:getConfig("blueprint_version") == slot0.version then
			table.insert(slot0.filterBlueprintVOs, slot6)

			slot1 = slot1 + 1
		end
	end

	for slot5 = slot1, 5 do
		table.insert(slot0.filterBlueprintVOs, {
			id = -1,
			state = -1
		})
	end

	table.sort(slot0.filterBlueprintVOs, CompareFuncs({
		function (slot0)
			return -slot0.state
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.getSelectedBluePrintResList = function(slot0, slot1)
	local slot2, slot3, slot9, slot15
	slot2 = {}
	slot3 = slot1:getShipVO():getPainting()
	slot4 = slot1:getTaskIds()

	table.insert(slot2, "painting/" .. slot3)

	if checkABExist("painting/" .. slot3 .. "_blueprint") then
		table.insert(slot2, "painting/" .. slot3 .. "_blueprint")
	end

	if PLATFORM_CODE == PLATFORM_CH then
		if checkABExist("painting/" .. slot3 .. "_hx") then
			table.insert(slot2, "painting/" .. slot3 .. "_hx")
		end

		if checkABExist("painting/" .. slot3 .. "n_hx") then
			table.insert(slot2, "painting/" .. slot3 .. "n_hx")
		end

		if checkABExist("painting/" .. slot3 .. "n") then
			table.insert(slot2, "painting/" .. slot3 .. "n")
		end
	end

	if slot1:canFateSimulation() then
		for slot8 = 1, slot1:getMaxFateLevel() do
			slot9 = slot1:getFateStrengthenConfig(slot8)

			if slot9 and slot9.special == 1 and type(slot9.special_effect) == "table" then
				for slot13, slot14 in ipairs(slot9.special_effect) do
					if slot14[1] == ShipBluePrint.STRENGTHEN_TYPE_CHANGE_SKILL then
						slot15 = slot14[2][2]

						if slot15 then
							table.insert(slot2, "tecfateskillicon/skill_" .. slot15)
							table.insert(slot2, "tecfateskillicon/skill_on_" .. slot15)
						end

						break
					end
				end
			end
		end
	end

	return slot2
end

slot0_0.downloadSelectedBluePrintResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getSelectedBluePrintResList(slot1), function ()
		if slot0_1.exited then
			return
		end

		slot2_1()
	end)
end

slot0_0.setSelectedBluePrint = function(slot0_1)
	local slot1_1
	assert(slot0_1.contextData.shipBluePrintVO, "should exist blue print")

	slot1_1 = slot0_1.contextData.shipBluePrintVO

	slot0_1:downloadSelectedBluePrintResList(slot1_1, function ()
		local slot0, slot3
		slot0_1:updateInfo()
		slot0_1:updatePainting()
		slot0_1:updateProperty()

		slot0 = slot1_1:isUnlock()

		setActive(slot0_1.taskListPanel, not slot0)
		setActive(slot0_1.attrDisableBtn, not slot0)

		if slot0 then
			if not slot1_1:canFateSimulation() or not pg.NewStoryMgr.GetInstance():IsPlayed(slot1_1:getConfig("luck_story")) then
				slot0_1.isFate = false
			end

			slot0_1:updateMod()
			slot0_1:updatePhantomQuest()
		else
			slot0_1.isFate = false

			slot0_1:updateTaskList()
			triggerToggle(slot0_1.initBtn, true)
		end

		slot3 = slot0 and slot0_1.isPhantom

		setActive(slot0_1.phantomPanel, slot3)

		slot3 = slot0 and slot0_1.isFate

		setActive(slot0_1.fittingPanel, slot3)
		setActive(slot0_1.modPanel, slot0 and not slot0_1.isFate and not slot0_1.isPhantom)
		setActive(slot0_1.itemUnlockBtn, not slot0 and slot1_1:getUnlockItem())

		if slot1_1:isDeving() then
			slot0_1:emit(ShipBluePrintMediator.ON_CHECK_TAKES, slot1_1.id)
		end
	end)
end

slot0_0.updateMod = function(slot0)
	local slot1
	if slot0.noUpdateMod then
		return
	end

	slot1 = slot0.contextData.shipBluePrintVO

	if not slot1 or not slot1:isUnlock() or not slot1:isFetched() then
		return
	end

	slot0:updateModPanel()
	slot0:updateModAdditionPanel()
end

slot0_0.updateModInfo = function(slot0, slot1_1)
	local slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot3_1
	slot2 = slot0:getShipById(slot1_1.shipId)
	slot3_1 = slot0.contextData.shipBluePrintVO
	slot4 = intProperties(slot3_1:getShipProperties(slot2))
	slot5 = intProperties(slot1_1:getShipProperties(slot2))
	slot6 = Clone(slot1_1)
	slot6.level = slot6:getMaxLevel()
	slot7 = intProperties(slot6:getShipProperties(slot2))

	slot8 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16
		slot4 = slot0:Find("attr_bg/name")
		slot5 = slot0:Find("attr_bg/value")
		slot6 = slot0:Find("attr_bg/max")
		slot7 = slot0:Find("slider"):GetComponent(typeof(Slider))
		slot8 = slot0:Find("pre_slider"):GetComponent(typeof(Slider))
		slot9 = slot0:Find("exp")

		if slot1_1:isMaxLevel() then
			slot3 = slot2
		end

		setText(slot6, slot3)
		setText(slot4, AttributeType.Type2Name(slot1))
		setText(slot5, slot2)

		slot10, slot11 = slot3_1:getBluePrintAddition(slot1)
		slot12 = table.indexof(ShipModAttr.BLUEPRINT_ATTRS, slot1)
		slot13 = slot3_1:getExpRetio(slot12)
		slot7.value = slot11 / slot13
		slot14, slot15 = slot1_1:getBluePrintAddition(slot1)
		slot16 = slot1_1:getExpRetio(slot12)

		setText(slot9, math.floor(slot15) .. "/" .. slot13)

		slot8.value = math.floor(slot10) < math.floor(slot14) and 1 or slot15 / slot16
	end

	slot9 = 0

	for slot13, slot14 in pairs(slot5) do
		if table.contains(ShipModAttr.BLUEPRINT_ATTRS, slot13) then
			slot9 = slot9 + 1

			slot8(slot0.attrContainer:Find(slot13), slot13, slot14, slot7[slot13] or 0)
		end
	end

	slot0.modLevel.text = slot0:formatModLvTxt(slot1_1.level, slot1_1:getMaxLevel())
	slot10 = slot3_1:getNextLevelExp()

	if slot10 == -1 then
		slot0.levelSlider.value = 1
	else
		slot0.levelSlider.value = slot3_1.exp / slot10
	end

	slot10 = slot1_1:getNextLevelExp()

	if slot10 == -1 then
		setText(slot0.levelSliderTxt, "MAX")

		slot0.preLevelSlider.value = 1
	else
		setText(slot0.levelSliderTxt, slot1_1.exp .. "/" .. slot1_1:getNextLevelExp())

		slot0.preLevelSlider.value = slot3_1.level < slot1_1.level and 1 or slot1_1.exp / slot10
	end

	slot11, slot12 = slot1_1:isShipModMaxLevel(slot2)

	setActive(slot0.needLevelTxt, slot11)
	setActive(slot0.levelSliderTxt, not slot11)

	if slot11 then
		setText(slot0.needLevelTxt, i18n("buleprint_need_level_tip", slot12))

		slot0.levelSlider.value = 1
	end
end

slot0_0.inModAnim = function(slot0)
	return slot0.inAnim
end

slot0_0.formatModLvTxt = function(slot0, slot1, slot2)
	return "<size=45>" .. slot1 .. "</size>/<size=27>" .. slot2 .. "</size>"
end

slot8_0 = 0.2

slot0_0.doModAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot0_1:clearLeanTween()

	slot0_1.inAnim = true
	slot3 = {}
	slot4_1 = slot2_1:getMaxLevel()

	if slot1_1.level ~= slot4_1 then
		local slot5_1
		slot5_1 = function(slot0, slot1, slot2)
			slot0 = Clone(slot0)
			slot0.level = slot1
			slot0.exp = slot2

			return slot0
		end

		slot0_1.preLevelSlider.value = 0

		for slot9_1 = slot1_1.level, slot2_1.level do
			local slot10_1, slot11_1
			slot10_1 = slot9_1 == slot1_1.level and slot1_1.exp / slot1_1:getNextLevelExp() or 0
			slot11_1 = slot9_1 == slot2_1.level and slot2_1.level ~= slot4_1 and slot2_1.exp / slot2_1:getNextLevelExp() or 1

			table.insert(slot3, function (slot0_2)
				TweenValue(go(slot0_1.levelSlider), slot10_1, slot11_1, slot8_0, nil, function (slot0)
					slot0_1.levelSlider.value = slot0
				end, function ()
					local slot0, slot1
					slot0 = slot9_1 == slot1_1.level and slot1_1
					slot0 = slot0 or slot5_1(slot1_1, slot9_1, 0)
					slot1 = slot9_1 == slot2_1.level and slot2_1
					slot1 = slot1 or slot5_1(slot1_1, slot9_1 + 1, 0)

					slot0_1:doAttrsAinm(slot0, slot1, slot0_2)

					slot0_1.modLevel.text = slot0_1:formatModLvTxt(slot1.level, slot4_1)
				end)
			end)
		end

		table.insert(slot0_1.leanTweens, slot0_1.levelSlider)
	else
		local slot5_1_1
		slot4_1 = slot2_1:getMaxFateLevel()

		slot5_1_1 = function(slot0, slot1, slot2)
			slot0 = Clone(slot0)
			slot0.fateLevel = slot1
			slot0.exp = slot2

			return slot0
		end

		slot0_1.prePhaseSlider.value = 0

		for slot9_1_1 = slot1_1.fateLevel, slot2_1.fateLevel do
			local slot10_1_1, slot11_1_1
			slot10_1_1 = slot9_1_1 == slot1_1.fateLevel and slot1_1.exp / slot1_1:getNextFateLevelExp() or 0
			slot11_1_1 = slot9_1_1 == slot2_1.fateLevel and slot2_1.fateLevel ~= slot4_1 and slot2_1.exp / slot2_1:getNextFateLevelExp() or 1

			table.insert(slot3, function (slot0_2)
				TweenValue(go(slot0_1.phaseSlider), slot10_1_1, slot11_1_1, slot8_0, nil, function (slot0)
					slot0_1.phaseSlider.value = slot0
				end, function ()
					local slot0, slot1
					slot0 = slot9_1_1 == slot1_1.fateLevel and slot1_1 or slot5_1_1(slot1_1, slot9_1_1, 0)
					slot1 = slot9_1_1 == slot2_1.fateLevel and slot2_1
					slot1 = slot1 or slot5_1_1(slot1_1, slot9_1_1 + 1, 0)

					slot0_1:updateFittingAttrPanel(slot1)
					GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "phase_" .. math.min(slot1.fateLevel + 1, slot1:getMaxFateLevel()), slot0_1.phasePic, true)
					slot0_2()
				end)
			end)
		end

		table.insert(slot0_1.leanTweens, slot0_1.phaseSlider)
	end

	seriesAsync(slot3, function ()
		slot0_1.noUpdateMod = false

		slot0_1:updateMod()

		slot0_1.inAnim = false
	end)
end

slot0_0.doAttrsAinm = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot13, slot16, slot18, slot22, slot24
	slot4 = {}
	slot5 = slot0_1:getShipById(slot1.shipId)
	slot6 = intProperties(slot1:getShipProperties(slot5))
	slot7 = intProperties(slot2:getShipProperties(slot5))

	for slot11, slot12 in ipairs(ShipModAttr.BLUEPRINT_ATTRS) do
		if slot12 ~= AttributeType.AntiAircraft then
			local slot14_1, slot15_1, slot19_1, slot20_1, slot21_1, slot23_1, slot25_1, slot26_1
			slot13 = slot0_1.attrContainer
			slot13 = slot13:Find(slot12)
			slot14_1 = slot13:Find("attr_bg/value")
			slot14_1 = slot14_1:GetComponent(typeof(Text))
			slot15_1 = slot13:Find("slider")
			slot15_1 = slot15_1:GetComponent(typeof(Slider))
			slot16 = slot13:Find("pre_slider")
			slot18 = slot1:getExpRetio(table.indexof(ShipModAttr.BLUEPRINT_ATTRS, slot12))
			slot19_1 = slot6[slot12]
			slot20_1 = slot7[slot12]
			slot21_1, slot22 = slot1:getBluePrintAddition(slot12)
			slot23_1, slot24 = slot2:getBluePrintAddition(slot12)
			slot25_1 = slot22 / slot18
			slot26_1 = slot24 / slot18
			slot16:GetComponent(typeof(Slider)).value = 0

			table.insert(slot4, function (slot0)
				slot0_1:doAttrAnim(slot15_1, slot14_1, slot25_1, slot26_1, math.floor(slot21_1), math.floor(slot23_1), slot19_1, slot20_1, slot0)
			end)
		end
	end

	parallelAsync(slot4, slot3)
end

slot9_0 = 0.1

slot0_0.doAttrAnim = function(slot0, slot1_1, slot2_1, slot3, slot4, slot5, slot6_1, slot7_1, slot8_1, slot9_1)
	local slot10
	table.insert(slot0.leanTweens, slot1_1)

	slot10 = {}

	for slot14_1 = slot5, slot6_1 do
		local slot15_1, slot16_1
		slot15_1 = slot14_1 == slot5 and slot3 or 0
		slot16_1 = slot14_1 == slot6_1 and slot4 or 1

		table.insert(slot10, function (slot0_2)
			TweenValue(go(slot1_1), slot15_1, slot16_1, slot9_0, nil, function (slot0)
				slot1_1.value = slot0
			end, function ()
				slot2_1.text = slot8_1 - math.min(slot6_1 - slot14_1, slot8_1 - slot7_1)

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot10, function ()
		slot9_1()
	end)
end

slot0_0.clearLeanTween = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.leanTweens) do
		if LeanTween.isTweening(go(slot6)) then
			LeanTween.cancel(go(slot6))
		end
	end

	if slot0.inAnim then
		slot0.inAnim = nil

		if not slot1 then
			slot0.noUpdateMod = false
		end
	end

	slot0.leanTweens = {}
end

slot0_0.updateModPanel = function(slot0_1)
	local slot2, slot5, slot9, slot10, slot11, slot12, slot13, slot15, slot1_1, slot4_1, slot6_1, slot7_1, slot8_1
	slot1_1 = slot0_1.contextData.shipBluePrintVO
	slot2 = slot0_1:getShipById(slot1_1.shipId)
	slot4_1 = slot0_1:getItemById(slot1_1:getConfig("strengthen_item"))
	slot5 = slot4_1.count == 0 and slot1_1:isPursuing()
	slot6_1 = 0
	slot7_1, slot8_1 = nil

	if slot5 then
		local slot9_1, slot10_1
		slot9_1 = getProxy(TechnologyProxy)
		slot7_1 = math.min(slot9_1:calcMaxPursuingCount(slot1_1), slot1_1:getUseageMaxItem())

		slot8_1 = function(slot0)
			local slot3, slot4, slot5
			slot3 = Clone(slot1_1)

			slot3:addExp(slot0 * slot1_1:getItemExp())
			slot0_1:updateModInfo(slot3)
			setText(slot0_1.calcTxt, slot0)

			slot4 = slot1_1:isRarityUR()
			slot5 = TechnologyProxy.getPursuingDiscount(slot9_1:getPursuingTimes(slot4) + slot6_1 + 1, slot4)

			setText(slot0_1.itemInfoIcon:Find("icon_bg/count"), slot1_1:getPursuingPrice(slot5))
			setActive(slot0_1.itemInfo:Find("no_cost"), slot5 == 0)
			setActive(slot0_1.itemInfo:Find("discount"), slot5 > 0 and slot5 < 100)

			if slot5 > 0 and slot5 < 100 then
				setText(slot0_1.itemInfo:Find("discount/Text"), 100 - slot5 .. "%OFF")
			end

			setActive(slot0_1.modBtn:Find("pursuing_cost"), slot6_1 > 0)
			setText(slot0_1.modBtn:Find("pursuing_cost/Text"), slot9_1:calcPursuingCost(slot1_1, slot0))
		end

		slot10_1 = {
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResGold
		}

		updateDrop(slot0_1.itemInfoIcon, slot10_1)
		onButton(slot0_1, slot0_1.itemInfoIcon, function ()
			local slot0
			if LOCK_TECHNOLOGY_PURSUING_TIP then
				slot0_1:emit(BaseUI.ON_DROP, slot10_1)
			else
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("blueprint_catchup_by_gold_help")
				})
			end
		end, SFX_PANEL)
		setScrollText(findTF(slot0_1.itemInfo, "name/Text"), slot10_1:getConfig("name"))

		slot15 = getProxy(PlayerProxy)
		slot15 = slot15:getRawData()

		setText(slot0_1.itemInfoCount, i18n("tec_tip_material_stock") .. ":" .. slot15:getResource(PlayerConst.ResGold))

		slot12 = slot0_1.itemInfo

		setText(slot12:Find("no_cost/Text"), i18n("tec_tip_no_consumption"))

		slot12 = slot0_1.modBtn

		setText(slot12:Find("pursuing_cost/word"), i18n("tec_tip_to_consumption"))
		onButton(slot0_1, slot0_1.modBtn, function ()
			local slot0
			if slot0_1:inModAnim() then
				return
			end

			if slot6_1 == 0 then
				return
			end

			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("blueprint_catchup_by_gold_confirm", slot9_1:calcPursuingCost(slot1_1, slot6_1)),
				onYes = function ()
					slot0_1:emit(ShipBluePrintMediator.ON_PURSUING, slot1_1.id, slot6_1)
				end
			})
		end, SFX_PANEL)
	else
		slot7_1 = math.min(slot4_1.count, slot1_1:getUseageMaxItem())

		slot8_1 = function(slot0)
			local slot3
			slot3 = Clone(slot1_1)

			slot3:addExp(slot0 * slot1_1:getItemExp())
			slot0_1:updateModInfo(slot3)
			setText(slot0_1.calcTxt, slot0)
		end

		updateDrop(slot0_1.itemInfoIcon, {
			type = DROP_TYPE_ITEM,
			id = slot4_1.id
		})
		onButton(slot0_1, slot0_1.itemInfoIcon, function ()
			ItemTipPanel.ShowItemTipbyID(slot4_1.id, i18n("title_item_ways", slot4_1:getConfig("name")))
		end, SFX_PANEL)
		setScrollText(findTF(slot0_1.itemInfo, "name/Text"), slot4_1:getConfig("name"))
		setText(slot0_1.itemInfoCount, i18n("tec_tip_material_stock") .. ":" .. slot4_1.count)

		slot10 = slot0_1.itemInfo

		setActive(slot10:Find("no_cost"), false)

		slot10 = slot0_1.itemInfo

		setActive(slot10:Find("discount"), false)

		slot10 = slot0_1.modBtn

		setActive(slot10:Find("pursuing_cost"), false)
		onButton(slot0_1, slot0_1.modBtn, function ()
			if slot0_1:inModAnim() then
				return
			end

			if slot6_1 == 0 then
				return
			end

			slot0_1:emit(ShipBluePrintMediator.ON_MOD, slot1_1.id, slot6_1)
		end, SFX_PANEL)
	end

	slot8_1(slot6_1)

	slot9 = 0
	slot10 = Clone(slot1_1)
	slot11 = slot1_1:getItemExp()

	while slot10.level < slot10:getMaxLevel() and slot10:getStrengthenConfig(math.min(slot10.level + 1, slot10:getMaxLevel())).need_lv <= slot2.level do
		slot9 = slot9 + 1

		slot10:addExp(slot11)
	end

	slot7_1 = math.min(slot7_1, slot9)

	pressPersistTrigger(slot0_1.calcMinusBtn, 0.5, function (slot0)
		if slot0_1:inModAnim() or slot1_1:isMaxLevel() or slot6_1 == 0 then
			slot0()

			return
		end

		slot6_1 = slot6_1 - 1

		slot8_1(slot6_1)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.calcPlusBtn, 0.5, function (slot0)
		if slot0_1:inModAnim() or slot1_1:isMaxLevel() or slot6_1 == slot7_1 then
			slot0()

			return
		end

		slot6_1 = slot6_1 + 1

		slot8_1(slot6_1)
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, slot0_1.calcMaxBtn, function ()
		if slot0_1:inModAnim() or slot1_1:isMaxLevel() or slot6_1 == slot7_1 then
			return
		end

		slot6_1 = slot7_1

		slot8_1(slot6_1)
	end, SFX_PANEL)
	setActive(slot0_1.calcMaxBtn, not slot5)

	slot12 = slot1_1:canFateSimulation()

	if slot12 then
		onButton(slot0_1, slot0_1.fittingBtn, function ()
			if slot0_1.isSwitchAnim then
				return
			end

			setActive(slot0_1.fittingBtnEffect, true)

			slot0_1.cbTimer = Timer.New(function ()
				slot0_1.cbTimer = nil

				setActive(slot0_1.fittingBtnEffect, false)
				slot0_1:switchState(slot7_0, true, function ()
					slot0_1.isFate = true

					setActive(slot0_1.fittingPanel, slot0_1.isFate)
					setActive(slot0_1.modPanel, not slot0_1.isFate)

					if not PlayerPrefs.HasKey("first_fate") then
						triggerButton(slot0_1.helpBtn)
						PlayerPrefs.SetInt("first_fate", 1)
						PlayerPrefs.Save()
					end
				end)
			end, 0.6)

			slot0_1.cbTimer:Start()
		end, SFX_PANEL)
		slot0_1:updateFittingPanel()

		if not inGuide then
			slot13 = pg.NewStoryMgr.GetInstance()

			slot13:Play(slot1_1:getConfig("luck_story"), function (slot0)
				local slot1
				if slot0 then
					slot1 = slot0_1

					slot1:buildStartAni("fateStartWindow", function ()
						triggerButton(slot0_1.fittingBtn)
					end)
				end
			end)
		end
	end

	setActive(slot0_1.calcPanel, not slot12)
	setActive(slot0_1.fittingBtn, slot12)
	setActive(slot0_1.fittingBtnEffect, false)
end

slot0_0.updateFittingPanel = function(slot0_1)
	local slot2, slot5, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot20, slot21, slot23, slot1_1, slot4_1, slot6_1, slot7_1, slot8_1, slot19_1
	slot1_1 = slot0_1.contextData.shipBluePrintVO
	slot2 = slot0_1:getShipById(slot1_1.shipId)
	slot4_1 = slot0_1:getItemById(slot1_1:getConfig("strengthen_item"))
	slot5 = slot4_1.count == 0 and slot1_1:isPursuing()
	slot6_1 = 0
	slot7_1, slot8_1 = nil

	if slot5 then
		local slot9_1, slot10_1
		slot9_1 = getProxy(TechnologyProxy)
		slot7_1 = math.min(slot9_1:calcMaxPursuingCount(slot1_1), slot1_1:getFateUseageMaxItem())

		slot8_1 = function(slot0)
			local slot3, slot4, slot5
			slot3 = Clone(slot1_1)

			slot3:addExp(slot0 * slot1_1:getItemExp())
			slot0_1:updateFittingInfo(slot3)
			setText(slot0_1.fittingCalcTxt, slot0)

			slot4 = slot1_1:isRarityUR()
			slot5 = TechnologyProxy.getPursuingDiscount(slot9_1:getPursuingTimes(slot4) + slot6_1 + 1, slot4)

			setText(slot0_1.fittingItemInfoIcon:Find("icon_bg/count"), slot1_1:getPursuingPrice(slot5))
			setActive(slot0_1.fittingItemInfo:Find("no_cost"), slot5 == 0)
			setActive(slot0_1.fittingItemInfo:Find("discount"), slot5 > 0 and slot5 < 100)

			if slot5 > 0 and slot5 < 100 then
				setText(slot0_1.fittingItemInfo:Find("discount/Text"), 100 - slot5 .. "%OFF")
			end

			setActive(slot0_1.fittingConfirmBtn:Find("pursuing_cost"), slot0 > 0)
			setText(slot0_1.fittingConfirmBtn:Find("pursuing_cost/Text"), slot9_1:calcPursuingCost(slot1_1, slot0))
		end

		slot10_1 = {
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResGold
		}

		updateDrop(slot0_1.fittingItemInfoIcon, slot10_1)
		onButton(slot0_1, slot0_1.fittingItemInfoIcon, function ()
			local slot0
			if LOCK_TECHNOLOGY_PURSUING_TIP then
				slot0_1:emit(BaseUI.ON_DROP, slot10_1)
			else
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("blueprint_catchup_by_gold_help")
				})
			end
		end, SFX_PANEL)
		setScrollText(findTF(slot0_1.fittingItemInfo, "name/Text"), slot10_1:getConfig("name"))

		slot15 = getProxy(PlayerProxy)
		slot15 = slot15:getRawData()

		setText(slot0_1.fittingItemInfoCount, i18n("tec_tip_material_stock") .. ":" .. slot15:getResource(PlayerConst.ResGold))

		slot12 = slot0_1.fittingItemInfo

		setText(slot12:Find("no_cost/Text"), i18n("tec_tip_no_consumption"))

		slot12 = slot0_1.fittingConfirmBtn

		setText(slot12:Find("pursuing_cost/word"), i18n("tec_tip_to_consumption"))
		onButton(slot0_1, slot0_1.fittingConfirmBtn, function ()
			local slot0
			if slot0_1:inModAnim() then
				return
			end

			if slot6_1 == 0 then
				return
			end

			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("blueprint_catchup_by_gold_confirm", slot9_1:calcPursuingCost(slot1_1, slot6_1)),
				onYes = function ()
					slot0_1:emit(ShipBluePrintMediator.ON_PURSUING, slot1_1.id, slot6_1)
				end
			})
		end, SFX_PANEL)
	else
		slot7_1 = math.min(slot4_1.count, slot1_1:getFateUseageMaxItem())

		slot8_1 = function(slot0)
			local slot3
			slot3 = Clone(slot1_1)

			slot3:addExp(slot0 * slot1_1:getItemExp())
			slot0_1:updateFittingInfo(slot3)
			setText(slot0_1.fittingCalcTxt, slot0)
		end

		updateDrop(slot0_1.fittingItemInfoIcon, {
			type = DROP_TYPE_ITEM,
			id = slot4_1.id
		})
		onButton(slot0_1, slot0_1.fittingItemInfoIcon, function ()
			ItemTipPanel.ShowItemTipbyID(slot4_1.id, i18n("title_item_ways", slot4_1:getConfig("name")))
		end, SFX_PANEL)

		slot10 = slot0_1.fittingItemInfo

		setScrollText(slot10:Find("name/Text"), slot4_1:getConfig("name"))
		setText(slot0_1.fittingItemInfoCount, i18n("tec_tip_material_stock") .. ":" .. slot4_1.count)

		slot10 = slot0_1.fittingItemInfo

		setActive(slot10:Find("no_cost"), false)

		slot10 = slot0_1.fittingItemInfo

		setActive(slot10:Find("discount"), false)

		slot10 = slot0_1.fittingConfirmBtn

		setActive(slot10:Find("pursuing_cost"), false)
		onButton(slot0_1, slot0_1.fittingConfirmBtn, function ()
			if slot0_1:inModAnim() then
				return
			end

			if slot6_1 == 0 then
				return
			end

			slot0_1:emit(ShipBluePrintMediator.ON_MOD, slot1_1.id, slot6_1)
		end, SFX_PANEL)
	end

	setText(slot0_1.fittingAttrPanel:Find("attr/name"), AttributeType.Type2Name(AttributeType.Luck))
	setText(slot0_1.fittingPanel:Find("desc/top/text/Text"), i18n("fate_phase_word"))
	onButton(slot0_1, slot0_1.fittingCancelBtn, function ()
		slot0_1:switchState(slot7_0, true, function ()
			slot0_1.isFate = false

			setActive(slot0_1.fittingPanel, slot0_1.isFate)
			setActive(slot0_1.modPanel, not slot0_1.isFate)
		end)
	end, SFX_PANEL)

	slot9 = 0
	slot10 = Clone(slot1_1)
	slot11 = slot1_1:getItemExp()

	while slot10.fateLevel < slot10:getMaxFateLevel() and slot10:getFateStrengthenConfig(math.min(slot10.fateLevel + 1, slot10:getMaxFateLevel())).need_lv <= slot2.level do
		slot9 = slot9 + 1

		slot10:addExp(slot11)
	end

	slot7_1 = math.min(slot7_1, slot9)

	pressPersistTrigger(slot0_1.fittingCalcMinusBtn, 0.5, function (slot0)
		if slot0_1:inModAnim() or slot1_1:isMaxFateLevel() or slot6_1 == 0 then
			slot0()

			return
		end

		slot6_1 = math.max(slot6_1 - 1, 0)

		slot8_1(slot6_1)
	end, nil, true, true, 0.1, SFX_PANEL)

	slot19_1 = 0.1

	pressPersistTrigger(slot0_1.fittingCalcPlusBtn, 0.5, function (slot0)
		if slot0_1:inModAnim() or slot1_1:isMaxFateLevel() or slot6_1 == slot7_1 then
			slot0()

			return
		end

		slot6_1 = math.max(math.min(slot6_1 + 1, slot7_1), 0)

		slot8_1(slot6_1)
	end, nil, true, true, slot19_1, SFX_PANEL)
	onButton(slot0_1, slot0_1.fittingCalcMaxBtn, function ()
		if slot0_1:inModAnim() or slot1_1:isMaxFateLevel() or slot6_1 == slot7_1 then
			return
		end

		slot6_1 = slot7_1

		slot8_1(slot6_1)
	end, SFX_PANEL)
	setActive(slot0_1.fittingCalcMaxBtn, not slot5)

	slot12 = slot0_1.fittingAttrPanel:Find("phase_panel")
	slot13 = slot12:Find("phase_tpl")

	setActive(slot13, false)

	slot14 = {
		0,
		-60,
		0,
		60
	}
	slot15 = {}

	for slot19_1 = 1, slot1_1:getMaxFateLevel() do
		slot20 = slot12:Find("phase_" .. slot19_1)
		slot20 = slot20 or cloneTplTo(slot13, slot12, "phase_" .. slot19_1)
		slot21 = slot1_1:getFateStrengthenConfig(slot19_1)

		assert(slot21.special == 1 and type(slot21.special_effect) == "table", "without fate config")

		slot23 = nil

		for slot27, slot28 in ipairs(slot21.special_effect) do
			if slot28[1] == ShipBluePrint.STRENGTHEN_TYPE_CHANGE_SKILL then
				slot23 = slot28[2][2]

				break
			end
		end

		for slot27, slot28 in ipairs({
			"off",
			"on"
		}) do
			setActive(slot20:Find(slot28 .. "/icon"), not slot23)
			setActive(slot20:Find(slot28 .. "/skill"), slot23)
			setActive(slot20:Find(slot28 .. "/icon/line"), slot14[slot19_1])
			setActive(slot20:Find(slot28 .. "/skill/line"), slot14[slot19_1])

			if slot14[slot19_1] then
				slot20:Find(slot28 .. "/icon/line").localEulerAngles = Vector3(0, 0, slot14[slot19_1])
				slot20:Find(slot28 .. "/skill/line").localEulerAngles = Vector3(0, 0, slot14[slot19_1])

				GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", slot19_1 .. "_" .. slot28, slot20:Find(slot28 .. "/icon/icon"), true)
			end
		end

		if slot23 then
			GetImageSpriteFromAtlasAsync("tecfateskillicon/skill_" .. slot23, "", slot20:Find("off/skill/icon"), true)
			GetImageSpriteFromAtlasAsync("tecfateskillicon/skill_on_" .. slot23, "", slot20:Find("on/skill/icon"), true)

			slot15[slot19_1] = 55
		else
			slot15[slot19_1] = 40
		end

		onButton(slot0_1, slot20, function ()
			slot0_1:showFittingMsgPanel(slot19_1)
		end, SFX_PANEL)
	end

	slot16 = Vector2.zero
	slot17 = Vector2.zero
	slot18 = Vector2.zero

	for slot22 = 1, slot1_1:getMaxFateLevel() do
		setAnchoredPosition(slot12:Find("phase_" .. slot22), slot16)

		slot17.x = math.min(slot17.x, slot16.x)
		slot17.y = math.min(slot17.y, slot16.y)
		slot18.x = math.max(slot18.x, slot16.x)
		slot18.y = math.max(slot18.y, slot16.y)

		if slot14[slot22] then
			slot16 = slot16 + (slot15[slot22] + slot15[slot22 + 1]) * Vector2(math.cos(math.pi * slot14[slot22] / 180), math.sin(math.pi * slot14[slot22] / 180))
		end
	end

	setSizeDelta(slot12, slot18 - slot17)
	setAnchoredPosition(slot12, {
		y = -slot18.y
	})
	slot8_1(slot6_1)
end

slot0_0.updateFittingInfo = function(slot0, slot1)
	local slot3, slot4
	slot2 = slot0:getShipById(slot1.shipId)
	slot3 = slot0.contextData.shipBluePrintVO

	slot0:updateFittingAttrPanel(slot3, slot1)
	GetImageSpriteFromAtlasAsync("ui/shipblueprintui_atlas", "phase_" .. math.max(slot1.fateLevel, 1), slot0.phasePic, true)

	slot4 = slot3:getNextFateLevelExp()

	if slot4 == -1 then
		slot0.phaseSlider.value = 1
	else
		slot0.phaseSlider.value = slot3.exp / slot4
	end

	slot4 = slot1:getNextFateLevelExp()

	if slot4 == -1 then
		setText(slot0.phaseSliderTxt, "MAX")

		slot0.prePhaseSlider.value = 1
	else
		setText(slot0.phaseSliderTxt, tostring(math.floor(slot1.exp / slot1:getNextFateLevelExp() * 100)) .. "%")

		slot0.prePhaseSlider.value = slot3.fateLevel < slot1.fateLevel and 1 or slot1.exp / slot4
	end

	slot5, slot6 = slot1:isShipModMaxFateLevel(slot2)

	setActive(slot0.fittingNeedMask, slot5)

	if slot5 then
		setText(slot0.fittingNeedMask:Find("limit"), i18n("buleprint_need_level_tip", slot6))

		slot0.phaseSlider.value = 1
	end
end

slot0_0.updateFittingAttrPanel = function(slot0_1, slot1, slot2)
	local slot7, slot8, slot9, slot10
	setText(slot0_1.fittingAttrPanel:Find("attr/name/Text"), " + " .. defaultValue((slot2 or slot1):attrSpecialAddition()[AttributeType.Luck], 0))

	slot0_1.blinkTarget = slot0_1.blinkTarget or {
		{},
		{}
	}

	for slot6 = 1, slot1:getMaxFateLevel() do
		slot7 = slot0_1.fittingAttrPanel:Find("phase_panel/phase_" .. slot6)
		slot8 = slot7:Find("off")
		slot9 = slot7:Find("on")

		if slot2 and slot1.fateLevel < slot6 and slot6 <= slot2.fateLevel then
			setActive(slot8, true)
			setActive(slot9, true)

			if not table.contains(slot0_1.blinkTarget[1], slot8) then
				table.insert(slot0_1.blinkTarget[1], slot8)
				table.insert(slot0_1.blinkTarget[2], slot9)
			end
		else
			slot10 = table.indexof(slot0_1.blinkTarget[1], slot8)

			if slot10 then
				table.remove(slot0_1.blinkTarget[1], slot10)
				table.remove(slot0_1.blinkTarget[2], slot10)
			end

			setActive(slot8, slot1.fateLevel < slot6)
			setActive(slot9, slot6 <= slot1.fateLevel)

			slot8:GetComponent(typeof(CanvasGroup)).alpha = 1
			slot9:GetComponent(typeof(CanvasGroup)).alpha = 1
		end
	end

	if #slot0_1.blinkTarget[1] == 0 then
		LeanTween.cancel(go(slot0_1.fittingAttrPanel))
	elseif not LeanTween.isTweening(go(slot0_1.fittingAttrPanel)) then
		LeanTween.value(go(slot0_1.fittingAttrPanel), 1, 0, 0.8):setOnUpdate(System.Action_float(function (slot0)
			for slot4, slot5 in ipairs(slot0_1.blinkTarget[1]) do
				slot5:GetComponent(typeof(CanvasGroup)).alpha = slot0
			end

			for slot4, slot5 in ipairs(slot0_1.blinkTarget[2]) do
				slot5:GetComponent(typeof(CanvasGroup)).alpha = 1 - slot0
			end
		end)):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(0)
	end
end

slot0_0.updateModAdditionPanel = function(slot0)
	local slot1, slot2, slot3, slot9
	slot1 = slot0.contextData.shipBluePrintVO
	slot2 = slot1:specialStrengthens()

	for slot7 = slot0.modAdditionContainer.childCount - 1, #slot2 do
		slot0:cloneTplTo(slot0.modAdditionTpl, slot0.modAdditionContainer)
	end

	slot3 = slot0.modAdditionContainer.childCount

	for slot7 = 1, slot3 do
		slot8 = slot7 <= #slot2
		slot9 = slot0.modAdditionContainer:GetChild(slot7 - 1)

		setActive(slot9, slot8)

		if slot8 then
			slot0:updateAdvanceTF(slot1, slot9, slot2[slot7])
		end
	end
end

slot0_0.updateAdvanceTF = function(slot0, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot15, slot16
	slot4 = slot1.level < slot3.level

	setActive(slot2:Find("mask"), slot4)

	if slot4 then
		setText(slot2:Find("mask/content/Text"), i18n("blueprint_mod_addition_lock", slot3.level))
	end

	slot5 = slot3.des
	slot6 = slot3.extraDes
	slot6 = slot6 or {}
	slot7 = slot2:Find("additions")

	removeAllChildren(slot7)

	slot8 = slot0.modAdditionPanel:Find("scroll_rect/info")

	slot9 = function(slot0, slot1)
		local slot4, slot6, slot8, slot9, slot10
		slot2 = slot1[2]
		slot4 = Ship.New({
			configId = slot2
		})
		slot6 = Ship.New({
			configId = pg.ship_data_breakout[slot2].pre_id
		}):getStar()
		slot7 = slot4:getStar()
		slot8 = slot0:Find("star_tpl")
		slot9 = slot0:Find("stars")
		slot10 = slot0:Find("pre_stars")

		removeAllChildren(slot9)
		removeAllChildren(slot10)

		for slot14 = 1, slot6 do
			cloneTplTo(slot8, slot9)
		end

		for slot14 = 1, slot7 do
			cloneTplTo(slot8, slot10)
		end
	end

	for slot13 = 1, #slot5 do
		slot14 = cloneTplTo(slot8, slot7)
		slot15 = slot14:Find("text_tpl")
		slot16 = slot14:Find("breakout_tpl")

		setActive(slot15, false)
		setActive(slot14:Find("attr_tpl"), false)
		setActive(slot16, false)
		setActive(slot14:Find("empty_tpl"), false)

		if slot5[slot13] then
			if slot5[slot13][1] == ShipBluePrint.STRENGTHEN_TYPE_BREAKOUT then
				setActive(slot16, true)
				slot9(slot16, slot5[slot13])
			else
				setActive(slot15, true)
				setScrollText(slot15:Find("Text"), slot5[slot13][3])
			end
		end
	end

	for slot13 = 1, #slot6 do
		slot14 = cloneTplTo(slot8, slot7)
		slot15 = slot14:Find("text_tpl")

		setActive(slot15, true)
		setActive(slot14:Find("attr_tpl"), false)
		setActive(slot14:Find("breakout_tpl"), false)
		setActive(slot14:Find("empty_tpl"), false)
		setScrollText(slot15:Find("Text"), slot6[slot13])
	end
end

slot0_0.updateInfo = function(slot0)
	local slot1, slot2, slot3, slot6, slot7, slot8, slot9, slot10, slot14, slot15, slot21, slot22, slot23
	slot1 = slot0.contextData.shipBluePrintVO
	slot2 = nil

	if slot1:isFetched() then
		slot2 = slot0.shipVOs[slot1.shipId]
	end

	slot2 = slot2 or slot1:getShipVO()
	slot3 = slot2:getConfigTable()

	setText(slot0.shipName, slot2:getName())
	setText(slot0.englishName, slot3.english_name)
	removeAllChildren(slot0.stars)

	slot5 = slot2:getStar()
	slot6 = slot2:getMaxStar()

	for slot10 = 1, slot6 do
		cloneTplTo(slot0.shipInfoStarTpl, slot0.stars, "star_" .. slot10)
	end

	slot7 = slot6 - slot5

	for slot11 = 1, slot7 do
		slot12 = slot0.stars:GetChild(slot6 - slot11)

		setActive(slot12:Find("star_tpl"), false)
		setActive(slot12:Find("empty_star_tpl"), true)
	end

	slot8 = LoadSprite("shiptype", slot2:getShipType())

	if not slot8 then
		warning("找不到船形, shipConfigId: " .. slot2.configId)
	end

	setImageSprite(slot0.shipType, slot8, true)

	slot9 = slot1:isLock()

	setActive(slot0.finishedBtn, slot1:isFinished())

	slot10 = slot1:isDeving()

	setActive(slot0.progressPanel, slot10)

	if not slot10 then
		setActive(slot0.speedupBtn, false)
	end

	if slot10 then
		slot0:updateTasksProgress()
	end

	slot11, slot12 = slot1:isFinishPrevTask()

	if slot9 and not slot12 then
		if slot11 then
			for slot16, slot17 in ipairs(slot1:getOpenTaskList()) do
				slot0:emit(ShipBluePrintMediator.ON_FINISH_TASK, slot17)
			end

			slot12 = true
		else
			slot13 = getProxy(TaskProxy)
			slot14 = slot1:getOpenTaskList()

			for slot18, slot19 in ipairs(slot14) do
				slot20 = slot13:getTaskVO(slot19)
				slot21 = slot0.lockPanel.childCount < slot18 and cloneTplTo(slot0.lockBtn, slot0.lockPanel)
				slot21 = slot21 or slot0.lockPanel:GetChild(slot18 - 1)

				setActive(slot21, true)

				slot22 = slot20:getProgress()
				slot23 = slot20:getConfig("target_num")

				setText(slot21:Find("Text"), (slot23 <= slot22 and setColorStr(slot22, COLOR_GREEN) or slot22) .. "/" .. slot23)
			end

			for slot18 = #slot14 + 1, slot0.lockPanel.childCount do
				setActive(slot0.lockPanel:GetChild(slot18 - 1), false)
			end
		end
	end

	setText(slot0.openCondition:Find("Text"), slot1:getConfig("unlock_word"))

	slot15 = slot9

	setActive(slot0.openCondition, slot15)

	slot15 = slot9 and slot12

	setActive(slot0.startBtn, slot15)
	setActive(slot0.lockPanel, slot9 and not slot12)
end

slot0_0.updateTasksProgress = function(slot0)
	local slot1, slot2, slot3, slot5, slot7, slot8, slot9, slot10
	slot1 = slot0.contextData.shipBluePrintVO

	if not slot1:isDeving() then
		return
	end

	slot2 = slot1:getTaskIds()
	slot3 = slot0.progressContainer.childCount

	for slot7 = slot3, #slot2 do
		cloneTplTo(slot0.progressTpl, slot0.progressContainer)
	end

	slot3 = slot0.progressContainer.childCount

	for slot7 = 1, slot3 do
		slot8 = slot0.progressContainer:GetChild(slot7 - 1)
		slot9 = slot7 <= #slot2

		setActive(slot8, slot9)

		if slot9 then
			slot10 = slot1:getTaskStateById(slot2[slot7])

			setActive(findTF(slot8, "complete"), slot10 == ShipBluePrint.TASK_STATE_FINISHED)
			setActive(findTF(slot8, "lock"), slot10 == ShipBluePrint.TASK_STATE_LOCK or slot10 == ShipBluePrint.TASK_STATE_WAIT)
			setActive(findTF(slot8, "working"), slot10 == ShipBluePrint.TASK_STATE_ACHIEVED or slot10 == ShipBluePrint.TASK_STATE_OPENING or slot10 == ShipBluePrint.TASK_STATE_START)
		end
	end

	slot5 = pg.gameset.technology_catchup_itemid.description[slot1:getConfig("blueprint_version")]

	if slot5 then
		slot7 = slot1:getTaskStateById(slot2[4])
		slot9 = getProxy(BagProxy):getItemCountById(slot5[1])

		setActive(slot0.speedupBtn, (slot1:getTaskStateById(slot2[1]) == ShipBluePrint.TASK_STATE_START or slot7 == ShipBluePrint.TASK_STATE_START) and slot9 > 0)
	else
		setActive(slot0.speedupBtn, false)
	end
end

slot0_0.updatePainting = function(slot0)
	local slot3
	slot3 = slot0.contextData.shipBluePrintVO:getShipVO():getPainting()

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. slot3 .. "_blueprint") then
		slot3 = slot3 .. "_blueprint"
	end

	if slot0.lastPaintingName and slot0.lastPaintingName ~= slot3 then
		slot0._loader:RemoveInst(slot0.painting)
	end

	slot0.lastPaintingName = slot3

	slot0._loader:GetPaintingPrefab({
		slot0.painting,
		slot3,
		"tuzhi"
	}, false, nil)
	slot0:paintBreath()
end

slot0_0.updateProperty = function(slot0_1)
	local slot2, slot4, slot5, slot10, slot11, slot12, slot1_1, slot6_1
	slot1_1 = slot0_1.contextData.shipBluePrintVO
	slot2 = slot1_1:getShipVO()

	slot0_1.propertyPanel:initProperty(slot2.configId, PropertyPanel.TypeFlat)

	slot4 = slot2_0[slot2.configId].buff_list_display
	slot5 = slot0_1.skillPanel.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot0_1.skillTpl, slot0_1.skillPanel)
	end

	slot5 = slot0_1.skillPanel.childCount

	for slot9 = 1, slot5 do
		slot10 = slot0_1.skillPanel:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4
		slot12 = findTF(slot10, "icon")

		if slot11 then
			local slot14_1
			slot14_1 = getSkillConfig(slot4[slot9])

			LoadImageSpriteAsync("skillicon/" .. slot14_1.icon, "", slot12)
			onButton(slot0_1, slot10, function ()
				local slot0
				slot0 = slot0_1

				slot0:emit(ShipBluePrintMediator.SHOW_SKILL_INFO, slot14_1.id, {
					id = slot14_1.id,
					level = pg.skill_data_template[slot14_1.id].max_level
				}, function ()
				end)
			end, SFX_PANEL)
		end

		setActive(slot10, slot11)
	end

	setActive(slot0_1.skillArrLeft, #slot4 > 3)
	setActive(slot0_1.skillArrRight, #slot4 > 3)

	if #slot4 > 3 then
		onScroll(slot0_1, slot0_1.skillRect, function (slot0)
			setActive(slot0_1.skillArrLeft, slot0.x > 0.01)
			setActive(slot0_1.skillArrRight, slot0.x < 0.99)
		end)
	else
		GetComponent(slot0_1.skillRect, typeof(ScrollRect)).onValueChanged:RemoveAllListeners()
	end

	setAnchoredPosition(slot0_1.skillPanel, {
		x = 0
	})

	slot6_1 = slot1_1:getConfig("simulate_dungeon")

	setActive(slot0_1.simulationBtn, slot6_1 ~= 0)
	onButton(slot0_1, slot0_1.simulationBtn, function ()
		local slot1
		if slot6_1 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tech_simulate_closed"))
		else
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("blueprint_simulation_confirm_" .. slot1_1.id),
				onYes = function ()
					slot0_1:emit(ShipBluePrintMediator.SIMULATION_BATTLE, slot6_1)
				end
			})
		end
	end, SFX_CONFIRM)
end

slot0_0.updateTaskList = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.shipBluePrintVO
	slot2_1 = slot1_1:getTaskIds()

	UIItemList.StaticAlign(slot0_1.taskContainer, slot0_1.taskTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot3, slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			if slot0_1.taskTFs[slot1] then
				slot0_1.taskTFs[slot1]:clear()
			end

			if slot1 <= #slot2_1 then
				if not slot0_1.taskTFs[slot1] then
					slot0_1.taskTFs[slot1] = slot0_1:createTask(slot2)
				end

				slot3 = slot2_1[slot1]
				slot4 = slot0_1:getTaskById(slot3)

				if slot1_1.duration > 0 then
					slot4.leftTime = slot1_1:getTaskOpenTimeStamp(slot3) - slot1_1.duration
				end

				slot4.taskState = slot1_1:getTaskStateById(slot3)
				slot4.dueTime = slot1_1:getTaskOpenTimeStamp(slot3)
				slot4.index = slot1

				slot0_1.taskTFs[slot1]:update(slot4)
			end
		end
	end)
end

slot0_0.updatePhantomQuest = function(slot0_1)
	local slot2, slot5, slot1_1, slot3_1
	slot1_1 = slot0_1.contextData.shipBluePrintVO
	slot2 = slot1_1:isUnlockShipPhantom()

	setActive(slot0_1.phantomPanel:Find("title/bg"), slot2)
	setActive(slot0_1.phantomPanel:Find("title/bg_lock"), not slot2)
	setActive(slot0_1.phantomPanel:Find("desc/content"), slot2)
	setActive(slot0_1.phantomPanel:Find("desc/lock_mask"), not slot2)
	setText(slot0_1.phantomPanel:Find("desc/lock_mask/Text"), i18n("tech_shadow_limit_text", getGameset("technology_shadow_unlock_lv")[1]))

	if not slot2 then
		return
	end

	slot3_1 = slot1_1:getAllPhantomQuestInfo()
	slot5 = slot0_1.phantomPanel

	setText(slot5:Find("title/bg/Text"), string.format("%d/%d", #underscore.filter(slot3_1, function (slot0)
		return slot0.unlocked
	end), #slot3_1))
	UIItemList.StaticAlign(slot0_1.rtPhantomQuestContainer, slot0_1.questTpl, #slot3_1, function (slot0, slot1_2, slot2_2)
		local slot3, slot4
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot3_1[slot1_2]

			setActive(slot2_2:Find("title/bg"), slot3.config.type ~= 5)
			setActive(slot2_2:Find("title/bg_1"), slot3.config.type == 5)
			setActive(slot2_2:Find("title/complete"), slot3.unlocked)
			setActive(slot2_2:Find("title/working"), not slot3.unlocked)
			setText(slot2_2:Find("title/name"), slot3.config.name)
			setText(slot2_2:Find("title/number"), slot1_2)
			setSlider(slot2_2:Find("title/slider"), 0, slot3.config.target_num, slot3.unlocked and slot3.config.target_num or slot3.progress)
			setActive(slot2_2:Find("title/slider/complete"), slot3.unlocked)
			setActive(slot2_2:Find("title/tip"), not slot3.unlocked and slot3.config.target_num <= slot3.progress)

			if slot3.config.type == 5 then
				setText(slot2_2:Find("desc/info/Text"), stringInset(slot3.config.desc, slot3.config.target_num))
			else
				setText(slot2_2:Find("desc/info/Text"), slot3.config.desc)
			end

			slot4 = string.format("%d", math.clamp(slot3.unlocked and slot3.config.target_num or slot3.progress, 0, slot3.config.target_num) * 100 / slot3.config.target_num)

			setText(slot2_2:Find("desc/info/progress"), slot4 .. "%")
			setText(slot2_2:Find("desc/info/progress/shadow"), slot4 .. "%")

			slot5_2 = ShipBluePrint.getPhantomQuestCostDrop(slot3)

			setActive(slot2_2:Find("desc/item_info/items"), slot5_2)

			if slot5_2 then
				updateDrop(slot2_2:Find("desc/item_info/items/item_tpl/award"), slot5_2)
			end

			setActive(slot2_2:Find("desc/commit_panel/commit_btn"), not canCommit)
			setActive(slot2_2:Find("desc/commit_panel/lock_btn"), slot3.unlocked or slot3.progress < slot3.config.target_num)
			onButton(slot0_1, slot2_2:Find("desc/commit_panel/commit_btn"), function ()
				local slot0
				slot0 = {}

				if slot5_2 then
					table.insert(slot0, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							content = i18n("tech_shadow_commit_tip", slot5_2:getName() .. "x" .. slot5_2.count),
							onYes = slot0
						})
					end)
				end

				seriesAsync(slot0, function ()
					slot0_1:emit(ShipBluePrintMediator.FINISH_PHANTOM_QUEST, slot1_1.id, slot1_2)
				end)
			end, SFX_CONFIRM)
			onToggle(slot0_1, slot2_2, function (slot0)
				local slot1, slot2, slot3, slot4, slot5
				if slot0 then
					Canvas.ForceUpdateCanvases()

					slot1 = slot0_1.rtPhantomQuestContainer.parent.transform:InverseTransformPoint(slot2_2.position).y
					slot2 = slot1 - slot2_2.rect.height
					slot3 = slot0_1.rtPhantomQuestContainer.parent.transform.rect
					slot4 = 0

					if slot2 < slot3.yMin then
						slot4 = slot3.yMin - slot2
					end

					if slot3.yMax < slot1 then
						slot4 = slot3.yMax - slot1
					end

					slot5 = slot0_1.rtPhantomQuestContainer.localPosition
					slot5.y = slot5.y + slot4
					slot0_1.rtPhantomQuestContainer.localPosition = slot5
				end
			end, SFX_PANEL)
		end
	end)
end

slot0_0.createTask = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = {
		title = slot1_1:Find("title/name"),
		desc = slot1_1:Find("desc/info/Text"),
		timerTF = slot1_1:Find("title/timer"),
		timerTFTxt = slot1_1:Find("title/timer/Text"),
		timerOpen = slot1_1:Find("title/timer/open"),
		timerClose = slot1_1:Find("title/timer/close"),
		maskAchieved = slot1_1:Find("title/slider/complete"),
		tip = slot1_1:Find("title/tip"),
		commitBtn = slot1_1:Find("desc/commit_panel/commit_btn"),
		itemInfo = slot1_1:Find("desc/item_info")
	}
	slot3 = slot2_1.itemInfo
	slot2_1.itemContainer = slot3:Find("items")
	slot3 = slot2_1.itemContainer
	slot2_1.itemTpl = slot3:Find("item_tpl")
	slot2_1.numberTF = slot1_1:Find("title/number")
	slot2_1.progressTF = slot1_1:Find("title/slider")
	slot3 = slot2_1.progressTF
	slot2_1.progessSlider = slot3:GetComponent(typeof(Slider))
	slot2_1.lockBtn = slot1_1:Find("desc/commit_panel/lock_btn")
	slot3 = slot2_1.itemTpl
	slot2_1.itemCount = slot3:Find("award/icon_bg/count")
	slot2_1.progres = slot1_1:Find("desc/info/progress")
	slot2_1.progreshadow = slot1_1:Find("desc/info/progress/shadow")
	slot2_1.check = findTF(slot1_1, "title/complete")
	slot2_1.lock = findTF(slot1_1, "title/lock")
	slot2_1.working = findTF(slot1_1, "title/working")
	slot2_1.pause = findTF(slot1_1, "title/pause")
	slot2_1.pauseLock = findTF(slot1_1, "title/pause_lock")
	slot2_1.view = slot0_1

	onToggle(slot0_1, slot1_1, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		setActive(slot2_1.desc, slot0)
		setActive(slot2_1.progreshadow, slot0)

		if slot0 then
			Canvas.ForceUpdateCanvases()

			slot1 = slot0_1.taskContainer.parent.transform:InverseTransformPoint(slot1_1.position).y
			slot2 = slot1 - slot1_1.rect.height
			slot3 = slot0_1.taskContainer.parent.transform.rect
			slot4 = 0

			if slot2 < slot3.yMin then
				slot4 = slot3.yMin - slot2
			end

			if slot3.yMax < slot1 then
				slot4 = slot3.yMax - slot1
			end

			slot5 = slot0_1.taskContainer.localPosition
			slot5.y = slot5.y + slot4
			slot0_1.taskContainer.localPosition = slot5
		end
	end, SFX_PANEL)

	slot2_1.update = function(slot0, slot1)
		slot0:clearTimer()

		slot0.autoCommit = true
		slot0.isExpTask = false

		removeOnButton(slot0.commitBtn)
		slot0:updateItemInfo(slot1)
		slot0:updateView(slot1)
		slot0:updateProgress(slot1)
	end

	slot2_1.updateItemInfo = function(slot0, slot1)
		local slot2, slot3, slot4, slot6
		slot0.taskVO = slot1

		changeToScrollText(slot0.title, slot1:getConfig("name"))
		setText(slot0.desc, slot1:getConfig("desc") .. "\n\n")

		slot2 = nil
		slot3 = slot1:getConfig("target_num")
		slot4 = slot1:getConfig("sub_type")

		if slot4 == TASK_SUB_TYPE_GIVE_ITEM then
			slot0.autoCommit = false
			slot2 = tonumber(slot1:getConfig("target_id"))
		elseif slot4 == TASK_SUB_TYPE_PLAYER_RES then
			slot0.autoCommit = false
			slot2 = id2ItemId(tonumber(slot1:getConfig("target_id")))
		elseif slot4 == TASK_SUB_TYPE_BATTLE_EXP then
			slot0.isExpTask = true
			slot2 = 59000
		end

		setActive(slot0.itemContainer, not slot0.autoCommit or slot0.isExpTask)

		if slot2 then
			slot6 = slot0.itemTpl:Find("award")

			updateDrop(slot6, {
				type = 2,
				id = slot2,
				count = slot3
			})
			setText(slot0.itemCount, slot3 > 1000 and math.floor(slot3 / 1000) .. "K" or slot3)
		end

		setText(slot0.numberTF, slot1.index)
	end

	slot2_1.updateView = function(slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		slot2 = slot1.taskState
		slot3 = false
		slot4 = false
		slot5 = false

		if slot2 == ShipBluePrint.TASK_STATE_PAUSE and slot1.leftTime then
			slot6 = getProxy(TaskProxy):getTaskVO(slot1.id)
			slot3 = slot6 and slot6:isFinish()
			slot5 = slot1.leftTime > 0
			slot4 = slot6 and slot6:isReceive()

			if slot1.leftTime > 0 then
				setText(slot2_1.timerTFTxt, pg.TimeMgr.GetInstance():DescCDTime(slot1.leftTime))
			end
		end

		setActive(slot0.pause, ShipBluePrint.TASK_STATE_PAUSE == slot2 and not slot3 and not slot5 or ShipBluePrint.TASK_STATE_PAUSE == slot2 and not slot5 and slot3 and not slot0.autoCommit)
		setActive(slot0.pauseLock, ShipBluePrint.TASK_STATE_PAUSE == slot2 and not slot3 and slot5)
		setActive(slot0.lockBtn, slot2 ~= ShipBluePrint.TASK_STATE_ACHIEVED and (slot2 ~= ShipBluePrint.TASK_STATE_START or not not slot0.autoCommit))
		setActive(slot0.commitBtn, slot2 == ShipBluePrint.TASK_STATE_ACHIEVED or slot2 == ShipBluePrint.TASK_STATE_START and not slot0.autoCommit)
		setActive(slot0.progressTF, slot2 == ShipBluePrint.TASK_STATE_ACHIEVED or slot2 == ShipBluePrint.TASK_STATE_START or slot2 == ShipBluePrint.TASK_STATE_FINISHED or slot2 == ShipBluePrint.TASK_STATE_PAUSE and not slot5)
		setActive(slot0.lock, slot2 == ShipBluePrint.TASK_STATE_LOCK or slot2 == ShipBluePrint.TASK_STATE_WAIT)
		setActive(slot0.working, slot2 == ShipBluePrint.TASK_STATE_OPENING or slot2 == ShipBluePrint.TASK_STATE_START or slot2 == ShipBluePrint.TASK_STATE_ACHIEVED)
		setActive(slot0.maskAchieved, slot2 == ShipBluePrint.TASK_STATE_FINISHED or slot2 == ShipBluePrint.TASK_STATE_PAUSE and slot4)
		setActive(slot0.timerTF, slot2 == ShipBluePrint.TASK_STATE_WAIT or slot2 == ShipBluePrint.TASK_STATE_PAUSE and slot1.leftTime and slot1.leftTime > 0)
		setActive(slot0.check, slot0.autoCommit and slot2 == ShipBluePrint.TASK_STATE_ACHIEVED or slot2 == ShipBluePrint.TASK_STATE_FINISHED or slot2 == ShipBluePrint.TASK_STATE_PAUSE and slot4)
		setActive(slot0.tip, slot2 == ShipBluePrint.TASK_STATE_ACHIEVED)
		setActive(slot0.timerOpen, slot2 == ShipBluePrint.TASK_STATE_WAIT)
		setActive(slot0.timerClose, slot2 == ShipBluePrint.TASK_STATE_PAUSE and slot1.leftTime and slot1.leftTime > 0)
	end

	slot2_1.updateProgress = function(slot0_2, slot1_2)
		local slot2, slot3, slot4
		slot2 = slot1_2.taskState
		slot3 = slot1_2:getProgress() / slot1_2:getConfig("target_num")

		if slot2 == ShipBluePrint.TASK_STATE_WAIT then
			slot0_2:addTimer(slot1_2, slot1_2.dueTime)

			slot3 = 0
		elseif slot2 == ShipBluePrint.TASK_STATE_OPENING then
			slot3 = 0

			slot0_2.view:emit(ShipBluePrintMediator.ON_TASK_OPEN, slot1_2.id)
		elseif slot2 == ShipBluePrint.TASK_STATE_PAUSE then
			if slot1_2:isReceive() then
				slot3 = 1
			end
		elseif slot2 == ShipBluePrint.TASK_STATE_LOCK then
			slot3 = 0
		elseif slot2 == ShipBluePrint.TASK_STATE_ACHIEVED then
			onButton(slot0_2.view, slot0_2.commitBtn, function ()
				slot0_2.view:emit(ShipBluePrintMediator.ON_FINISH_TASK, slot1_2.id)
			end, SFX_PANEL)

			slot3 = 1
		elseif slot2 == ShipBluePrint.TASK_STATE_FINISHED then
			slot3 = 1
		elseif slot2 == ShipBluePrint.TASK_STATE_START and not slot0_2.autoCommit then
			onButton(slot0_2.view, slot0_2.commitBtn, function ()
				slot0_2.view:emit(ShipBluePrintMediator.ON_FINISH_TASK, slot1_2.id)
			end, SFX_PANEL)

			slot3 = 0
		end

		if slot3 > 0 then
			slot4 = LeanTween.value(go(slot0_2.progressTF), 0, math.min(slot3, 1), 0.5 * math.min(slot3, 1))
			slot0_2.itemSliderLT = slot4:setOnUpdate(System.Action_float(function (slot0)
				slot0_2.progessSlider.value = slot0
			end)).uniqueId
		else
			slot0_2.progessSlider.value = slot3
		end

		slot4 = math.floor(slot3 * 100)

		setText(slot0_2.progres, math.ceil(math.min(slot4, 100)) .. "%")
		setText(slot0_2.progreshadow, math.min(slot4, 100) .. "%")
	end

	slot2_1.addTimer = function(slot0_2, slot1_2, slot2_2)
		slot0_2:clearTimer()

		slot0_2.taskTimer = Timer.New(function ()
			local slot1
			slot1 = slot2_2 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot1 > 0 then
				setText(slot0_2.timerTFTxt, pg.TimeMgr.GetInstance():DescCDTime(slot1))
			else
				slot0_2:clearTimer()
				setText(slot0_2.timerTFTxt, "00:00:00")
				slot0_2.view:emit(ShipBluePrintMediator.ON_TASK_OPEN, slot1_2.id)
			end
		end, 1, -1)

		slot0_2.taskTimer:Start()
		slot0_2.taskTimer.func()
	end

	slot2_1.clearTimer = function(slot0)
		if slot0.taskTimer then
			slot0.taskTimer:Stop()

			slot0.taskTimer = nil
		end
	end

	slot2_1.clear = function(slot0)
		slot0:clearTimer()

		if slot0.itemSliderLT then
			LeanTween.cancel(slot0.itemSliderLT)

			slot0.itemSliderLT = nil
		end
	end

	return slot2_1
end

slot0_0.openPreView = function(slot0_1)
	local slot1, slot7, slot8
	slot1 = slot0_1.contextData.shipBluePrintVO

	if slot1 then
		setActive(slot0_1.preViewer, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.preViewer)
		slot0_1:playLoadingAni()

		slot0_1.viewShipVO = slot1:getShipVO()
		slot0_1.breakIds = slot0_1:getStages(slot0_1.viewShipVO)

		for slot5 = 1, slot4_0 do
			local slot6_1
			slot6_1 = slot0_1.breakIds[slot5]
			slot7 = slot3_0[slot6_1]
			slot8 = slot0_1.stages
			slot8 = slot8:Find("stage" .. slot5)

			onToggle(slot0_1, slot8, function (slot0)
				if slot0 then
					if PLATFORM_CODE == PLATFORM_US then
						changeToScrollText(slot0_1.breakView, slot3_0[slot6_1].breakout_view)
					else
						setText(slot0_1.breakView, slot3_0[slot6_1].breakout_view)
					end

					slot0_1:switchStage(slot6_1)
				end
			end, SFX_PANEL)

			if slot5 == 1 then
				triggerToggle(slot8, true)
			end
		end

		slot0_1.isShowPreview = true

		slot0_1:updateMaxLevelAttrs(slot1)
	end
end

slot0_0.MAX_LEVEL_ATTRS = {
	AttributeType.Durability,
	AttributeType.Cannon,
	AttributeType.Torpedo,
	AttributeType.AntiAircraft,
	AttributeType.Air,
	AttributeType.Reload,
	AttributeType.ArmorType,
	AttributeType.Dodge
}

slot0_0.updateMaxLevelAttrs = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot9, slot11
	if not slot1:isFetched() then
		return
	end

	slot2 = slot0.shipVOs[slot1.shipId]
	slot3 = Clone(slot2)
	slot3.level = 125
	slot4 = Clone(slot1)
	slot4.level = slot1:getMaxLevel()
	slot9 = false
	slot5 = intProperties(slot4:getShipProperties(slot3, slot9))

	for slot9, slot10 in ipairs(slot0_0.MAX_LEVEL_ATTRS) do
		slot11 = slot0.previewAttrContainer:Find(slot10)

		if slot10 == AttributeType.ArmorType then
			setText(slot11:Find("bg/value"), slot2:getShipArmorName())
		else
			setText(slot11:Find("bg/value"), slot5[slot10] or 0)
		end

		setText(slot11:Find("bg/name"), AttributeType.Type2Name(slot10))
	end
end

slot0_0.closePreview = function(slot0, slot1)
	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end

	setActive(slot0.preViewer, false)
	setActive(slot0.rawImage, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.preViewer, slot0._tf)

	slot0.isShowPreview = nil
end

slot0_0.playLoadingAni = function(slot0)
	setActive(slot0.seaLoading, true)
end

slot0_0.stopLoadingAni = function(slot0)
	setActive(slot0.seaLoading, false)
end

slot0_0.showBarrage = function(slot0_1)
	local slot1
	slot0_1.previewer = WeaponPreviewer.New(slot0_1.rawImage)
	slot1 = slot0_1.previewer

	slot1:configUI(slot0_1.healTF)

	slot1 = slot0_1.previewer

	slot1:setDisplayWeapon(slot0_1:getWaponIdsById(slot0_1.breakOutId))

	slot1 = slot0_1.previewer

	slot1:load(40000, slot0_1.viewShipVO, slot0_1:getAllWeaponIds(), function ()
		slot0_1:stopLoadingAni()
	end)
end

slot0_0.getWaponIdsById = function(slot0, slot1)
	return slot3_0[slot1].weapon_ids
end

slot0_0.getAllWeaponIds = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.breakIds) do
		slot7 = Clone(slot3_0[slot6].weapon_ids)

		setmetatable(slot1, {
			__add = function (slot0, slot1)
				for slot5, slot6 in ipairs(slot0) do
					if not table.contains(slot1, slot6) then
						table.insert(slot1, slot6)
					end
				end

				return slot1
			end
		})

		slot1 = slot1 + slot7
	end

	return slot1
end

slot0_0.getStages = function(slot0, slot1)
	local slot2, slot3, slot8
	slot2 = {}
	slot3 = math.floor(slot1.configId / 10)

	for slot7 = 1, 4 do
		slot8 = tonumber(slot3 .. slot7)

		assert(slot3_0[slot8], "必须存在配置" .. slot8)
		table.insert(slot2, slot8)
	end

	return slot2
end

slot0_0.switchStage = function(slot0, slot1)
	if slot0.breakOutId == slot1 then
		return
	end

	slot0.breakOutId = slot1

	if slot0.previewer then
		slot0.previewer:setDisplayWeapon(slot0:getWaponIdsById(slot0.breakOutId))
	end
end

slot0_0.clearTimers = function(slot0)
	slot1 = pairs
	slot2 = slot0.taskTFs or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:clear()
	end
end

slot0_0.cloneTplTo = function(slot0, slot1, slot2)
	slot3 = tf(Instantiate(slot1))

	SetActive(slot3, true)
	slot3:SetParent(tf(slot2), false)

	return slot3
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.msgPanel) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.msgPanel, slot0.top)
		setActive(slot0.msgPanel, false)
	elseif isActive(slot0.unlockPanel) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.unlockPanel, slot0.top)
		setActive(slot0.unlockPanel, false)
	elseif isActive(slot0.versionPanel) then
		triggerButton(slot0.versionPanel:Find("bg"))
	elseif slot0.isShowPreview then
		slot0:closePreview(true)
	elseif slot0.svQuickExchange:isShowing() then
		slot0.svQuickExchange:Hide()
	elseif not slot0.awakenPlay then
		if not slot0:inModAnim() then
			slot0:emit(slot0_0.ON_BACK_PRESSED)
		end
	end
end

slot0_0.getResource = function(slot0)
	local slot1, slot7, slot8, slot9, slot10, slot11, slot17, slot18
	slot1 = {
		"ui/shipblueprintui_atlas",
		"shipdesignicon/empty",
		"shiptype",
		"ui/fateStartWindow"
	}

	for slot5, slot6 in pairs(slot1_0.all) do
		slot7 = slot1_0[slot6]
		slot8 = tonumber(slot7.id .. "0")
		slot9 = tonumber(slot7.id .. "1")
		slot10 = nil

		if pg.ship_skin_template[slot8] then
			slot10 = pg.ship_skin_template[slot8].painting
		end

		if slot10 then
			if not table.contains(slot1, "shipdesignicon/" .. slot10) then
				table.insert(slot1, "shipdesignicon/" .. slot10)
			end

			if checkABExist("shipdesignicon/" .. slot10 .. "_hx") and not table.contains(slot1, "shipdesignicon/" .. slot10 .. "_hx") then
				table.insert(slot1, "shipdesignicon/" .. slot10 .. "_hx")
			end

			if not table.contains(slot1, "shipYardIcon/" .. slot10) then
				table.insert(slot1, "shipYardIcon/" .. slot10)
			end
		end

		if pg.ship_data_template[slot9] then
			slot11 = pg.ship_data_template[slot9].buff_list_display

			if slot11 then
				for slot15, slot16 in ipairs(slot11) do
					slot17 = getSkillConfig(slot16)

					if slot17 then
						slot18 = "skillicon/" .. slot17.icon

						if not table.contains(slot1, slot18) then
							table.insert(slot1, slot18)
						end
					end
				end
			end
		end
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.msgPanel) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.msgPanel, slot0.top)
		setActive(slot0.msgPanel, false)
	end

	if isActive(slot0.unlockPanel) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.unlockPanel, slot0.top)
		setActive(slot0.unlockPanel, false)
	end

	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
	LeanTween.cancel(go(slot0.fittingAttrPanel))

	if slot0.lastPaintingName then
		slot0._loader:RemoveInst(slot0.painting)
	end

	slot1 = pairs
	slot2 = slot0.taskTFs or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:clear()
	end

	slot0:closePreview(true)
	slot0:clearLeanTween(true)

	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end

	if slot0.cbTimer then
		slot0.cbTimer:Stop()

		slot0.cbTimer = nil
	end

	if slot0.svQuickExchange:isShowing() then
		slot0.svQuickExchange:Hide()
	end

	slot0.svQuickExchange:Destroy()
end

slot0_0.paintBreath = function(slot0)
	LeanTween.cancel(go(slot0.painting))
	LeanTween.moveY(rtf(slot0.painting), slot5_0, slot6_0):setLoopPingPong():setEase(LeanTweenType.easeInOutCubic):setFrom(0)
end

slot0_0.buildStartAni = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	if slot1_1 == "researchStartWindow" then
		slot0_1.progressPanel.localScale = Vector3(0, 1, 1)

		LeanTween.scale(slot0_1.progressPanel, Vector3(1, 1, 1), 0.2):setDelay(2)
	end

	slot3 = {}
	slot4 = slot0_1._tf:Find(slot1_1 .. "(Clone)")

	if slot4 then
		slot0_1.awakenAni = go(slot4)
	end

	if not slot0_1.awakenAni then
		table.insert(slot3, function (slot0_2)
			local slot2
			if slot0_1.requestAwaken then
				slot0_1._loader:CancelRequest(slot0_1.requestAwaken)

				slot0_1.requestAwaken = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestAwaken = slot2:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.awakenAni = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.awakenAni

		slot0_2:SetActive(true)

		slot0_1.awakenPlay = true
		slot0_2 = tf(slot0_1.awakenAni)
		slot1 = pg.UIMgr.GetInstance()

		slot1:BlurPanel(slot0_2)
		slot0_2:SetAsLastSibling()

		slot1 = slot0_2:GetComponent("DftAniEvent")

		slot1:SetEndEvent(function (slot0)
			if not IsNil(slot0_1.awakenAni) then
				pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1.blurPanel)
				slot0_1.awakenAni:SetActive(false)

				slot0_1.awakenPlay = false

				if slot2_1 then
					slot2_1()
				end
			end
		end)
	end)
end

slot0_0.showFittingMsgPanel = function(slot0, slot1_1)
	local slot4, slot2_1, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	pg.UIMgr.GetInstance():BlurPanel(slot0.msgPanel)
	setActive(slot0.msgPanel, true)

	slot2_1 = slot0.contextData.shipBluePrintVO
	slot3_1 = slot2_1:getMaxFateLevel()
	slot4 = slot0.msgPanel:Find("window/content")
	slot5_1 = slot4:Find("pre_btn")
	slot6_1 = slot4:Find("next_btn")
	slot7_1 = slot4:Find("attrl_panel")
	slot8_1 = slot4:Find("skill_panel")
	slot9_1 = slot4:Find("phase")
	slot10_1 = {
		"I",
		"II",
		"III",
		"IV",
		"V"
	}

	slot11_1 = function()
		local slot0, slot2, slot3, slot9
		setActive(slot5_1, slot1_1 > 1)
		setActive(slot6_1, slot1_1 < slot3_1)
		setText(slot9_1, "PHASE." .. slot10_1[slot1_1])

		slot0 = slot2_1:getFateStrengthenConfig(slot1_1)

		assert(slot0.special == 1 and type(slot0.special_effect) == "table", "without fate config")

		slot2 = nil
		slot3 = {}

		for slot7, slot8 in ipairs(slot0.special_effect) do
			slot9 = slot8[1]

			if slot9 == ShipBluePrint.STRENGTHEN_TYPE_CHANGE_SKILL then
				slot2 = slot8[2][2]
			elseif slot9 == ShipBluePrint.STRENGTHEN_TYPE_ATTR then
				table.insert(slot3, slot8[2])
			end
		end

		setActive(slot7_1, #slot3 > 0)
		setActive(slot8_1, slot2)

		if slot2 then
			GetImageSpriteFromAtlasAsync("skillicon/" .. getSkillConfig(slot2).icon, "", slot8_1:Find("skill_icon"))
			setText(slot8_1:Find("skill_name"), getSkillName(slot2))
			setText(slot8_1:Find("skill_lv"), "Lv." .. 1)
			setText(slot8_1:Find("help_panel/skill_intro"), getSkillDescGet(slot2))
		end

		if #slot3 > 0 then
			for slot7, slot8 in ipairs(slot3) do
				slot9 = slot7 < slot7_1.childCount and slot7_1:GetChild(slot7)
				slot9 = slot9 or cloneTplTo(slot7_1:GetChild(slot7 - 1), slot7_1)

				setText(slot9:Find("name"), AttributeType.Type2Name(slot8[1]))
				setText(slot9:Find("number"), " + " .. slot8[2])
			end

			for slot7 = #slot3 + 1, slot7_1.childCount - 1 do
				setActive(slot7_1:GetChild(slot7), false)
			end
		end
	end

	onButton(slot0, slot5_1, function ()
		slot1_1 = slot1_1 - 1

		slot11_1()
	end)
	onButton(slot0, slot6_1, function ()
		slot1_1 = slot1_1 + 1

		slot11_1()
	end)
	setText(slot7_1:Find("desc"), i18n("fate_attr_word"))
	slot11_1()
end

slot0_0.showUnlockPanel = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot1_1, slot2_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:BlurPanel(slot0_1.unlockPanel)
	setActive(slot0_1.unlockPanel, true)

	slot1_1 = slot0_1.contextData.shipBluePrintVO.id
	slot2_1 = slot0_1.contextData.shipBluePrintVO
	slot2_1 = slot2_1:getUnlockItem()
	slot3 = Drop.New({
		type = DROP_TYPE_ITEM,
		id = slot2_1
	})
	slot4 = slot0_1.contextData.shipBluePrintVO
	slot4 = slot4:getShipVO()
	slot5 = slot4:getPainting()
	slot6 = slot0_1.unlockPanel
	slot6 = slot6:Find("window/content")

	GetImageSpriteFromAtlasAsync("shipYardIcon/" .. slot5, slot5, slot6:Find("Image/mask/icon"), true)
	setText(slot6:Find("words/Text"), i18n("techpackage_item_use_1", slot4:getName()))
	setText(slot6:Find("words/Text_2"), i18n("techpackage_item_use_2", slot3:getName()))

	slot10 = slot0_1.unlockPanel

	GetImageSpriteFromAtlasAsync(slot3:getIcon(), "", slot10:Find("window/confirm_btn/Image/Image"))

	slot8 = slot0_1.unlockPanel

	setText(slot8:Find("window/confirm_btn/Image/Text"), i18n("event_ui_consume"))

	slot9 = slot0_1.unlockPanel

	onButton(slot0_1, slot9:Find("window/confirm_btn"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.unlockPanel, slot0_1.top)
		setActive(slot0_1.unlockPanel, false)
		slot0_1:emit(ShipBluePrintMediator.ON_ITEM_UNLOCK, slot1_1, slot2_1)
	end, SFX_CANCEL)
end

slot0_0.checkStory = function(slot0)
	local slot1
	slot1 = {
		nil,
		"FANGAN3"
	}
	slot0.storyMgr = slot0.storyMgr or pg.NewStoryMgr.GetInstance()

	if slot1[slot0.version] and not slot0.storyMgr:IsPlayed(slot1[slot0.version]) then
		slot0.storyMgr:Play(slot1[slot0.version])
	end
end

slot0_0.changeEffectVisible = function(slot0, slot1)
	setActive(slot0.fittingBtn, slot1)
	setActive(slot0.initPanel, slot1)
end

return slot0_0
