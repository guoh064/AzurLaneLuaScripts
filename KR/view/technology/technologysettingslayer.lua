local slot0_0
slot0_0 = class("TechnologySettingsLayer", import("..base.BaseUI"))
slot0_0.TEC_PAGE_TENDENCY = 1
slot0_0.TEC_PAGE_CATCHUP_TARGET1 = 2
slot0_0.TEC_PAGE_CATCHUP_TARGET2 = 3
slot0_0.TEC_PAGE_CATCHUP_TARGET3 = 4
slot0_0.TEC_PAGE_CATCHUP_TARGET4 = 5
slot0_0.TEC_PAGE_CATCHUP_TARGET5 = 6
slot0_0.TEC_PAGE_CATCHUP_TARGET6 = 7
slot0_0.TEC_PAGE_CATCHUP_TARGET7 = 8
slot0_0.TEC_PAGE_CATCHUP_ACT = 99
slot0_0.PANEL_INTO_TIME = 0.15
slot0_0.SELECT_TENDENCY_FADE_TIME = 0.3
slot0_0.SELECT_CHAR_LIGHT_FADE_TIME = 0.3
slot0_0.CATCHUP_CLASSES = {
	import("view.technology.TargetCatchup.TargetCatchupPanel1"),
	import("view.technology.TargetCatchup.TargetCatchupPanel2"),
	import("view.technology.TargetCatchup.TargetCatchupPanel3"),
	import("view.technology.TargetCatchup.TargetCatchupPanel4"),
	import("view.technology.TargetCatchup.TargetCatchupPanel5"),
	import("view.technology.TargetCatchup.TargetCatchupPanel6"),
	import("view.technology.TargetCatchup.TargetCatchupPanel7")
}
slot0_0.CATCHUP_VERSION = 7

slot0_0.getUIName = function(slot0)
	return "TechnologySettingsUI"
end

slot0_0.getResource = function(slot0)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot1_1, slot2_1, slot3_1
	slot1_1 = {}
	slot2_1 = {}

	slot3_1 = function(slot0)
		if noEmptyStr(slot0) and not slot2_1[slot0] then
			slot2_1[slot0] = true

			table.insert(slot1_1, slot0)
		end
	end

	slot3_1("ui/TechnologySettingsUI")
	slot3_1("ui/technologysettingsui_atlas")

	for slot7 = 1, slot0_0.CATCHUP_VERSION do
		slot3_1("ui/TargetCatchupPanel" .. slot7)
	end

	slot4 = getProxy(TechnologyProxy)

	slot5 = function(slot0)
		if slot0 then
			slot3_1("TecCatchup/QChar" .. slot0)
			slot3_1("TecCatchup/selbg" .. slot0)
		end
	end

	for slot9 = 1, slot0_0.CATCHUP_VERSION do
		slot10 = pg.technology_catchup_template[slot9]

		if slot10 then
			slot11 = ipairs
			slot12 = slot10.char_choice or {}

			for slot14, slot15 in slot11(slot12) do
				slot5(slot15)
			end
		end
	end

	slot6 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)

	if slot6 and not slot6:isEnd() then
		slot7 = slot6:getConfig("page_info")

		if slot7 and noEmptyStr(slot7.ui_name) then
			slot3_1("ui/" .. slot7.ui_name)
		end

		slot9 = pg.activity_event_blueprint_catchup[slot6:getConfig("config_id")]

		if slot9 then
			slot5(slot9.char_choice)
		end
	end

	return slot1_1
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initTendencyPage()
	slot0:initActCatchupPage()
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:resetLeftBtnUnsel()
	slot0:updateTendencyBtn(slot0.curTendency)
	slot0:updateTargetCatchupBtns()
	slot0:updateActCatchupBtn()
	triggerButton(slot0.leftBtnList[1])
	triggerToggle(slot0.showFinish, slot0.showFinishFlag == 1 and true or false)
	getProxy(CommanderManualProxy):TaskProgressAdd(2024, 1)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.actCatchupTimer then
		slot0.actCatchupTimer:Stop()

		slot0.actCatchupTimer = nil
	end

	for slot4, slot5 in pairs(slot0.catchupPanels) do
		slot5:willExit()
	end

	slot0.loader:Clear()
end

