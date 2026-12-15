local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0
slot0_0 = class("ShipMainScene", import("...base.BaseUI"))
slot1_0 = 0
slot2_0 = 0.2
slot3_0 = 0.3
slot4_0 = 3
slot5 = 0.5
slot6_0 = 11

slot0_0.getUIName = function(slot0)
	return "ShipMainScene"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = getProxy(BayProxy):getShipById(slot0.contextData.shipId)
	slot2 = {
		"ui/ShipDetailView",
		"bg/star_level_bg_" .. slot1:rarity2bgPrintForGet(),
		"ui/star_level_bg_" .. slot1:rarity2bgPrintForGet()
	}
	slot3 = slot1:getRarity()
	slot4 = pg.ship_skin_template[slot1:getSkinId()]
	slot5 = slot4.rarity_bg and slot4.rarity_bg ~= ""

	if slot3 > 2 and not slot5 then
		table.insert(slot2, "ui/al_bg02_" .. slot3 - 1)
	end

	return table.insertto(slot2, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = getProxy(BayProxy)
	slot2_1 = slot2_1:getShipById(slot0_1.contextData.shipId)

	parallelAsync({
		function (slot0)
			LoadSpriteAsync("bg/star_level_bg_" .. slot2_1:rarity2bgPrintForGet(), "", slot0)
		end,
		function (slot0)
			if slot0_1.exited then
				return
			end

			pg.PoolMgr.GetInstance():PreloadAsset("ui/ShipDetailView", "", nil, true, slot0)
		end
	}, slot1)
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0:GetShareData():SetPlayer(slot1)

	if slot0._resPanel then
		slot0._resPanel:setResources(slot1)
	end
end

slot0_0.setShipList = function(slot0, slot1)
	slot0.shipList = slot1
end

slot0_0.setShip = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1:GetShareData():SetShipVO(slot1_1)

	slot2_1 = false

	if slot0_1.shipVO and slot0_1.shipVO.id ~= slot1_1.id then
		slot0_1:StopPreVoice()

		slot2_1 = true
	end

	slot0_1.shipVO = slot1_1

	SplitPackConst.DownloadByLuaArr(ResPathSupport.GetShipAllRes(slot1_1), function ()
		local slot0
		if slot0_1.exited or slot0_1.shipVO ~= slot1_1 then
			return
		end

		setActive(slot0_1.npcFlagTF, slot1_1:isActivityNpc())
		slot0_1:setToggleEnable()

		slot0 = pg.ship_skin_template[slot0_1.shipVO:getSkinId()]
		slot0_1.isSpBg = slot0.rarity_bg and slot0.rarity_bg ~= ""

		slot0_1:updatePreference(slot1_1)
		slot0_1.shipDetailView:ActionInvokeExclusive("UpdateUI")
		slot0_1.shipFashionView:ActionInvokeExclusive("UpdateUI")
		slot0_1.shipEquipView:ActionInvokeExclusive("UpdateUI")

		if slot2_1 and not slot0_1:checkToggleActive(ShipViewConst.currentPage) then
			triggerToggle(slot0_1.detailToggle, true)
		end
	end)
end

slot0_0.equipmentChange = function(slot0)
	if slot0.shipDetailView then
		slot0.shipDetailView:ActionInvoke("UpdateUI")
	end
end

slot0_0.setToggleEnable = function(slot0)
	for slot4, slot5 in pairs(slot0.togglesList) do
		setActive(slot5, slot0:checkToggleActive(slot4))
	end

	setActive(slot0.technologyToggle, slot0.shipVO:isBluePrintShip())
	SetActive(slot0.metaToggle, slot0.shipVO:isMetaShip())
end

slot0_0.checkToggleActive = function(slot0, slot1)
	if slot1 == ShipViewConst.PAGE.DETAIL then
		return true
	elseif slot1 == ShipViewConst.PAGE.EQUIPMENT then
		return true
	elseif slot1 == ShipViewConst.PAGE.INTENSIFY then
		return not slot0.shipVO:isTestShip() and not slot0.shipVO:isBluePrintShip() and not slot0.shipVO:isMetaShip()
	elseif slot1 == ShipViewConst.PAGE.UPGRADE then
		return not slot0.shipVO:isTestShip() and not slot0.shipVO:isBluePrintShip() and not slot0.shipVO:isMetaShip()
	elseif slot1 == ShipViewConst.PAGE.REMOULD then
		return not slot0.shipVO:isTestShip() and not slot0.shipVO:isBluePrintShip() and pg.ship_data_trans[slot0.shipVO.groupId] and not slot0.shipVO:isMetaShip()
	elseif slot1 == ShipViewConst.PAGE.FASHION then
		if not slot0:hasFashion() then
			return false
		else
			slot3 = nil
			slot3 = (PaintingGroupConst.IsPaintingNeedCheck() or false) and PaintingGroupConst.CalcPaintingListSize(PaintingGroupConst.GetPaintingNameListByShipVO(slot0.shipVO)) > 0

			return not slot3
		end
	else
		return false
	end
end

slot0_0.setSkinList = function(slot0, slot1)
	slot0.shipFashionView:ActionInvoke("SetSkinList", slot1)
end

slot0_0.updateLock = function(slot0)
	slot0.shipDetailView:ActionInvoke("UpdateLock")
end

slot0_0.updatePreferenceTag = function(slot0)
	slot0.shipDetailView:ActionInvoke("UpdatePreferenceTag")
end

slot0_0.updateFashionTag = function(slot0)
	slot0.shipDetailView:ActionInvoke("UpdateFashionTag")
end

slot0_0.closeRecordPanel = function(slot0)
	slot0.shipDetailView:ActionInvoke("CloseRecordPanel")
end

slot0_0.updateRecordEquipments = function(slot0, slot1)
	slot0.shipDetailView:UpdateRecordEquipments(slot1)
	slot0.shipDetailView:UpdateRecordSpWeapons(slot1)
end

slot0_0.setModPanel = function(slot0, slot1)
	slot0.modPanel = slot1
end

slot0_0.setMaxLevelHelpFlag = function(slot0, slot1)
	slot0.maxLevelHelpFlag = slot1
end

slot0_0.checkMaxLevelHelp = function(slot0)
	if not slot0.maxLevelHelpFlag and slot0.shipVO and slot0.shipVO:isReachNextMaxLevel() then
		slot0:openHelpPage()

		slot0.maxLevelHelpFlag = true

		getProxy(SettingsProxy):setMaxLevelHelp(true)
	end
end

slot0_0.GetShareData = function(slot0)
	if not slot0.shareData then
		slot0.shareData = ShipViewShareData.New(slot0.contextData)

		slot0.shipDetailView:SetShareData(slot0.shareData)
		slot0.shipFashionView:SetShareData(slot0.shareData)
		slot0.shipEquipView:SetShareData(slot0.shareData)
		slot0.shipEquipView:ActionInvoke("InitEvent")
		slot0.shipHuntingRangeView:SetShareData(slot0.shareData)
		slot0.shipCustomMsgBox:SetShareData(slot0.shareData)
		slot0.shipChangeNameView:SetShareData(slot0.shareData)
	end

	return slot0.shareData
end

slot0_0.hasFashion = function(slot0)
	return slot0.shareData:HasFashion()
end

slot0_0.DisplayRenamePanel = function(slot0, slot1)
	slot0.shipChangeNameView:Load()
	slot0.shipChangeNameView:ActionInvoke("DisplayRenamePanel", slot1)
end

slot0_0.init = function(slot0)
	slot0:initShip()
	slot0:initPages()
	slot0:initEvents()

	slot0.bgEffect = slot0.bgEffect or {}
	slot0.mainCanvasGroup = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.commonCanvasGroup = slot0._tf:Find("blur_panel/adapt"):GetComponent(typeof(CanvasGroup))
	Input.multiTouchEnabled = false
end

slot0_0.initShip = function(slot0)
	slot1 = slot0._tf
	slot0.shipInfo = slot1:Find("main/character")

	setActive(slot0.shipInfo, true)

	slot0.tablePainting = {
		slot0.shipInfo:Find("painting"),
		slot0.shipInfo:Find("painting2")
	}
	slot0.nowPainting = nil
	slot0.isRight = true
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.common = slot0.blurPanel:Find("adapt")
	slot0.npcFlagTF = slot0.common:Find("name/npc")
	slot0.shipName = slot0.common:Find("name")
	slot0.shipInfoStarTpl = slot0.shipName:Find("star_tpl")
	slot0.nameEditFlag = slot0.shipName:Find("nameRect/editFlag")

	setActive(slot0.shipName, true)
	setActive(slot0.shipInfoStarTpl, false)
	setActive(slot0.nameEditFlag, false)

	slot0.energyTF = slot0.shipName:Find("energy")
	slot0.energyDescTF = slot0.energyTF:Find("desc")
	slot0.energyText = slot0.energyTF:Find("desc/desc")

	setActive(slot0.energyDescTF, false)

	slot0.character = slot0._tf:Find("main/character")
	slot0.chat = slot0._tf:Find("main/character/chat")
	slot0.chatBg = slot0._tf:Find("main/character/chat/chatbgtop")
	slot0.chatText = slot0.chat:Find("Text")
	rtf(slot0.chat).localScale = Vector3.New(0, 0, 1)
	slot0.initChatBgH = slot0.chatBg.sizeDelta.y
	slot0.initChatTextH = slot0.chatText.sizeDelta.y
	slot0.initfontSize = slot0.chatText:GetComponent(typeof(Text)).fontSize
end

slot0_0.initPages = function(slot0_1)
	local slot4
	ShipViewConst.currentPage = nil
	slot0_1.background = slot0_1._tf:Find("background")

	setActive(slot0_1.background, true)

	slot0_1.main = slot0_1._tf:Find("main")
	slot0_1.mainMask = slot0_1.main:GetComponent(typeof(RectMask2D))
	slot0_1.toggles = slot0_1.common:Find("left_length/frame/root")
	slot0_1.detailToggle = slot0_1.toggles:Find("detail_toggle")
	slot0_1.equipmentToggle = slot0_1.toggles:Find("equpiment_toggle")
	slot0_1.intensifyToggle = slot0_1.toggles:Find("intensify_toggle")
	slot0_1.upgradeToggle = slot0_1.toggles:Find("upgrade_toggle")
	slot0_1.remouldToggle = slot0_1.toggles:Find("remould_toggle")
	slot0_1.technologyToggle = slot0_1.toggles:Find("technology_toggle")
	slot0_1.metaToggle = slot0_1.toggles:Find("meta_toggle")
	slot0_1.togglesList = {
		[ShipViewConst.PAGE.DETAIL] = slot0_1.detailToggle,
		[ShipViewConst.PAGE.EQUIPMENT] = slot0_1.equipmentToggle,
		[ShipViewConst.PAGE.INTENSIFY] = slot0_1.intensifyToggle,
		[ShipViewConst.PAGE.UPGRADE] = slot0_1.upgradeToggle,
		[ShipViewConst.PAGE.REMOULD] = slot0_1.remouldToggle
	}
	slot0_1.detailContainer = slot0_1.main:Find("detail_container")

	setAnchoredPosition(slot0_1.detailContainer, {
		x = 1300
	})

	slot0_1.fashionContainer = slot0_1.main:Find("fashion_container")

	setAnchoredPosition(slot0_1.fashionContainer, {
		x = 900
	})

	slot0_1.equipContainer = slot0_1.main:Find("equip_container")
	slot0_1.equipLCon = slot0_1.equipContainer:Find("equipment_l_container")
	slot0_1.equipRCon = slot0_1.equipContainer:Find("equipment_r_container")
	slot0_1.equipBCon = slot0_1.equipContainer:Find("equipment_b_container")

	setAnchoredPosition(slot0_1.equipRCon, {
		x = 750
	})
	setAnchoredPosition(slot0_1.equipLCon, {
		x = -700
	})
	setAnchoredPosition(slot0_1.equipBCon, {
		y = -540
	})

	slot0_1.shipDetailView = ShipDetailView.New(slot0_1.detailContainer, slot0_1.event, slot0_1.contextData)
	slot0_1.shipFashionView = ShipFashionView.New(slot0_1.fashionContainer, slot0_1.event, slot0_1.contextData)
	slot0_1.shipEquipView = ShipEquipView.New(slot0_1.equipContainer, slot0_1.event, slot0_1.contextData)
	slot0_1.shipHuntingRangeView = ShipHuntingRangeView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.shipCustomMsgBox = ShipCustomMsgBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.shipChangeNameView = ShipChangeNameView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot4 = slot0_1.contextData
	slot0_1.expItemUsagePage = ShipExpItemUsagePage.New(slot0_1._tf, slot0_1.event, slot4)

	for slot4, slot5 in ipairs({
		slot0_1.shipDetailView,
		slot0_1.shipFashionView,
		slot0_1.shipEquipView,
		slot0_1.shipHuntingRangeView,
		slot0_1.shipCustomMsgBox,
		slot0_1.shipChangeNameView,
		slot0_1.expItemUsagePage
	}) do
		slot5:RegisterView(slot0_1)
	end

	slot0_1.viewList = {
		[ShipViewConst.PAGE.DETAIL] = slot0_1.shipDetailView,
		[ShipViewConst.PAGE.FASHION] = slot0_1.shipFashionView,
		[ShipViewConst.PAGE.EQUIPMENT] = slot0_1.shipEquipView
	}

	onButton(slot0_1, slot0_1.shipName, function ()
		local slot0, slot1
		if slot0_1.shipVO.propose and not slot0_1.shipVO:IsXIdol() then
			if not SettingsConst.GetConfigSettingsActivate(SettingsConst.DisplayCustomShipName) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_rename_switch_tip"))

				return
			end

			slot0 = slot0_1.shipVO.renameTime + 2592000 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0 > 0 then
				if math.floor(slot0 / 60 / 60 / 24) < 1 then
					slot1 = 1
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("word_rename_time_tip", slot1))
			else
				slot0_1:DisplayRenamePanel(true)
			end
		end
	end, SFX_PANEL)
