local slot0_0
slot0_0 = class("BaseTargetCatchupPanel", import("...base.BaseUI"))
slot0_0.SELECT_CHAR_LIGHT_FADE_TIME = 0.3

slot0_0.Ctor = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot0_0.super.Ctor(slot0_1)
	slot0_1:setAutoLoaderRegister(true)

	slot3 = slot0_1._loader

	slot3:GetPrefab("ui/" .. slot0_1:getUIName(), "", true, function (slot0)
		slot0.transform:SetParent(slot1_1, false)
		slot0_1:onUILoaded(slot0)

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.getUIName = function(slot0)
	assert(false)

	return ""
end

slot0_0.init = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.curSelectedIndex = 0
	slot0.technologyProxy = getProxy(TechnologyProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.bagProxy = getProxy(BagProxy)
	slot0.configCatchup = pg.technology_catchup_template
	slot0.charIDList = slot0.configCatchup[slot0.tecID].char_choice
	slot0.urList = slot0.configCatchup[slot0.tecID].ur_char
	slot0.state = slot0.technologyProxy:getCatchupState(slot0.tecID)
end

slot0_0.initUI = function(slot0_1)
	slot0_1.choosePanel = slot0_1._tf:Find("ChoosePanel")
	slot0_1.selectedImgUIItemList = UIItemList.New(slot0_1.choosePanel:Find("SelectedImgList"), slot0_1.choosePanel:Find("SelectedImgTpl"))

	slot0_1.selectedImgUIItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot3 = slot2:Find("Selected")

			setActive(slot3, slot1 == slot0_1.curSelectedIndex)

			if slot1 == slot0_1.curSelectedIndex then
				setImageAlpha(slot3, 0)
				slot0_1:updateProgress(slot0_1.charIDList[slot0_1.curSelectedIndex])
				slot0_1:managedTween(LeanTween.alpha, nil, rtf(slot3), 1, slot0_0.SELECT_CHAR_LIGHT_FADE_TIME):setFrom(0)
			end
		end
	end)
	slot0_1.selectedImgUIItemList:align(#slot0_1.charIDList)

	slot0_1.charUIItemList = UIItemList.New(slot0_1.choosePanel:Find("CharList"), slot0_1.choosePanel:Find("CharTpl"))

	slot0_1.charUIItemList:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot1_2 = slot1_2 + 1

			slot0_1:updateCharTpl(slot1_2, slot2)
			onButton(slot0_1, slot2, function ()
				if slot1_2 ~= slot0_1.curSelectedIndex then
					slot0_1.curSelectedIndex = slot1_2

					slot0_1.selectedImgUIItemList:align(#slot0_1.charIDList)
				end
			end, SFX_PANEL)
		end
	end)
	slot0_1.charUIItemList:align(#slot0_1.charIDList)

	slot0_1.confirmBtn = slot0_1.choosePanel:Find("ConfirmBtn")

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot1
		if slot0_1.curSelectedIndex and slot0_1.curSelectedIndex ~= 0 then
			local slot0_2
			slot0_2 = slot0_1.charIDList[slot0_1.curSelectedIndex]
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("tec_target_catchup_select_tip", ShipGroup.getDefaultShipNameByGroupID(slot0_2)),
				onYes = function ()
					pg.m02:sendNotification(GAME.SELECT_TEC_TARGET_CATCHUP, {
						tecID = slot0_1.tecID,
						charID = slot0_2
					})
				end
			})
		end
	end, SFX_PANEL)

	slot0_1.proTitle = slot0_1.choosePanel:Find("ProgressTitle/Text")

	setText(slot0_1.proTitle, i18n("tec_target_catchup_progress"))

	slot0_1.ssrProgress = slot0_1.choosePanel:Find("ProgressTitle/Progress_SSR")
	slot0_1.urProgress = slot0_1.choosePanel:Find("ProgressTitle/Progress_UR")
	slot0_1.showPanel = slot0_1._tf:Find("ShowPanel")
	slot0_1.showBG = slot0_1.showPanel:Find("BG")
	slot0_1.nameText = slot0_1.showPanel:Find("NameText")
	slot0_1.progressText = slot0_1.showPanel:Find("Progress/ProgressText")
	slot0_1.tipText = slot0_1.showPanel:Find("Progress/Text")

	setText(slot0_1.tipText, i18n("tec_target_catchup_progress"))

	slot0_1.selectedImg = slot0_1.showPanel:Find("Selected")
	slot0_1.giveupBtn = slot0_1.showPanel:Find("GiveupBtn")
	slot0_1.finishedImg = slot0_1.showPanel:Find("Finished")
	slot0_1.helpBtn = slot0_1._tf:Find("HelpBtn")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.tec_target_catchup_help_tip.tip
		})
	end, SFX_PANEL)
	setText(slot0_1.choosePanel:Find("FinishAll/BG/Text"), i18n("tec_target_catchup_all_finish_tip"))
	setText(slot0_1.choosePanel:Find("CharListBG/SSRTag/Text"), i18n("tec_target_catchup_pry_char"))

	if #slot0_1.urList > 0 then
		setText(slot0_1.choosePanel:Find("FinishPart/BG/Text"), i18n("tec_target_catchup_dr_finish_tip"))
		setText(slot0_1.choosePanel:Find("CharListBG/URTag/Text"), i18n("tec_target_catchup_dr_char"))
	end

	for slot8, slot9 in ipairs(slot0_1.urList) do
		setText(slot0_1.choosePanel:Find("Finish_" .. slot9 .. "/BG/Text"), i18n("tec_target_catchup_dr_finish_tip"))
	end