slot0_0.initData = function(slot0)
	slot0.technologyProxy = getProxy(TechnologyProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.bagProxy = getProxy(BagProxy)
	slot0.curPageID = 0
	slot0.curTendency = slot0.technologyProxy:getTendency(2)
	slot0.curSelectedIndex = 0
	slot0.reSelectTag = false
	slot0.actCatchup = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)
	slot0.isShowActCatchup = slot0.actCatchup and not slot0.actCatchup:isEnd()
	slot0.loader = AutoLoader.New()
end

slot0_0.findUI = function(slot0)
	local slot2, slot3, slot4
	slot0.bg = slot0._tf:Find("BG")

	setText(slot0.bg:Find("BackTips/ClickText"), i18n("click_back_tip"))

	slot2 = slot0._tf:Find("Panel")
	slot3 = slot2:Find("LeftScrollViewMask/LeftScrollView/LeftBtnList")
	slot0.leftBtnList = {}
	slot0.tendencyBtn = slot3:Find("TendencyBtn")
	slot0.leftBtnList[slot0_0.TEC_PAGE_TENDENCY] = slot0.tendencyBtn
	slot0.catchupBtns = {}

	for slot7 = 1, slot0_0.CATCHUP_VERSION do
		slot0.catchupBtns[slot7] = cloneTplTo(slot3:Find("TargetCatchupBtn_tpl"), slot3)
		slot0.leftBtnList[slot7 + 1] = slot0.catchupBtns[slot7]
	end

	slot0.actCatchupBtn = slot3:Find("ActCatchupBtn")

	slot0.actCatchupBtn:SetAsLastSibling()

	slot0.leftBtnList[slot0_0.TEC_PAGE_CATCHUP_ACT] = slot0.actCatchupBtn
	slot4 = slot2:Find("RightPanelContainer")
	slot0.rightPageTFList = {}
	slot0.tendencyPanel = slot4:Find("TecTendencyPanel")
	slot0.rightPageTFList[slot0_0.TEC_PAGE_TENDENCY] = slot0.tendencyPanel
	slot0.catchupPanels = {}
	slot0.actCatchupPanel = slot4:Find("ActCatchupPanel")
	slot0.rightPageTFList[slot0_0.TEC_PAGE_CATCHUP_ACT] = slot0.actCatchupPanel
	slot0.showFinish = slot0._tf:Find("ShowFinishToggle")

	setText(slot0.showFinish:Find("Label"), i18n("tec_target_catchup_show_the_finished_version"))

	slot0.showFinishFlag = PlayerPrefs.GetInt("isShowFinishCatchupVersion") or 0

	if slot0_0.CATCHUP_VERSION < 1 then
		setActive(slot0.showFinish, false)
	end
end