end

slot0_0.initEvents = function(slot0_1)
	slot0_1:bind(ShipViewConst.SWITCH_TO_PAGE, function (slot0, slot1)
		slot0_1:gotoPage(slot1)
	end)
	slot0_1:bind(ShipViewConst.LOAD_PAINTING, function (slot0, slot1, slot2)
		slot0_1:loadPainting(slot1, slot2)
	end)
	slot0_1:bind(ShipViewConst.LOAD_PAINTING_BG, function (slot0, slot1, slot2, slot3)
		slot0_1:loadSkinBg(slot1, slot2, slot3, slot0_1.isSpBg)
	end)
	slot0_1:bind(ShipViewConst.HIDE_SHIP_WORD, function (slot0)
		slot0_1:hideShipWord()
	end)
	slot0_1:bind(ShipViewConst.SET_CLICK_ENABLE, function (slot0, slot1)
		slot0_1.mainCanvasGroup.blocksRaycasts = slot1
		slot0_1.commonCanvasGroup.blocksRaycasts = slot1
		GetOrAddComponent(slot0_1.detailContainer, "CanvasGroup").blocksRaycasts = slot1
	end)
	slot0_1:bind(ShipViewConst.SHOW_CUSTOM_MSG, function (slot0, slot1)
		slot0_1.shipCustomMsgBox:Load()
		slot0_1.shipCustomMsgBox:ActionInvoke("showCustomMsgBox", slot1)
	end)
	slot0_1:bind(ShipViewConst.HIDE_CUSTOM_MSG, function (slot0)
		slot0_1.shipCustomMsgBox:ActionInvoke("hideCustomMsgBox")
	end)
	slot0_1:bind(ShipViewConst.DISPLAY_HUNTING_RANGE, function (slot0, slot1)
		if slot1 then
			slot0_1.shipHuntingRangeView:Load()
			slot0_1.shipHuntingRangeView:ActionInvoke("DisplayHuntingRange")
		else
			slot0_1.shipHuntingRangeView:HideHuntingRange()
		end
	end)
	slot0_1:bind(ShipViewConst.PAINT_VIEW, function (slot0, slot1)
		if slot1 then
			slot0_1:paintView()
		else
			slot0_1:hidePaintView(true)
		end
	end)
	slot0_1:bind(ShipViewConst.SHOW_EXP_ITEM_USAGE, function (slot0, slot1)
		slot0_1.expItemUsagePage:ExecuteAction("Show", slot1)
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	slot0_1:addRingDragListenter()

	slot3 = slot0_1.common

	onButton(slot0_1, slot3:Find("top/back_btn"), function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		if not slot0_1.everTriggerBack then
			LeanTween.delayedCall(0.3, System.Action(function ()
				slot0_1:closeView()
			end))

			slot0_1.everTriggerBack = true
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.npcFlagTF, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_actnpc.tip
		})
	end, SFX_PANEL)

	slot1 = slot0_1.common
	slot0_1.helpBtn = slot1:Find("help_btn")

	slot4_1 = function()
		slot0_1:openHelpPage(ShipViewConst.currentPage)
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, slot5)

	for slot4_1, slot5 in pairs(slot0_1.togglesList) do
		if slot5 == slot0_1.upgradeToggle or slot5 == slot0_1.remouldToggle or slot5 == slot0_1.equipmentToggle then
			onToggle(slot0_1, slot5, function (slot0)
				if slot0 then
					if LeanTween.isTweening(go(slot0_1.chat)) then
						LeanTween.cancel(go(slot0_1.chat))
					end

					rtf(slot0_1.chat).localScale = Vector3.New(0, 0, 1)
					slot0_1.chatFlag = false

					slot0_1:switchToPage(slot4_1)
				end
			end, SFX_PANEL)
		else
			onToggle(slot0_1, slot5, function (slot0)
				if slot0 then
					slot0_1:switchToPage(slot4_1)
				end
			end, SFX_PANEL)
		end
	end

	onButton(slot0_1, slot0_1.technologyToggle, function ()
		slot0_1:emit(ShipMainMediator.ON_TECHNOLOGY, slot0_1.shipVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.metaToggle, function ()
		slot0_1:emit(ShipMainMediator.ON_META, slot0_1.shipVO)
	end, SFX_PANEL)
	onButton(slot0_1, tf(slot0_1.character), function ()
		if ShipViewConst.currentPage ~= ShipViewConst.PAGE.FASHION then
			slot0_1:displayShipWord("detail")
		end
	end)
	onButton(slot0_1, slot0_1.energyTF, function ()
		slot0_1:showEnergyDesc()
		getProxy(CommanderManualProxy):TaskProgressAdd(2022, 1)
	end)
	slot0_1:OverlayPanel(slot0_1.chat, {
		groupDelta = 1
	})
	slot0_1:OverlayPanel(slot0_1.blurPanel)

	slot1 = slot0_1:checkToggleActive(slot0_1.contextData.page) and slot0_1.contextData.page
	slot1 = slot1 or ShipViewConst.PAGE.DETAIL

	slot0_1:gotoPage(slot1)

	if ShipViewConst.currentPage == ShipViewConst.PAGE.DETAIL or slot1 == ShipViewConst.PAGE.DETAIL then
		slot0_1:displayShipWord(slot0_1:getInitmacyWords())
		slot0_1:checkMaxLevelHelp()
	end

	slot0_1:changePaintingSortLayer(true)
end

slot0_0.openHelpPage = function(slot0, slot1)
	local slot2
	if slot1 == ShipViewConst.PAGE.EQUIPMENT then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_equip.tip
		})
	elseif slot1 == ShipViewConst.PAGE.DETAIL then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_detail.tip
		})
	elseif slot1 == ShipViewConst.PAGE.INTENSIFY then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_intensify.tip
		})
	elseif slot1 == ShipViewConst.PAGE.UPGRADE then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_upgrate.tip
		})
	elseif slot1 == ShipViewConst.PAGE.FASHION then
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_fashion.tip
		})
	else
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_shipinfo_maxlevel.tip
		})
	end