end

slot0_0.updateTargetCatchupPage = function(slot0)
	slot0.state = slot0.technologyProxy:getCatchupState(slot0.tecID)

	if slot0.state == TechnologyCatchup.STATE_CATCHUPING then
		slot0:updateShowPanel()
	else
		slot0:updateChoosePanel()
	end
end

slot0_0.updateCharTpl = function(slot0, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11
	setText(slot2:Find("PrintNum/Text"), i18n("tec_target_need_print"))

	slot5 = slot2:Find("NameText")
	slot6 = slot2:Find("LevelText")
	slot7 = slot2:Find("NotGetTag")
	slot8 = slot0.charIDList[slot1]
	slot9 = slot0.bayProxy:findShipByGroup(slot8)
	slot10 = slot0.technologyProxy:getBluePrintVOByGroupID(slot8)
	slot11 = pg.ship_data_blueprint[slot8].strengthen_item

	setText(slot2:Find("PrintNum/NumText"), math.max(slot0.configCatchup[slot0.tecID].blueprint_max[slot1] - (slot9 and math.floor(slot0:getShipBluePrintCurExp(slot10) / Item.getConfigData(slot11).usage_arg[1]) or 0) - slot0.bagProxy:getItemCountById(slot11), 0))
	setText(slot5, ShipGroup.getDefaultShipNameByGroupID(slot8))
	setActive(slot6, slot9)
	setActive(slot7, not slot9)

	if slot9 then
		slot17 = slot0.technologyProxy:getBluePrintVOByGroupID(slot8)

		setText(slot6, "Lv. " .. slot17.level .. "/" .. slot17:getMaxLevel())
	end
end

slot0_0.updateShowPanel = function(slot0_1)
	local slot1, slot2, slot3, slot6
	setActive(slot0_1.showPanel, true)
	setActive(slot0_1.choosePanel, false)

	slot1 = slot0_1.technologyProxy:getCurCatchupTecInfo()
	slot2 = slot1.tecID
	slot3 = slot1.groupID

	setImageSprite(slot0_1.showBG, LoadSprite("TecCatchup/selbg" .. slot3, slot3))
	setText(slot0_1.nameText, ShipGroup.getDefaultShipNameByGroupID(slot3))
	setText(slot0_1.progressText, slot1.printNum .. "/" .. slot0_1:getMaxNum(slot3))

	slot6 = slot0_1.state == TechnologyCatchup.STATE_FINISHED_ALL

	setActive(slot0_1.finishedImg, slot6)
	setActive(slot0_1.selectedImg, not slot6)
	onButton(slot0_1, slot0_1.selectedImg, function ()
		slot0_1:updateChoosePanel()
		setActive(slot0_1.choosePanel:Find("ProgressTitle"), false)
	end, SFX_PANEL)
end

slot0_0.updateChoosePanel = function(slot0)
	local slot1
	setActive(slot0.showPanel, false)
	setActive(slot0.choosePanel, true)

	slot1 = slot0.technologyProxy:getCatchupData(slot0.tecID)

	if slot0.state == TechnologyCatchup.STATE_FINISHED_ALL then
		setActive(slot0.choosePanel:Find("FinishAll"), true)
		setActive(slot0.choosePanel:Find("ProgressTitle"), false)
	elseif #slot0.urList > 0 then
		setActive(slot0.choosePanel:Find("FinishAll"), false)

		slot7 = "FinishPart"

		setActive(slot0.choosePanel:Find(slot7), slot1:isFinishSSR())

		for slot7, slot8 in ipairs(slot0.urList) do
			setActive(slot0.choosePanel:Find("Finish_" .. slot8), slot1:isFinish(slot8))
		end
	end
end

slot0_0.updateProgress = function(slot0, slot1)
	local slot3, slot4
	setActive(slot0.choosePanel:Find("ProgressTitle"), true)

	slot3 = slot0.technologyProxy:getCatchupData(slot0.tecID):getTargetNum(slot1)
	slot4 = slot0:getMaxNum(slot1)

	if slot0:isUR(slot1) then
		setActive(slot0.urProgress, true)
		setActive(slot0.ssrProgress, false)
		setText(slot0.urProgress:Find("Text"), slot3 .. "/" .. slot4)
	else
		setActive(slot0.urProgress, false)
		setActive(slot0.ssrProgress, true)
		setText(slot0.ssrProgress:Find("Text"), slot3 .. "/" .. slot4)
	end
end

slot0_0.isUR = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.urList) do
		if slot1 == slot6 then
			return true
		end
	end

	return false
end

slot0_0.getMaxNum = function(slot0, slot1)
	return slot0:isUR(slot1) and pg.technology_catchup_template[slot0.tecID].obtain_max_per_ur or pg.technology_catchup_template[slot0.tecID].obtain_max
end

slot0_0.willExit = function(slot0)
	slot0:setAutoLoaderRegister(false)
end

slot0_0.getShipBluePrintCurExp = function(slot0, slot1)
	local slot2, slot7
	slot2 = slot1.level
	slot3 = slot1.fateLevel
	slot5 = slot1:getConfig("strengthen_effect")
	slot6 = slot1:getConfig("fate_strengthen")
	slot7 = 0 + slot1.exp

	for slot11 = 1, slot2 do
		slot7 = slot7 + pg.ship_strengthen_blueprint[slot5[slot11]].need_exp
	end

	for slot11 = 1, slot3 do
		slot7 = slot7 + pg.ship_strengthen_blueprint[slot6[slot11]].need_exp
	end

	return slot7
end

return slot0_0