slot0_0.addListener = function(slot0_1)
	local slot4_1, slot5_1
	slot4_1 = function()
		slot0_1:closeView()
	end

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot0_1.bg, slot4_1, slot5_1)

	for slot4_1, slot5_1 in pairs(slot0_1.leftBtnList) do
		onButton(slot0_1, slot5_1, function ()
			if slot0_1.onPageSwitchAnim then
				return
			end

			if slot0_1.curPageID ~= slot4_1 then
				slot0_1:resetLeftBtnUnsel()
				setActive(slot5_1:Find("Selected"), true)
				slot0_1:switchRightPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	onToggle(slot0_1, slot0_1.showFinish, function (slot0)
		if slot0_0.CATCHUP_VERSION < 1 then
			return
		end

		for slot4, slot5 in pairs(slot0_1.catchupBtns) do
			if slot4 <= slot0_0.CATCHUP_VERSION then
				if slot0_1.technologyProxy:getCatchupState(slot4) == TechnologyCatchup.STATE_FINISHED_ALL and not slot0 then
					setActive(slot5, false)
				else
					setActive(slot5, true)
				end
			end
		end

		slot0_1.showFinishFlag = slot0 and 1 or 0

		PlayerPrefs.SetInt("isShowFinishCatchupVersion", slot0_1.showFinishFlag)
		triggerButton(slot0_1.leftBtnList[1])
	end, SFX_PANEL)
end

slot0_0.resetLeftBtnUnsel = function(slot0)
	for slot4, slot5 in pairs(slot0.leftBtnList) do
		setActive(slot5:Find("Selected"), false)
	end
end

slot0_0.switchRightPage = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0_2)
			if not slot0_1.rightPageTFList[slot1_1] then
				local slot1_2, slot2_2
				slot1_2 = slot1_1 - 1
				slot2_2 = slot0_1._tf
				slot2_2 = slot2_2:Find("Panel/RightPanelContainer")
				slot0_1.catchupPanels[slot1_2] = slot0_0.CATCHUP_CLASSES[slot1_2].New(nil, function ()
					slot0_1.rightPageTFList[slot1_1] = slot0_1.catchupPanels[slot1_2]._go

					setActive(slot0_1.rightPageTFList[slot1_1], false)
					SetParent(slot0_1.rightPageTFList[slot1_1], slot2_2, false)
					slot0_2()
				end)

				return
			end

			slot0_2()
		end,
		function (slot0)
			local slot2, slot1_2
			slot1_2 = slot0_1.rightPageTFList[slot0_1.curPageID]
			slot2 = slot0_1.rightPageTFList[slot1_1]

			setActive(slot2, true)

			slot0_1.onPageSwitchAnim = true

			slot0_1:managedTween(LeanTween.alphaCanvas, function ()
				slot0_1.onPageSwitchAnim = false
			end, GetOrAddComponent(slot2, typeof(CanvasGroup)), 1, slot0_0.PANEL_INTO_TIME):setFrom(0)

			if slot1_2 then
				slot0_1:managedTween(LeanTween.alphaCanvas, function ()
					setActive(slot1_2, false)
				end, GetOrAddComponent(slot1_2, typeof(CanvasGroup)), 0, slot0_0.PANEL_INTO_TIME):setFrom(1)
			end

			slot0_1.curPageID = slot1_1

			if slot1_1 == slot0_0.TEC_PAGE_TENDENCY then
				slot0_1:updateTendencyPage(slot0_1.curTendency)
			elseif slot1_1 == slot0_0.TEC_PAGE_CATCHUP_ACT then
				slot0_1:updateActCatchupPage()
			else
				slot0_1:updateTargetCatchupPage(slot1_1 - 1)
			end
		end
	})
end