end

slot0_0.showAwakenCompleteAni = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot0_1._tf:Find("AwakenCompleteWindows(Clone)")

	if slot3 then
		slot0_1.awakenAni = go(slot3)
	end

	if not slot0_1.awakenAni then
		table.insert(slot2, function (slot0_2)
			local slot2
			if slot0_1.requestAwaken then
				slot0_1._loader:CancelRequest(slot0_1.requestAwaken)

				slot0_1.requestAwaken = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestAwaken = slot2:GetPrefab("ui/AwakenCompleteWindows", "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.awakenAni = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.awakenAni

		slot0_2:SetActive(true)

		slot0_1.awakenPlay = true

		onButton(slot0_1, slot0_1.awakenAni, function ()
			slot0_1.awakenAni:GetComponent("Animator"):SetBool("endFlag", true)
		end)

		slot0_2 = tf(slot0_1.awakenAni)
		slot1 = pg.UIMgr.GetInstance()

		slot1:BlurPanel(slot0_2)
		setText(slot0_2:Find("window/desc"), slot1_1)

		slot1 = slot0_2:GetComponent("DftAniEvent")

		slot1:SetEndEvent(function (slot0)
			slot0_1.awakenAni:GetComponent("Animator"):SetBool("endFlag", false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1.common)
			slot0_1.awakenAni:SetActive(false)

			slot0_1.awakenPlay = false
		end)
	end)
end

slot0_0.updatePreference = function(slot0, slot1)
	local slot2, slot4, slot5, slot7, slot8, slot12
	slot2 = slot1:getConfigTable()

	setScrollText(slot0.shipName:Find("nameRect/name_mask/Text"), slot0.shipVO:getName())
	setText(slot0.shipName:Find("english_name"), slot2.english_name)
	setActive(slot0.nameEditFlag, slot1.propose and not slot1:IsXIdol())

	slot4 = LoadSprite("energy", slot1:getEnergyPrint())

	if not slot4 then
		warning("找不到疲劳")
	end

	setImageSprite(slot0.energyTF, slot4, true)
	setActive(slot0.energyTF, true)

	slot5 = slot0.shipName:Find("stars")

	removeAllChildren(slot5)

	slot6 = slot1:getStar()
	slot7 = slot1:getMaxStar()

	for slot11 = 1, slot7 do
		slot12 = cloneTplTo(slot0.shipInfoStarTpl, slot5, "star_" .. slot11)

		setActive(slot12:Find("star_tpl"), slot11 <= slot6)
		setActive(slot12:Find("empty_star_tpl"), true)
	end

	if ShipViewConst.currentPage ~= ShipViewConst.PAGE.FASHION then
		slot0:loadPainting(slot0.shipVO:getPainting())
		slot0:loadSkinBg(slot0.shipVO:rarity2bgPrintForGet(), slot0.shipVO:isBluePrintShip(), slot0.shipVO:isMetaShip(), slot0.isSpBg)
	end

	slot8 = LoadSprite("shiptype", slot1:getShipType())

	if not slot8 then
		warning("找不到船形, shipConfigId: " .. slot1.configId)
	end

	setImageSprite(slot0.shipName:Find("type"), slot8, true)
end

slot0_0.doUpgradeMaxLeveAnim = function(slot0_1, slot1, slot2, slot3_1)
	local slot4
	slot0_1.inUpgradeAnim = true
	slot4 = slot0_1.shipDetailView

	slot4:DoLeveUpAnim(slot1, slot2, function ()
		if slot3_1 then
			slot3_1()
		end

		slot0_1.inUpgradeAnim = nil
	end)
end

slot0_0.addRingDragListenter = function(slot0_1)
	local slot1, slot4, slot2_1, slot3_1
	slot1 = GetOrAddComponent(slot0_1._tf, "EventTriggerListener")
	slot2_1 = nil
	slot3_1 = 0
	slot4 = nil

	slot1:AddBeginDragFunc(function ()
		slot3_1 = 0
		slot2_1 = nil
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		local slot2
		if not slot0_1.inPaintingView then
			slot2 = slot1.position

			if not slot2_1 then
				slot2_1 = slot2
			end

			slot3_1 = slot2.x - slot2_1.x
		end
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		if not slot0_1.inPaintingView then
			if slot3_1 < -50 then
				if not slot0_1.isLoading then
					slot0_1:emit(ShipMainMediator.NEXTSHIP, -1)
				end
			elseif slot3_1 > 50 and not slot0_1.isLoading then
				slot0_1:emit(ShipMainMediator.NEXTSHIP)
			end
		end
	end)
end

slot0_0.showEnergyDesc = function(slot0_1)
	local slot1, slot2
	if slot0_1.energyTimer then
		return
	end

	setActive(slot0_1.energyDescTF, true)

	slot1, slot2 = slot0_1.shipVO:getEnergyPrint()

	setText(slot0_1.energyText, i18n(slot2))

	slot0_1.energyTimer = Timer.New(function ()
		setActive(slot0_1.energyDescTF, false)
		slot0_1.energyTimer:Stop()

		slot0_1.energyTimer = nil
	end, 2, 1)

	slot0_1.energyTimer:Start()
end

slot0_0.displayShipWord = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot11
	if ShipViewConst.currentPage == ShipViewConst.PAGE.EQUIPMENT or ShipViewConst.currentPage == ShipViewConst.PAGE.UPGRADE then
		rtf(slot0_1.chat).localScale = Vector3.New(0, 0, 1)

		return
	end

	if slot2 or not slot0_1.chatFlag then
		local slot9_1, slot10_1
		slot0_1.chatFlag = true
		slot0_1.chat.localScale = Vector3.zero

		setActive(slot0_1.chat, true)

		slot0_1.chat.localPosition = Vector3(slot0_1.character.localPosition.x + 100, slot0_1.chat.localPosition.y, 0)
		slot3 = slot0_1.shipVO:getCVIntimacy()

		if findTF(slot0_1.nowPainting, "fitter").childCount > 0 then
			ShipExpressionHelper.SetExpression(findTF(slot0_1.nowPainting, "fitter"):GetChild(0), slot0_1.paintingCode, slot1, slot3)
		end

		slot4, slot5, slot6 = ShipWordHelper.GetWordAndCV(slot0_1.shipVO:getSkinId(), slot1, nil, nil, slot3)
		slot7 = slot0_1.chatText:GetComponent(typeof(Text))

		if PLATFORM_CODE ~= PLATFORM_US then
			setText(slot0_1.chatText, SwitchSpecialChar(slot6))
		else
			slot7.fontSize = slot0_1.initfontSize

			setTextEN(slot0_1.chatText, slot6)

			while slot0_1.initChatTextH < slot7.preferredHeight do
				slot7.fontSize = slot7.fontSize - 2

				setTextEN(slot0_1.chatText, slot6)

				if slot7.fontSize < 20 then
					break
				end
			end
		end

		if CHAT_POP_STR_LEN < #slot7.text then
			slot7.alignment = TextAnchor.MiddleLeft
		else
			slot7.alignment = TextAnchor.MiddleCenter
		end

		slot8 = slot7.preferredHeight + 120

		if slot0_1.initChatBgH < slot8 then
			slot0_1.chatBg.sizeDelta = Vector2.New(slot0_1.chatBg.sizeDelta.x, slot8)
		else
			slot0_1.chatBg.sizeDelta = Vector2.New(slot0_1.chatBg.sizeDelta.x, slot0_1.initChatBgH)
		end

		slot9_1 = slot4_0

		slot10_1 = function()
			local slot1
			if slot0_1.chatFlag then
				if slot0_1.chatani1Id then
					LeanTween.cancel(slot0_1.chatani1Id)
				end

				if slot0_1.chatani2Id then
					LeanTween.cancel(slot0_1.chatani2Id)
				end
			end

			slot1 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(1, 1, 1), slot3_0)
			slot1 = slot1:setEase(LeanTweenType.easeOutBack)
			slot0_1.chatani1Id = slot1:setOnComplete(System.Action(function ()
				local slot1
				slot1 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(0, 0, 1), slot3_0)
				slot1 = slot1:setEase(LeanTweenType.easeInBack)
				slot1 = slot1:setDelay(slot3_0 + slot9_1)
				slot0_1.chatani2Id = slot1:setOnComplete(System.Action(function ()
					slot0_1.chatFlag = nil
				end)).uniqueId
			end)).uniqueId
		end

		if slot5 then
			slot0_1:StopPreVoice()

			slot11 = pg.CriMgr.GetInstance()

			slot11:PlaySoundEffect_V3(slot5, function (slot0)
				if slot0 then
					slot9_1 = slot0:GetLength() * 0.001
				end

				slot10_1()
			end)

			slot0_1.preVoiceContent = slot5
		else
			slot10_1()
		end
	end
end

slot0_0.StopPreVoice = function(slot0)
	if slot0.preVoiceContent ~= nil then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0.preVoiceContent)
	end
end

slot0_0.startChatTimer = function(slot0_1)
	if slot0_1.chatFlag then
		return
	end

	if slot0_1.chatTimer then
		slot0_1.chatTimer:Stop()

		slot0_1.chatTimer = nil
	end

	slot0_1.chatTimer = Timer.New(function ()
		slot0_1:displayShipWord(slot0_1:getInitmacyWords())
	end, slot6_0, 1)

	slot0_1.chatTimer:Start()
end

slot0_0.hideShipWord = function(slot0_1)
	local slot1
	if slot0_1.chatFlag then
		if slot0_1.chatani1Id then
			LeanTween.cancel(slot0_1.chatani1Id)
		end

		if slot0_1.chatani2Id then
			LeanTween.cancel(slot0_1.chatani2Id)
		end

		slot1 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(0, 0, 1), slot3_0)
		slot1 = slot1:setEase(LeanTweenType.easeInBack)

		slot1:setOnComplete(System.Action(function ()
			slot0_1.chatFlag = nil
		end))
	end

	slot0_1:StopPreVoice()
end

slot0_0.gotoPage = function(slot0_1, slot1_1)
	if slot1_1 == ShipViewConst.PAGE.FASHION then
		slot0_1:checkPaintingRes(function ()
			slot0_1:switchToPage(slot1_1)
		end)
	else
		triggerToggle(slot0_1.togglesList[slot1_1], true)
	end