slot0_0.initTendencyPage = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = getProxy(TechnologyProxy):getConfigMaxVersion()
	slot2 = slot0_1.tendencyPanel:Find("TecItemList")
	slot3 = UIItemList.New(slot2, slot2:Find("tpl"))

	slot3:make(function (slot0, slot1_2, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_2 > 0 and i18n("tec_tendency_x", i18n("number_" .. slot1_2))
			slot3 = slot3 or i18n("tec_tendency_0")

			setText(slot2:Find("UnSelect/Text"), slot3)
			setText(slot2:Find("Selected/Text"), slot3)
			onButton(slot0_1, slot2, function ()
				if slot0_1.curTendency ~= slot1_2 then
					slot0_1:emit(TechnologySettingsMediator.CHANGE_TENDENCY, slot1_2)
				end
			end, SFX_PANEL)
		end
	end)
	slot3:align(slot1 + 1)
end

slot0_0.updateTendencyPage = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.tendencyPanel:Find("TecItemList")

	setActive(slot2:GetChild(slot0.curTendency):Find("Selected"), false)

	slot3 = slot2:GetChild(slot1):Find("Selected")

	setActive(slot3, true)
	setImageAlpha(slot3:Find("Image"), 0)
	slot0:managedTween(LeanTween.alpha, nil, slot3:Find("Image"), 1, slot0_0.SELECT_TENDENCY_FADE_TIME):setFrom(0)

	slot4 = slot0.tendencyPanel:Find("TendencyNum")

	setImageAlpha(slot4:Find("Image"), 0)

	if slot1 > 0 then
		GetImageSpriteFromAtlasAsync("ui/technologysettingsui_atlas", "right_tendency_num_" .. slot1, slot4:Find("Image"), true)
		slot0:managedTween(LeanTween.alpha, nil, slot4:Find("Image"), 1, slot0_0.SELECT_TENDENCY_FADE_TIME):setFrom(0)
	end

	slot0.curTendency = slot1
end

slot0_0.updateTendencyBtn = function(slot0, slot1)
	local slot2
	slot2 = slot1 > 0 and i18n("tec_tendency_cur_x", i18n("number_" .. slot1))
	slot2 = slot2 or i18n("tec_tendency_cur_0")

	setText(slot0.tendencyBtn:Find("UnSelect/Text"), slot2)
	setText(slot0.tendencyBtn:Find("Selected/Text"), slot2)
end

slot0_0.updateTargetCatchupPage = function(slot0, slot1)
	slot0.catchupPanels[slot1]:updateTargetCatchupPage()
end

slot0_0.updateTargetCatchupBtns = function(slot0)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot21
	for slot4, slot5 in pairs(slot0.catchupBtns) do
		if slot4 <= slot0_0.CATCHUP_VERSION then
			slot6 = slot0.technologyProxy:getCatchupState(slot4)
			slot7 = slot6 == TechnologyCatchup.STATE_CATCHUPING
			slot8 = slot5:Find("UnSelect/Text")
			slot9 = slot5:Find("Selected/Text")
			slot10 = slot5:Find("UnSelect/CharImg")
			slot11 = slot5:Find("Selected/CharImg")
			slot12 = slot10:Find("ProgressText")
			slot13 = slot11:Find("ProgressText")

			setActive(slot10, slot7)
			setActive(slot11, slot7)

			if slot7 then
				slot14 = slot4 > 0 and i18n("tec_target_catchup_selected_x", i18n("number_" .. slot4))
				slot14 = slot14 or i18n("tec_target_catchup_selected_0")

				setText(slot8, slot14)
				setText(slot9, slot14)

				slot15 = slot0.technologyProxy:getCurCatchupTecInfo()
				slot16 = slot15.tecID
				slot17 = slot15.groupID
				slot18 = slot15.printNum
				slot21 = slot0.technologyProxy:getCatchupData(slot16):isUr(slot17) and pg.technology_catchup_template[slot16].obtain_max_per_ur
				slot21 = slot21 or pg.technology_catchup_template[slot16].obtain_max

				setImageSprite(slot10, LoadSprite("TecCatchup/QChar" .. slot17, tostring(slot17)))
				setImageSprite(slot11, LoadSprite("TecCatchup/QChar" .. slot17, tostring(slot17)))
				setText(slot12, slot18 .. "/" .. slot21)
				setText(slot13, slot18 .. "/" .. slot21)
			elseif slot6 == TechnologyCatchup.STATE_UNSELECT then
				slot14 = slot4 > 0 and i18n("tec_target_catchup_none_x", i18n("number_" .. slot4))
				slot14 = slot14 or i18n("tec_target_catchup_none_0")

				setText(slot8, slot14)
				setText(slot9, slot14)
			elseif slot6 == TechnologyCatchup.STATE_FINISHED_ALL then
				slot14 = slot4 > 0 and i18n("tec_target_catchup_finish_x", i18n("number_" .. slot4))
				slot14 = slot14 or i18n("tec_target_catchup_finish_0")

				setText(slot8, slot14)
				setText(slot9, slot14)
			end
		end
	end
end

slot0_0.initActCatchupPage = function(slot0_1)
	local slot1, slot2
	if slot0_1.isShowActCatchup then
		slot1 = slot0_1.actCatchup
		slot2 = slot0_1.loader

		slot2:GetPrefab("ui/" .. slot1:getConfig("page_info").ui_name, "", function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6, slot7_2
			setParent(slot0, slot0_1.actCatchupPanel)
			setLocalScale(slot0, {
				x = 0.925,
				y = 0.923
			})
			setAnchoredPosition(slot0, Vector2.zero)

			slot0_1.actCatchupTF = tf(slot0):Find("AD")
			slot0_1.actCatchupItemTF = slot0_1.actCatchupTF:Find("Award")
			slot0_1.actCatchupSliderTF = slot0_1.actCatchupTF:Find("Slider")
			slot0_1.actCatchupProgressText = slot0_1.actCatchupTF:Find("Progress")
			slot1 = slot0_1.actCatchupTF:Find("GoBtn")

			if slot1 then
				setActive(slot1, false)
			end

			slot2 = slot0_1.actCatchupTF:Find("FinishBtn")

			if slot2 then
				setActive(slot2, false)
			end

			slot3 = slot0_1.actCatchup.data1
			slot4 = slot0_1.actCatchup
			slot5 = pg.activity_event_blueprint_catchup[slot4:getConfig("config_id")].obtain_max
			slot6 = slot0_1.actCatchup
			slot7_2 = {
				type = DROP_TYPE_ITEM,
				id = slot6:getConfig("config_client").itemid
			}

			updateDrop(slot0_1.actCatchupItemTF, slot7_2)
			onButton(slot0_1, slot0_1.actCatchupItemTF, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot7_2)
			end, SFX_PANEL)
			setSlider(slot0_1.actCatchupSliderTF, 0, slot5, slot3)
			setText(slot0_1.actCatchupProgressText, slot3 .. "/" .. slot5)
			setActive(slot0, true)
		end)
	end