end

slot0_0.switchToPage = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		setActive(slot0_1.detailContainer, false)

		if slot0 == ShipViewConst.PAGE.DETAIL then
			setActive(slot0_1.detailContainer, slot1)

			slot2 = slot1 and {
				slot0_1.detailContainer.rect.width + 200,
				0
			}
			slot2 = slot2 or {
				0,
				slot0_1.detailContainer.rect.width + 200
			}

			shiftPanel(slot0_1.detailContainer, slot2[2], 0, slot2_0, 0):setFrom(slot2[1])
		elseif slot0 == ShipViewConst.PAGE.EQUIPMENT then
			slot2 = {
				-(slot0_1.equipLCon.rect.width + 190),
				190
			}
			slot3 = {
				slot0_1.equipRCon.rect.width,
				10
			}
			slot4 = {
				-slot0_1.equipBCon.rect.height,
				0
			}
			slot5 = slot1 and 1 or 2
			slot6 = slot1 and 2 or 1

			shiftPanel(slot0_1.equipLCon, slot2[slot6], 0, slot2_0, 0):setFrom(slot2[slot5])
			shiftPanel(slot0_1.equipRCon, slot3[slot6], 0, slot2_0, 0):setFrom(slot3[slot5])
			shiftPanel(slot0_1.equipBCon, 0, slot4[slot6], slot2_0, 0):setFrom(slot4[slot5])
		elseif slot0 == ShipViewConst.PAGE.FASHION then
			slot2 = slot1 and {
				slot0_1.fashionContainer.rect.width + 150,
				0
			}
			slot2 = slot2 or {
				0,
				slot0_1.fashionContainer.rect.width + 150
			}

			shiftPanel(slot0_1.fashionContainer, slot2[2], 0, slot2_0, 0):setFrom(slot2[1])

			if slot1 then
				slot0_1.shipFashionView:ActionInvoke("UpdateFashion")
			end
		elseif slot0 == ShipViewConst.PAGE.INTENSIFY then
			if slot1 then
				slot0_1:emit(ShipMainMediator.OPEN_INTENSIFY)
			else
				slot0_1:emit(ShipMainMediator.CLOSE_INTENSIFY)
			end
		elseif slot0 == ShipViewConst.PAGE.UPGRADE then
			if slot1 then
				slot0_1:emit(ShipMainMediator.ON_UPGRADE)
			else
				slot0_1:emit(ShipMainMediator.CLOSE_UPGRADE)
			end
		elseif slot0 == ShipViewConst.PAGE.REMOULD then
			if slot1 then
				slot0_1:emit(ShipMainMediator.OPEN_REMOULD)
			else
				slot0_1:emit(ShipMainMediator.CLOSE_REMOULD)
			end
		end

		slot0_1:blurPage(slot0, slot1)

		if slot0 ~= ShipViewConst.PAGE.FASHION then
			slot0_1.fashionSkinId = slot0_1.shipVO:getSkinId()

			slot0_1:loadPainting(slot0_1.shipVO:getPainting())
		end

		slot2 = not ShipViewConst.IsSubLayerPage(slot0)
		slot3 = slot0_1.bgEffect
		slot3 = slot3 and slot0_1.bgEffect[slot0_1.shipVO:getRarity()]

		if slot3 then
			setActive(slot3, slot0 ~= ShipViewConst.PAGE.REMOULD and slot0_1.shipVO.bluePrintFlag and slot0_1.shipVO.bluePrintFlag == 0)
			slot0_1:changePaintingSortLayer(true)
		end

		setActive(slot0_1.helpBtn, slot2)
	end

	switchHandler = function()
		if slot1_1 == ShipViewConst.currentPage and slot2_1 then
			slot3_1(slot1_1, true)
		elseif slot1_1 ~= ShipViewConst.currentPage then
			if ShipViewConst.currentPage then
				slot3_1(ShipViewConst.currentPage, false)
			end

			ShipViewConst.currentPage = slot1_1
			slot0_1.contextData.page = slot1_1

			slot3_1(slot1_1, true)
			slot0_1:switchPainting()
		end
	end

	if slot0_1.viewList[slot1_1] ~= nil then
		slot4 = slot0_1.viewList[slot1_1]

		if not slot4:GetLoaded() then
			slot4:Load()
			slot4:CallbackInvoke(switchHandler)
		else
			switchHandler()
		end
	else
		switchHandler()
	end
end

slot0_0.blurPage = function(slot0, slot1, slot2)
	if slot1 == ShipViewConst.PAGE.DETAIL then
		slot0.shipDetailView:ActionInvoke("OnSelected", slot2)
	elseif slot1 == ShipViewConst.PAGE.EQUIPMENT then
		slot0.shipEquipView:ActionInvoke("OnSelected", slot2)
	elseif slot1 == ShipViewConst.PAGE.FASHION then
		slot0.shipFashionView:ActionInvoke("OnSelected", slot2)
	elseif slot1 == ShipViewConst.PAGE.INTENSIFY then
		-- Nothing
	elseif slot1 == ShipViewConst.PAGE.UPGRADE then
		-- Nothing
	elseif slot1 == ShipViewConst.PAGE.REMOULD then
		-- Nothing
	end
end

slot0_0.switchPainting = function(slot0_1)
	local slot2, slot1_1
	setActive(slot0_1.shipInfo, not ShipViewConst.IsSubLayerPage(ShipViewConst.currentPage))
	setActive(slot0_1.shipName, not ShipViewConst.IsSubLayerPage(ShipViewConst.currentPage))

	if ShipViewConst.currentPage == ShipViewConst.PAGE.EQUIPMENT then
		shiftPanel(slot0_1.shipInfo, -20, 0, slot2_0, 0)

		slot0_1.paintingFrameName = "zhuangbei"
	else
		shiftPanel(slot0_1.shipInfo, -460, 0, slot2_0, 0)

		slot0_1.paintingFrameName = "chuanwu"
	end

	slot1_1 = GetOrAddComponent(findTF(slot0_1.nowPainting, "fitter"), "PaintingScaler")

	slot1_1:Snapshoot()

	slot1_1.FrameName = slot0_1.paintingFrameName
	slot2 = LeanTween.value(go(slot0_1.nowPainting), 0, 1, slot2_0):setOnUpdate(System.Action_float(function (slot0)
		slot1_1.Tween = slot0
		slot0_1.chat.localPosition = Vector3(slot0_1.character.localPosition.x + 100, slot0_1.chat.localPosition.y, 0)
	end)):setEase(LeanTweenType.easeInOutSine)
end

slot0_0.setPreOrNext = function(slot0, slot1, slot2)
	if slot1 then
		slot0.isRight = true
	else
		slot0.isRight = false
	end

	if slot0.shipVO:getGroupId() ~= slot2:getGroupId() then
		slot0.switchCnt = (slot0.switchCnt or 0) + 1
	end
end

slot0_0.loadPainting = function(slot0_1, slot1_1, slot2)
	local slot6, slot7, slot4_1, slot5_1, slot8_1
	slot1_1 = MainMeshImagePainting.StaticGetPaintingName(slot1_1)

	if slot0_1.isLoading == true then
		return
	end

	for slot7, slot8_1 in pairs(slot0_1.tablePainting) do
		slot8_1.localScale = Vector3(1, 1, 1)
	end

	if slot0_1.LoadShipVOId and not slot2 and slot0_1.LoadShipVOId == slot0_1.shipVO.id and slot0_1.LoadPaintingCode == slot1_1 and not slot2 then
		return
	end

	slot4_1 = 0
	slot4_1 = slot0_1.isRight and 1800 or -1800
	slot5_1 = slot0_1:getPaintingFromTable(false)
	slot0_1.isLoading = true
	slot6 = slot0_1.paintingCode
	slot7 = {}

	if slot5_1 then
		table.insert(slot7, function (slot0_2)
			local slot1, slot2, slot3
			slot1 = slot5_1
			slot1 = slot1:GetComponent(typeof(RectTransform))
			slot2 = slot5_1
			slot2 = slot2:GetComponent(typeof(CanvasGroup))

			LeanTween.cancel(go(slot2))

			slot3 = LeanTween.alphaCanvas(slot2, 0, 0.3)
			slot3 = slot3:setFrom(1)

			slot3:setUseEstimatedTime(true)

			slot3 = LeanTween.moveX(slot1, -slot4_1, 0.3)
			slot3 = slot3:setFrom(0)

			slot3:setOnComplete(System.Action(function ()
				slot0_1._loader:RemoveInst(slot5_1)
				slot0_2()
			end))
		end)
	end

	slot8_1 = slot0_1:getPaintingFromTable(true)
	slot0_1.paintingCode = slot1_1

	if slot0_1.paintingCode and slot8_1 then
		local slot9_1
		slot9_1 = slot8_1:GetComponent(typeof(RectTransform))

		table.insert(slot7, function (slot0_2)
			local slot1
			slot0_1.nowPainting = slot8_1
			slot1 = slot0_1._loader

			slot1:GetPaintingPrefab({
				slot8_1,
				slot0_1.paintingCode,
				slot0_1.paintingFrameName or "chuanwu"
			}, true, function ()
				ShipExpressionHelper.SetExpression(findTF(slot8_1, "fitter"):GetChild(0), slot0_1.paintingCode, slot0_1:getInitmacyWords(), slot0_1.shipVO:getCVIntimacy())
				slot0_2()
			end)
		end)
		table.insert(slot7, function (slot0)
			LeanTween.cancel(go(slot9_1))
			LeanTween.moveX(slot9_1, 0, 0.3):setFrom(slot4_1):setOnComplete(System.Action(slot0))
			LeanTween.alphaCanvas(slot8_1:GetComponent(typeof(CanvasGroup)), 1, 0.3):setFrom(0):setUseEstimatedTime(true)
		end)
	end

	parallelAsync(slot7, function ()
		slot0_1.LoadShipVOId = slot0_1.shipVO.id
		slot0_1.LoadPaintingCode = slot1_1
		slot0_1.isLoading = false
	end)
end

slot0_0.getPaintingFromTable = function(slot0, slot1)
	if slot0.tablePainting == nil then
		print("self.tablePainting为空")

		return
	end

	for slot5 = 1, #slot0.tablePainting do
		if findTF(slot0.tablePainting[slot5], "fitter").childCount == 0 then
			if slot1 == true and slot0.tablePainting[slot5] then
				return slot0.tablePainting[slot5]
			end
		elseif slot1 == false and slot0.tablePainting[slot5] then
			return slot0.tablePainting[slot5]
		end
	end
end