end

slot0_0.updateActCatchupPage = function(slot0)
end

slot0_0.updateActCatchupBtn = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot2 = slot0_1.actCatchupBtn:Find("Selected/Text")

	setText(slot0_1.actCatchupBtn:Find("UnSelect/Text"), i18n("tec_act_catchup_btn_word"))
	setText(slot2, i18n("tec_act_catchup_btn_word"))

	slot3 = slot0_1.actCatchupBtn:Find("UnSelect/CharImg")
	slot4 = slot0_1.actCatchupBtn:Find("Selected/CharImg")
	slot5 = slot3:Find("ProgressText")
	slot6 = slot4:Find("ProgressText")
	slot7 = false
	slot8 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)

	if slot8 and not slot8:isEnd() then
		local slot13_1, slot14_1, slot15_1, slot16_1, slot17_1
		slot9 = slot8.data1
		slot10 = slot8:getConfig("config_id")
		slot11 = pg.activity_event_blueprint_catchup[slot10].char_choice
		slot12 = pg.activity_event_blueprint_catchup[slot10].obtain_max

		setImageSprite(slot3, LoadSprite("TecCatchup/QChar" .. slot11, tostring(slot11)))
		setImageSprite(slot4, LoadSprite("TecCatchup/QChar" .. slot11, tostring(slot11)))
		setText(slot5, slot9 .. "/" .. slot12)
		setText(slot6, slot9 .. "/" .. slot12)

		slot13_1 = slot8.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0_1.actCatchupTimer then
			slot0_1.actCatchupTimer:Stop()

			slot0_1.actCatchupTimer = nil
		end

		slot14_1 = slot0_1.actCatchupBtn:Find("TimeLeft/Day")
		slot15_1 = slot0_1.actCatchupBtn:Find("TimeLeft/Hour")
		slot16_1 = slot0_1.actCatchupBtn:Find("TimeLeft/Min")
		slot17_1 = slot0_1.actCatchupBtn:Find("TimeLeft/NumText")
		slot0_1.actCatchupTimer = Timer.New(function ()
			local slot0, slot1, slot2, slot3
			slot0, slot1, slot2, slot3 = pg.TimeMgr.GetInstance():parseTimeFrom(slot13_1)
			slot13_1 = slot13_1 - 1

			if slot0 >= 1 then
				setActive(slot14_1, true)
				setActive(slot15_1, false)
				setActive(slot16_1, false)
				setText(slot17_1, slot0)
			elseif slot0 <= 0 and slot1 > 0 then
				setActive(slot14_1, false)
				setActive(slot15_1, true)
				setActive(slot16_1, false)
				setText(slot17_1, slot1)
			elseif slot0 <= 0 and slot1 <= 0 and (slot2 > 0 or slot3 > 0) then
				setActive(slot14_1, false)
				setActive(slot15_1, false)
				setActive(slot16_1, true)
				setText(slot17_1, math.max(slot2, 1))
			elseif slot0 <= 0 and slot1 <= 0 and slot2 <= 0 and slot3 <= 0 and slot0_1.actCatchupTimer then
				slot0_1.actCatchupTimer:Stop()

				slot0_1.actCatchupTimer = nil

				slot0_1:switchRightPage(slot0_0.TEC_PAGE_TENDENCY)
				setActive(slot0_1.actCatchupBtn, false)
			end
		end, 1, -1, 1)

		slot0_1.actCatchupTimer:Start()
		slot0_1.actCatchupTimer.func()

		slot7 = true
	end

	setActive(slot0_1.actCatchupBtn, slot7)
end

return slot0_0