slot0_0.loadSkinBg = function(slot0_1, slot1_1, slot2, slot3, slot4)
	local slot5, slot6, slot9, slot10
	if not slot0_1.bgEffect then
		slot0_1.bgEffect = {}
	end

	if slot0_1.shipSkinBg ~= slot1_1 or slot0_1.isDesign ~= slot2 or slot0_1.isMeta ~= slot3 then
		slot0_1.shipSkinBg = slot1_1
		slot0_1.isDesign = slot2
		slot0_1.isMeta = slot3

		if slot0_1.isDesign then
			if slot0_1.metaBg then
				setActive(slot0_1.metaBg, false)
			end

			if slot0_1.bgEffect then
				for slot8_1, slot9 in pairs(slot0_1.bgEffect) do
					setActive(slot9, false)
				end
			end

			if not slot0_1.requestDesign or slot0_1.designName ~= "raritydesign" .. slot0_1.shipVO:getRarity() then
				if slot0_1.requestDesign then
					slot0_1._loader:CancelRequest(slot0_1.requestDesign)

					slot0_1.requestDesign = nil
				end

				slot6 = slot0_1.shipVO
				slot0_1.designName = "raritydesign" .. slot6:getRarity()
				slot5 = slot0_1._loader
				slot0_1.requestDesign = slot5:GetPrefab("ui/" .. slot0_1.designName, "", true, function (slot0)
					slot0_1.designBg = slot0

					slot0.transform:SetParent(slot0_1._tf, false)

					slot0.transform.localPosition = Vector3(1, 1, 1)
					slot0.transform.localScale = Vector3(1, 1, 1)

					slot0.transform:SetSiblingIndex(1)
					setActive(slot0, true)
				end)
			elseif slot0_1.designBg then
				setActive(slot0_1.designBg, true)
			end
		elseif slot0_1.isMeta then
			if slot0_1.designBg then
				setActive(slot0_1.designBg, false)
			end

			if not slot0_1.requestMeta or slot0_1.metaName ~= "raritymeta" .. slot0_1.shipVO:getRarity() then
				local slot8_1
				if slot0_1.requestMeta then
					slot0_1._loader:CancelRequest(slot0_1.requestMeta)

					slot0_1.requestMeta = nil
				end

				slot6 = slot0_1.shipVO
				slot0_1.metaName = "raritymeta" .. slot6:getRarity()
				slot5 = slot0_1._loader
				slot8_1 = ""
				slot0_1.requestMeta = slot5:GetPrefab("ui/" .. slot0_1.metaName, slot8_1, true, function (slot0)
					slot0_1.metaBg = slot0

					slot0.transform:SetParent(slot0_1._tf, false)

					slot0.transform.localPosition = Vector3(1, 1, 1)
					slot0.transform.localScale = Vector3(1, 1, 1)

					slot0.transform:SetSiblingIndex(1)
					setActive(slot0, true)
				end)
			elseif slot0_1.metaBg then
				setActive(slot0_1.metaBg, true)
			end
		else
			if slot0_1.designBg then
				setActive(slot0_1.designBg, false)
			end

			if slot0_1.metaBg then
				setActive(slot0_1.metaBg, false)
			end

			for slot8_1 = 1, 5 do
				slot9 = slot0_1.shipVO:getRarity()

				if slot0_1.bgEffect[slot8_1] then
					setActive(slot0_1.bgEffect[slot8_1], slot8_1 == slot9 and ShipViewConst.currentPage ~= ShipViewConst.PAGE.REMOULD and not slot4)
				elseif slot9 > 2 and slot9 == slot8_1 and not slot4 then
					slot10 = slot0_1._loader

					slot10:GetPrefab("ui/al_bg02_" .. slot9 - 1, "", true, function (slot0)
						slot0_1.bgEffect[slot8_1] = slot0

						slot0.transform:SetParent(slot0_1._tf, false)

						slot0.transform.localPosition = Vector3(0, 0, 0)
						slot0.transform.localScale = Vector3(1, 1, 1)

						slot0.transform:SetSiblingIndex(1)
						setActive(slot0, not ShipViewConst.IsSubLayerPage(ShipViewConst.currentPage))
					end)
				end

				slot0_1:changePaintingSortLayer(true)
			end
		end

		LoadSpriteAsync("bg/star_level_bg_" .. slot1_1, "", function (slot0)
			if not slot0_1.exited and slot0_1.shipSkinBg == slot1_1 then
				setImageSprite(slot0_1.background, slot0)
			end
		end)
	end
end

slot0_0.changePaintingSortLayer = function(slot0, slot1)
	local slot3
	slot2 = nil
	slot2 = slot1 and 12 or -1

	for slot6, slot7 in ipairs(slot0.tablePainting) do
		GetComponent(slot7, typeof(Canvas)).sortingOrder = slot2
	end

	if slot1 then
		slot3 = slot0.shipVO:getRarity()

		if slot0.isDesign and slot0.designBg then
			setActive(slot0.designBg, true)
		elseif slot0.bgEffect and slot3 and slot0.bgEffect[slot3] then
			setActive(slot0.bgEffect[slot3], true)
		end
	else
		if slot0.designBg then
			setActive(slot0.designBg, false)
		end

		if slot0.bgEffect then
			for slot6, slot7 in pairs(slot0.bgEffect) do
				setActive(slot7, false)
			end
		end
	end
end

slot0_0.getInitmacyWords = function(slot0)
	return "feeling" .. Mathf.Clamp(slot0.shipVO:getIntimacyLevel(), 1, 5)
end

slot0_0.paintView = function(slot0_1)
	local slot2, slot3, slot4, slot19, slot1_1, slot5_1, slot6_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	if LeanTween.isTweening(slot0_1.chat.gameObject) then
		LeanTween.cancel(slot0_1.chat.gameObject)

		slot0_1.chat.localScale = Vector3(0, 0, 0)
		slot0_1.chatFlag = nil
	end

	slot0_1.character:GetComponent("Image").enabled = false
	slot0_1.inPaintingView = true
	slot1_1 = {}
	slot2 = slot0_1._tf.childCount
	slot3 = 0

	while slot2 > slot3 do
		slot4 = slot0_1._tf:GetChild(slot3)

		if slot4.gameObject.activeSelf and slot4 ~= slot0_1.main and slot4 ~= slot0_1.background then
			slot1_1[#slot1_1 + 1] = slot4

			setActive(slot4, false)
		end

		slot3 = slot3 + 1
	end

	slot2 = slot0_1.main.childCount
	slot3 = 0

	while slot2 > slot3 do
		slot4 = slot0_1.main:GetChild(slot3)

		if slot4.gameObject.activeSelf and slot4 ~= slot0_1.shipInfo then
			slot1_1[#slot1_1 + 1] = slot4

			setActive(slot4, false)
		end

		slot3 = slot3 + 1
	end

	slot4 = slot0_1.shipDetailView

	slot4:Hide()
	setActive(slot0_1.blurPanel, false)
	setActive(pg.playerResUI._go, false)

	slot1_1[#slot1_1 + 1] = slot0_1.chat

	openPortrait()
	setActive(slot0_1.common, false)

	slot0_1.mainMask.enabled = false
	slot4 = slot0_1.mainMask

	slot4:PerformClipping()

	slot4 = slot0_1.nowPainting
	slot5_1 = slot4.anchoredPosition.x
	slot6_1 = slot4.anchoredPosition.y
	slot9_1 = slot0_1._tf.rect.width / UnityEngine.Screen.width
	slot10_1 = slot0_1._tf.rect.height / UnityEngine.Screen.height
	slot11_1 = slot4.rect.width / 2
	slot12_1 = slot4.rect.height / 2
	slot13_1, slot14_1 = nil
	slot15_1 = GetOrAddComponent(slot0_1.background, "PinchZoom")
	slot16_1 = GetOrAddComponent(slot0_1.background, "EventTriggerListener")
	slot17_1 = true
	slot18_1 = false

	slot16_1:AddPointDownFunc(function (slot0)
		if Input.touchCount == 1 or IsUnityEditor then
			slot18_1 = true
			slot17_1 = true
		elseif Input.touchCount >= 2 then
			slot17_1 = false
			slot18_1 = false
		end
	end)
	slot16_1:AddPointUpFunc(function (slot0)
		if Input.touchCount <= 2 then
			slot17_1 = true
		end
	end)
	slot16_1:AddBeginDragFunc(function (slot0, slot1)
		slot18_1 = false
		slot13_1 = slot1.position.x * slot9_1 - slot11_1 - tf(slot0_1.nowPainting).localPosition.x
		slot14_1 = slot1.position.y * slot10_1 - slot12_1 - tf(slot0_1.nowPainting).localPosition.y
	end)
	slot16_1:AddDragFunc(function (slot0, slot1)
		local slot2
		if slot15_1.processing then
			return
		end

		if slot17_1 then
			slot2 = tf(slot0_1.nowPainting).localPosition
			tf(slot0_1.nowPainting).localPosition = Vector3(slot1.position.x * slot9_1 - slot11_1 - slot13_1, slot1.position.y * slot10_1 - slot12_1 - slot14_1, -22)
		end
	end)
	onButton(slot0_1, slot0_1.background, function ()
		slot0_1:hidePaintView()
	end, SFX_CANCEL)

	slot0_0.hidePaintView = function(slot0, slot1)
		local slot5, slot6
		if not slot1 and not slot18_1 then
			return
		end

		slot0.character:GetComponent("Image").enabled = true
		Input.multiTouchEnabled = false

		setActive(slot0.common, true)

		slot5 = nil
		slot6 = slot2_0 * 2

		SwitchPanel(slot0.shipInfo, -460, slot5, slot6)

		slot16_1.enabled = false
		slot15_1.enabled = false
		slot0.character.localScale = Vector3.one

		slot0.shipDetailView:Show()
		setActive(slot0.blurPanel, true)
		setActive(pg.playerResUI._go, true)

		for slot5, slot6 in ipairs(slot1_1) do
			setActive(slot6, true)
		end

		closePortrait()

		slot0.nowPainting.localScale = Vector3(1, 1, 1)

		setAnchoredPosition(slot0.nowPainting, {
			x = slot5_1,
			y = slot6_1
		})

		slot0.background:GetComponent("Button").enabled = false
		slot0.nowPainting:GetComponent("CanvasGroup").blocksRaycasts = true
		slot0.mainMask.enabled = true

		slot0.mainMask:PerformClipping()

		slot0.inPaintingView = false
	end

	slot19 = SwitchPanel(slot0_1.shipInfo, slot1_0, nil, slot2_0 * 2)

	slot19:setOnComplete(System.Action(function ()
		slot15_1.enabled = true
		slot16_1.enabled = true
		slot0_1.background:GetComponent("Button").enabled = true
		slot0_1.nowPainting:GetComponent("CanvasGroup").blocksRaycasts = false
	end))
end

slot0_0.onBackPressed = function(slot0)
	if slot0.inUpgradeAnim then
		return
	end

	if slot0.awakenPlay then
		return
	end

	if slot0.shipChangeNameView.isOpenRenamePanel then
		slot0.shipChangeNameView:ActionInvoke("DisplayRenamePanel", false)

		return
	end

	if slot0.shipCustomMsgBox.isShowCustomMsgBox then
		slot0.shipCustomMsgBox:ActionInvoke("hideCustomMsgBox")

		return
	end

	if slot0.shipHuntingRangeView.onSelected then
		slot0.shipHuntingRangeView:ActionInvoke("HideHuntingRange")

		return
	end

	if slot0.inPaintingView then
		slot0:hidePaintView(true)

		return
	end

	if slot0.expItemUsagePage and slot0.expItemUsagePage:GetLoaded() and slot0.expItemUsagePage:isShowing() then
		slot0.expItemUsagePage:Hide()

		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0.common:Find("top/back_btn"))
end

slot0_0.willExit = function(slot0)
	local slot5
	Input.multiTouchEnabled = true

	slot0:UnOverlayPanel(slot0.chat, slot0.character)
	slot0:blurPage(ShipViewConst.currentPage)
	setActive(slot0.background, false)
	slot0.intensifyToggle:GetComponent("Toggle").onValueChanged:RemoveAllListeners()
	slot0.upgradeToggle:GetComponent("Toggle").onValueChanged:RemoveAllListeners()
	LeanTween.cancel(slot0.chat.gameObject)

	if slot0.paintingCode then
		for slot4 = 1, #slot0.tablePainting do
			slot5 = go(slot0.tablePainting[slot4])

			if LeanTween.isTweening(slot5) then
				LeanTween.cancel(go(slot5))
			end
		end

		slot0._loader:RemoveInst(slot0.nowPainting)
	end

	slot0.shipDetailView:Destroy()
	slot0.shipFashionView:Destroy()
	slot0.shipEquipView:Destroy()
	slot0.shipHuntingRangeView:Destroy()
	slot0.shipCustomMsgBox:Destroy()
	slot0.shipChangeNameView:Destroy()
	clearImageSprite(slot0.background)

	if slot0.energyTimer then
		slot0.energyTimer:Stop()

		slot0.energyTimer = nil
	end

	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end

	slot0:StopPreVoice()
	cameraPaintViewAdjust(false)

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)

	slot0.shareData = nil
end

slot0_0.RefreshShipExpItemUsagePage = function(slot0)
	if slot0.expItemUsagePage and slot0.expItemUsagePage:GetLoaded() and slot0.expItemUsagePage:isShowing() then
		slot0.expItemUsagePage:Flush(slot0.shipVO)
	end
end

slot0_0.OnWillLogout = function(slot0)
	if slot0.inPaintingView then
		slot0:hidePaintView(true)
	end
end

slot0_0.checkPaintingRes = function(slot0, slot1)
	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = PaintingGroupConst.GetPaintingNameListByShipVO(slot0.shipVO),
		finishFunc = slot1
	})
end

return slot0_0
