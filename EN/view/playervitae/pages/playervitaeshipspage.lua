local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = class("PlayerVitaeShipsPage", import("...base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 1
slot5_0 = 2
slot0_0.RANDOM_FLAG_SHIP_PAGE = slot5_0
slot0_0.EDUCATE_CHAR_SLOT_ID = 6
slot0_0.CG_CHAR_SLOT_ID = 7
slot0_0.ON_BEGIN_DRAG_CARD = "PlayerVitaeShipsPage:ON_BEGIN_DRAG_CARD"
slot0_0.ON_DRAGING_CARD = "PlayerVitaeShipsPage:ON_DRAGING_CARD"
slot0_0.ON_DRAG_END_CARD = "PlayerVitaeShipsPage:ON_DRAG_END_CARD"

slot0_0.GetSlotIndexList = function()
	local slot0, slot1, slot2
	slot0, slot1 = slot0_0.GetSlotMaxCnt()
	slot2 = {}

	for slot6 = 1, slot1 do
		table.insert(slot2, slot6)
	end

	if NewEducateHelper.GetEducateCharSlotMaxCnt() > 0 then
		table.insert(slot2, slot0_0.EDUCATE_CHAR_SLOT_ID)
	end

	if NewEducateHelper.GetCGCharSlotMaxCnt() > 0 then
		table.insert(slot2, slot0_0.CG_CHAR_SLOT_ID)
	end

	return slot2
end

slot0_0.GetAllUnlockSlotCnt = function()
	local slot0, slot1
	slot0, slot1 = slot0_0.GetSlotMaxCnt()

	return slot1 + NewEducateHelper.GetEducateCharSlotMaxCnt() + NewEducateHelper.GetCGCharSlotMaxCnt()
end

slot0_0.GetSlotMaxCnt = function()
	slot0 = pg.gameset.secretary_group_unlock.description
	slot1 = slot0[#slot0][2]
	slot2 = 1

	for slot6, slot7 in ipairs(slot0) do
		if getProxy(ChapterProxy):isClear(slot7[1]) then
			slot2 = slot7[2]
		end
	end

	return slot1, slot2
end

slot0_0.getUIName = function(slot0)
	return "PlayerVitaeShipsPage"
end

slot0_0.getResource = function(slot0)
	local slot2, slot5, slot7, slot8, slot3_1, slot4_1, slot6_1
	slot2 = {
		"ui/proposeShipCard"
	}
	slot3_1 = slot0_0.super.getResource(slot0)
	slot4_1 = slot0.contextData.showTrans

	slot5 = function(slot0)
		local slot1, slot2, slot10
		slot1 = getProxy(BayProxy):GetShipPhantom(slot0)
		slot2 = getProxy(ShipSkinProxy):GetAllSkinForShip(slot1)

		table.insertto(slot2, _.map(getProxy(ShipSkinProxy):GetShareSkinsForShip(slot1), function (slot0)
			return pg.ship_skin_template[slot0.id]
		end))

		for slot8, slot9 in ipairs(slot2) do
			slot10 = slot9 and slot9.painting
			slot10 = slot10 or "unknown"

			if slot10 ~= "unknown" then
				table.insertto(slot3_1, ResPathSupport.GetPaintingListByPaintingName(slot10))
			end
		end
	end

	slot6_1 = function(slot0)
		local slot2, slot3
		if not slot0 then
			return
		end

		table.insert(slot3_1, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot0:rarity2bgPrint(slot4_1)))

		slot2, slot3 = slot0:GetFrameAndEffect(true)

		if noEmptyStr(slot3) then
			table.insert(slot3_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot3))
		end
	end

	slot7 = function(slot0)
		slot6_1(getProxy(BayProxy):GetShipPhantom(slot0))
	end

	for slot11, slot12 in ipairs(getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()) do
		slot7(slot12)
		slot5(slot12)
	end

	for slot11, slot12 in ipairs(getProxy(SettingsProxy):GetRandomFlagShipList()) do
		slot7(slot12)
		slot5(slot12)
	end

	slot8 = getProxy(PlayerProxy):getRawData()

	if slot8:ExistEducateChar() then
		table.insert(slot3_1, "painting/" .. VirtualEducateCharShip.New(slot8:GetEducateCharacter()):getPainting())
	end

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot3_1, slot2))
end

slot0_0.UpdateCard = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0.cards[slot1_0]) do
		if isActive(slot7._tf) and slot7.displayShip and slot7.displayShip:GetShipPhantomMark() == slot1 then
			slot7:Refresh()

			break
		end
	end
end

slot0_0.UpdateCardPaintingTag = function(slot0)
	for slot5, slot6 in ipairs(slot0.cards[slot1_0]) do
		slot6:updatePaintingTag()
	end
end

slot0_0.RefreshShips = function(slot0)
	slot0:Update()
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.cardContainer = slot0_1._tf:Find("frame")
	slot0_1.shipTpl = slot0_1._tf:Find("frame/shipCard")
	slot0_1.emptyTpl = slot0_1._tf:Find("frame/addCard")
	slot0_1.lockTpl = slot0_1._tf:Find("frame/lockCard")
	slot0_1.helpBtn = slot0_1._tf:Find("help_btn")
	slot0_1.settingBtn = slot0_1._tf:Find("setting_btn")
	slot0_1.settingBtnSlider = slot0_1.settingBtn:Find("toggle/on")
	slot0_1.randomBtn = slot0_1._tf:Find("ran_setting_btn")
	slot0_1.randomBtnSlider = slot0_1.randomBtn:Find("toggle/on")
	slot0_1.settingSeceneBtn = slot0_1._tf:Find("setting_scene_btn")
	slot0_1.nativeBtn = slot0_1._tf:Find("native_setting_btn")
	slot0_1.nativeBtnOn = slot0_1.nativeBtn:Find("on")
	slot0_1.nativeBtnOff = slot0_1.nativeBtn:Find("off")
	slot0_1.getMailBtn = slot0_1._tf:Find("get_mail")
	slot0_1.educateCharTr = slot0_1._tf:Find("educate_char")

	setActive(slot0_1._tf:Find("educate_char/shipCard/settings/panel"), false)

	slot0_1.educateCharSettingList = UIItemList.New(slot0_1._tf:Find("educate_char/shipCard/settings/panel"), slot0_1._tf:Find("educate_char/shipCard/settings/panel/tpl"))
	slot0_1.educateCharSettingBtn = slot0_1._tf:Find("educate_char/shipCard/settings/tpl")
	slot0_1.educateCharTrTip = slot0_1.educateCharTr:Find("tip")
	slot0_1.cgCharTr = slot0_1._tf:Find("cg_char")

	setActive(slot0_1._tf:Find("cg_char/shipCard/settings/panel"), false)

	slot0_1.cgCharSettingList = UIItemList.New(slot0_1._tf:Find("cg_char/shipCard/settings/panel"), slot0_1._tf:Find("cg_char/shipCard/settings/panel/tpl"))
	slot0_1.cgCharSettingBtn = slot0_1._tf:Find("cg_char/shipCard/settings/tpl")

	setText(findTF(slot0_1.cgCharTr, "addCard/desc/Text"), i18n("cg_skin_title"))

	if LOCK_EDUCATE_SYSTEM then
		setActive(slot0_1.educateCharTr, false)
		setAnchoredPosition(slot0_1.cardContainer, {
			x = 0
		})
		setAnchoredPosition(slot0_1._tf:Find("flagship"), {
			x = -720
		})
		setAnchoredPosition(slot0_1._tf:Find("zs"), {
			x = 763
		})
		setAnchoredPosition(slot0_1._tf:Find("line"), {
			x = 740
		})
	end

	slot0_1.educateCharCards = {
		[slot1_0] = PlayerVitaeEducateShipCard.New(slot0_1._tf:Find("educate_char/shipCard"), slot0_1.event),
		[slot2_0] = PlayerVitaeEducateAddCard.New(slot0_1._tf:Find("educate_char/addCard"), slot0_1.event),
		[slot3_0] = PlayerVitaeEducateLockCard.New(slot0_1._tf:Find("educate_char/lockCard"), slot0_1.event)
	}
	slot0_1.cgCharCards = {
		[slot1_0] = PlayerVitaeCgShipCard.New(slot0_1._tf:Find("cg_char/shipCard"), slot0_1.event),
		[slot2_0] = PlayerVitaeCgAddCard.New(slot0_1._tf:Find("cg_char/addCard"), slot0_1.event)
	}
	slot0_1.tip = slot0_1._tf:Find("tip"):GetComponent(typeof(Text))
	slot0_1.flagShipMark = slot0_1._tf:Find("flagship")

	slot0_1:bind(slot0_0.ON_BEGIN_DRAG_CARD, function (slot0, slot1)
		slot0_1:OnBeginDragCard(slot1)
	end)
	slot0_1:bind(slot0_0.ON_DRAGING_CARD, function (slot0, slot1)
		slot0_1:OnDragingCard(slot1)
	end)
	slot0_1:bind(slot0_0.ON_DRAG_END_CARD, function (slot0)
		slot0_1:OnEndDragCard()
	end)
	setText(slot0_1.nativeBtnOn:Find("Text"), i18n("random_ship_before"))
	setText(slot0_1.nativeBtnOff:Find("Text"), i18n("random_ship_now"))
	setText(slot0_1.settingBtn:Find("Text"), i18n("player_vitae_skin_setting"))
	setText(slot0_1.randomBtn:Find("Text"), i18n("random_ship_label"))
	setText(slot0_1.settingSeceneBtn:Find("Text"), i18n("playervtae_setting_btn_label"))
	setText(slot0_1.getMailBtn:Find("Text"), i18n("spring_present_tips_btn"))
	setText(slot0_1.getMailBtn:Find("time"), i18n("spring_present_tips_time"))

	slot0_1.cardContainerCG = GetOrAddComponent(slot0_1.cardContainer, typeof(CanvasGroup))
end

slot0_0.OnBeginDragCard = function(slot0, slot1)
	slot0.dragIndex = slot1
	slot0.displayCards = {}
	slot0.displayPos = {}

	for slot6, slot7 in ipairs(slot0.cards[slot1_0]) do
		if isActive(slot7._tf) then
			slot0.displayCards[slot6] = slot7
			slot0.displayPos[slot6] = slot7._tf.localPosition
		end
	end

	for slot6, slot7 in pairs(slot0.displayCards) do
		if slot6 ~= slot1 then
			slot7:DisableDrag()
		end
	end
end

slot0_0.OnDragingCard = function(slot0, slot1)
	slot3 = slot0.displayCards[slot0.dragIndex + 1]

	if slot0.displayCards[slot0.dragIndex - 1] and slot0:ShouldSwap(slot1, slot0.dragIndex - 1) then
		slot0:Swap(slot0.dragIndex, slot0.dragIndex - 1)
	elseif slot3 and slot0:ShouldSwap(slot1, slot0.dragIndex + 1) then
		slot0:Swap(slot0.dragIndex, slot0.dragIndex + 1)
	end
end

slot0_0.Swap = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8
	slot3 = slot0.displayCards[slot1]
	slot5 = slot0.displayCards[slot2]
	slot5._tf.localPosition = slot0.displayPos[slot1]
	slot8 = slot0.displayCards[slot2]
	slot0.displayCards[slot2] = slot0.displayCards[slot1]
	slot0.displayCards[slot1] = slot8
	slot0.dragIndex = slot2
	slot3.slotIndex = slot2
	slot5.slotIndex = slot1
	slot6 = slot5.typeIndex
	slot5.typeIndex = slot3.typeIndex
	slot3.typeIndex = slot6
	slot6 = slot0.cards[slot1_0]
	slot7 = slot6[slot2]
	slot6[slot2] = slot6[slot1]
	slot6[slot1] = slot7
end

slot0_0.ShouldSwap = function(slot0, slot1, slot2)
	return math.abs(slot0.displayPos[slot2].x - slot1.x) <= 130
end

slot0_0.OnEndDragCard = function(slot0_1)
	local slot3, slot5, slot6
	slot0_1.displayCards[slot0_1.dragIndex]._tf.localPosition = slot0_1.displayPos[slot0_1.dragIndex]
	slot3 = {}
	slot5 = getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()
	slot6 = false

	for slot10, slot11 in pairs(slot0_1.displayCards) do
		slot11:EnableDrag()
		table.insert(slot3, slot11.displayShip:GetShipPhantomMark())

		if not slot6 and slot5[#slot3] ~= slot3[#slot3] then
			slot6 = true
		end
	end

	slot0_1.dragIndex = nil
	slot0_1.displayCards = nil
	slot0_1.displayPos = nil
	slot0_1.cardContainerCG.blocksRaycasts = false

	if slot6 then
		slot0_1:emit(PlayerVitaeMediator.CHANGE_PAINTS, slot3, function ()
			Timer.New(function ()
				if slot0_1.cardContainerCG then
					slot0_1.cardContainerCG.blocksRaycasts = true
				end
			end, 0.3, 1):Start()
		end)
	else
		slot0_1.cardContainerCG.blocksRaycasts = true
	end
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("secretary_help")
		})
	end, SFX_PANEL)

	slot1_1 = false

	slot2_1 = function()
		setAnchoredPosition(slot0_1.settingBtnSlider, {
			x = ({
				68,
				-68
			})[slot1_1 and 1 or 2]
		})
	end

	onButton(slot0_1, slot0_1.settingBtn, function ()
		slot1_1 = not slot1_1

		slot0_1:EditCards(slot1_1)
		slot2_1()
	end, SFX_PANEL)
	slot2_1()

	slot3_1 = getProxy(SettingsProxy)
	slot0_1.randomFlag = slot3_1:IsOpenRandomFlagShip()
	slot0_1.nativeFlag = false

	slot4_1 = function()
		setAnchoredPosition(slot0_1.randomBtnSlider, {
			x = ({
				68,
				-68
			})[slot0_1.randomFlag and 1 or 2]
		})
		setActive(slot0_1.nativeBtn, slot0_1.randomFlag)
		setActive(slot0_1.flagShipMark, not slot0_1.randomFlag or slot0_1.nativeFlag)

		if slot0_1.randomFlag and slot1_1 then
			triggerButton(slot0_1.settingBtn)
		end
	end

	slot5_1 = function()
		setActive(slot0_1.nativeBtnOn, slot0_1.nativeFlag)
		setActive(slot0_1.nativeBtnOff, not slot0_1.nativeFlag)
		setActive(slot0_1.flagShipMark, not slot0_1.randomFlag or slot0_1.nativeFlag)

		if slot1_1 then
			triggerButton(slot0_1.settingBtn)
		end
	end

	onButton(slot0_1, slot0_1.randomBtn, function ()
		local slot0, slot1, slot2
		slot0_1.randomFlag = not slot0_1.randomFlag

		if slot0_1.randomFlag then
			slot0 = MainRandomFlagShipSequence.New():Random()

			if not slot0 or #slot0 <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_off_0"))

				slot0_1.randomFlag = not slot0_1.randomFlag

				return
			end

			slot3_1:UpdateRandomFlagShipList(slot0)
		else
			slot3_1:UpdateRandomFlagShipList({})

			slot0_1.nativeFlag = false

			slot5_1()
		end

		slot0 = slot0_1
		slot1 = slot0
		slot0 = slot0.SwitchToPage
		slot2 = slot0_1.randomFlag and slot5_0

		slot0(slot1, slot2 or slot4_0)
		slot4_1()
		pg.TipsMgr.GetInstance():ShowTips(slot0_1.randomFlag and i18n("random_ship_on") or i18n("random_ship_off"))
		slot0_1:emit(PlayerVitaeMediator.ON_SWITCH_RANDOM_FLAG_SHIP_BTN, slot0_1.randomFlag)
	end, SFX_PANEL)
	slot4_1()
	onButton(slot0_1, slot0_1.nativeBtn, function ()
		local slot0, slot1, slot2
		slot0_1.nativeFlag = not slot0_1.nativeFlag

		slot5_1()

		slot0 = slot0_1
		slot1 = slot0
		slot0 = slot0.SwitchToPage
		slot2 = slot0_1.nativeFlag and slot4_0

		slot0(slot1, slot2 or slot5_0)
	end, SFX_PANEL)
	slot5_1()
	onButton(slot0_1, slot0_1.getMailBtn, function ()
		local slot0
		if slot0_1.randomFlag then
			pg.TipsMgr.GetInstance():ShowTips(i18n("spring_present_tips0"))

			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("spring_present_tips1"),
			onYes = function ()
				local slot0
				slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL)

				if not slot0 then
					setActive(slot0_1.getMailBtn, false)
					pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

					return
				end

				slot0_1:emit(PlayerVitaeMediator.ON_GET_LOVE_LETTER_MAIL, slot0.id)
			end
		})
	end)
	slot0_1:UpdateGetMailBtn()
	onButton(slot0_1, slot0_1.educateCharSettingBtn, function ()
		setActive(slot0_1.educateCharSettingList.container, not isActive(slot0_1.educateCharSettingList.container))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cgCharSettingBtn, function ()
		setActive(slot0_1.cgCharSettingList.container, not isActive(slot0_1.cgCharSettingList.container))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.settingSeceneBtn, function ()
		slot0_1.contextData.showSelectCharacters = true

		slot0_1:emit(PlayerVitaeMediator.GO_SCENE, SCENE.SETTINGS, {
			page = NewSettingsScene.PAGE_OPTION,
			scroll = SettingsRandomFlagShipAndSkinPanel
		})
	end, SFX_PANEL)

	slot0_1.cards = {
		{},
		{},
		{}
	}

	table.insert(slot0_1.cards[slot1_0], PlayerVitaeShipCard.New(slot0_1.shipTpl, slot0_1.event))
	table.insert(slot0_1.cards[slot2_0], PlayerVitaeAddCard.New(slot0_1.emptyTpl, slot0_1.event))
	table.insert(slot0_1.cards[slot3_0], PlayerVitaeLockCard.New(slot0_1.lockTpl, slot0_1.event))
end

slot0_0.UpdateGetMailBtn = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL)

	setActive(slot0.getMailBtn, slot1 and not slot1:isEnd() and slot1:readyToAchieve())
end

slot0_0.Update = function(slot0)
	local slot1, slot2
	slot1 = getProxy(SettingsProxy)
	slot2 = nil

	slot0:SwitchToPage(slot0.randomFlag and slot0.nativeFlag and slot4_0 or slot1:IsOpenRandomFlagShip() and slot5_0 or slot4_0)
	slot0:UpdateEducateChar()
	slot0:UpdateCgChar()
	slot0:UpdateGetMailBtn()
	slot0:Show()
end

slot0_0.UpdateEducateChar = function(slot0)
	slot0:UpdateEducateCharSettings()
	slot0:UpdateEducateSlot()
	slot0:UpdateEducateCharTrTip()
end

slot0_0.UpdateCgChar = function(slot0)
	slot0:UpdateCgCharSettings()
	slot0:UpdateCgSlot()
end

slot0_0.UpdateEducateCharTrTip = function(slot0)
	setActive(slot0.educateCharTrTip, getProxy(SettingsProxy):ShouldEducateCharTip())
end

slot6_0 = function()
	if NewEducateHelper.GetEducateCharSlotMaxCnt() <= 0 then
		return slot3_0
	end

	if getProxy(PlayerProxy):getRawData():ExistEducateChar() then
		return slot1_0
	end

	return slot2_0
end

slot7_0 = function()
	if getProxy(PlayerProxy):getRawData():ExistCgChar() then
		return slot1_0
	end

	return slot2_0
end

slot0_0.UpdateEducateSlot = function(slot0)
	local slot1, slot2, slot8
	slot1 = slot6_0()
	slot2 = nil

	for slot6, slot7 in pairs(slot0.educateCharCards) do
		slot8 = slot6 == slot1

		slot7:ShowOrHide(slot8)

		if slot8 then
			slot2 = slot7
		end
	end

	slot2:Flush()
end

slot0_0.UpdateCgSlot = function(slot0)
	local slot1, slot2, slot8
	slot1 = slot7_0()
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cgCharCards) do
		slot8 = slot6 == slot1

		slot7:ShowOrHide(slot8)

		if slot8 then
			slot2 = slot7
		end
	end

	slot2:Flush()
end

slot0_0.UpdateEducateCharSettings = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = getProxy(SettingsProxy)
	slot2_1 = {
		FlAG_SHIP_DISPLAY_NO_EDUCATECHAR,
		FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR,
		FlAG_SHIP_DISPLAY_ALL
	}

	slot0_1.educateCharSettingList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			setText(slot2:Find("Text"), i18n("flagship_display_mode_" .. slot3_2))
			onButton(slot0_1, slot2, function ()
				slot1_1:SetFlagShipDisplayMode(slot3_2)
				slot0_1:UpdateDisplayBtn()
				setActive(slot0_1.educateCharSettingList.container, false)
			end, SFX_PANEL)
			setActive(slot2:Find("line"), slot1 + 1 ~= #slot2_1)
		end
	end)
	slot0_1.educateCharSettingList:align(#slot2_1)
	slot0_1:UpdateDisplayBtn()
end

slot0_0.UpdateDisplayBtn = function(slot0)
	local slot3
	slot1 = getProxy(SettingsProxy)
	slot3 = slot1:GetFlagCgShipDisplayMode()

	setText(slot0.educateCharSettingBtn:Find("Text"), i18n("flagship_display_mode_" .. slot1:GetFlagShipDisplayMode()))
	setText(slot0.cgCharSettingBtn:Find("Text"), i18n("flagship_display_mode_cg_" .. slot3))
end

slot0_0.UpdateCgCharSettings = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = getProxy(SettingsProxy)
	slot2_1 = {
		FlAG_SHIP_DISPLAY_NO_CG,
		FlAG_SHIP_DISPLAY_ONLY_CG,
		FlAG_SHIP_DISPLAY_ALL_CG
	}

	slot0_1.cgCharSettingList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			setText(slot2:Find("Text"), i18n("flagship_display_mode_cg_" .. slot3_2))
			onButton(slot0_1, slot2, function ()
				slot1_1:SetFlagCgShipDisplayMode(slot3_2)
				slot0_1:UpdateDisplayBtn()
				setActive(slot0_1.cgCharSettingList.container, false)
			end, SFX_PANEL)
			setActive(slot2:Find("line"), slot1 + 1 ~= #slot2_1)
		end
	end)
	slot0_1.cgCharSettingList:align(#slot2_1)
	slot0_1:UpdateDisplayBtn()
end

slot0_0.SwitchToPage = function(slot0, slot1)
	local slot2
	slot2 = nil

	if slot1 == slot5_0 then
		slot2 = _.select(getProxy(SettingsProxy):GetRandomFlagShipList(), function (slot0)
			return getProxy(BayProxy):GetShipPhantom(slot0) ~= nil
		end)
		slot0.tip.text = i18n("random_ship_tips1")

		slot0:emit(PlayerVitaeScene.ON_PAGE_SWTICH, PlayerVitaeScene.PAGE_RANDOM_SHIPS)
	elseif slot1 == slot4_0 then
		slot2 = getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()
		slot0.tip.text = i18n("random_ship_tips2")

		slot0:emit(PlayerVitaeScene.ON_PAGE_SWTICH, PlayerVitaeScene.PAGE_NATIVE_SHIPS)
	end

	slot0:Flush(slot2, slot1)
	setActive(slot0.tip.gameObject, slot0.randomFlag)
end

slot0_0.Flush = function(slot0, slot1, slot2)
	slot0.max, slot0.unlockCnt = slot0_0.GetSlotMaxCnt()

	slot0:UpdateCards(slot2, slot1, slot0:GetUnlockShipCnt(slot1))
end

slot0_0.UpdateCards = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot5, slot4_1
	slot4_1 = {
		0
	}
	slot5 = {}

	for slot9_1, slot10_1 in ipairs(slot3) do
		table.insert(slot5, function (slot0)
			slot0_1:UpdateTypeCards(slot1_1, slot2_1, slot9_1, slot10_1, slot4_1, slot0)
		end)
	end

	seriesAsync(slot5)
end

slot0_0.UpdateTypeCards = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5_1, slot6)
	local slot7, slot8_1, slot9_1
	slot7 = {}
	slot8_1 = slot0_1.cards[slot3]

	slot9_1 = function(slot0)
		local slot1
		slot1 = slot8_1[slot0]

		if not slot1 then
			slot1 = slot8_1[1]:Clone()
			slot8_1[slot0] = slot1
		end

		slot5_1[1] = slot5_1[1] + 1

		slot1:Enable()
		slot1:Update(slot5_1[1], slot0, slot2_1, slot1_1, slot0_1.nativeFlag)
	end

	for slot13_1 = 1, slot4 do
		table.insert(slot7, function (slot0)
			if slot0_1.exited then
				return
			end

			slot9_1(slot13_1)
			onNextTick(slot0)
		end)
	end

	for slot13 = #slot8_1, slot4 + 1, -1 do
		slot8_1[slot13]:Disable()
	end

	seriesAsync(slot7, slot6)
end

slot0_0.GetUnlockShipCnt = function(slot0, slot1)
	slot2 = 0
	slot3 = 0
	slot4 = 0
	slot3 = #slot1

	return {
		slot3,
		slot0.unlockCnt - slot3,
		slot0.max - slot0.unlockCnt
	}
end

slot0_0.EditCards = function(slot0, slot1)
	for slot6, slot7 in ipairs({
		slot1_0,
		slot2_0
	}) do
		for slot12, slot13 in ipairs(slot0.cards[slot7]) do
			if isActive(slot13._tf) then
				slot13:EditCard(slot1)
			end
		end
	end

	slot0.IsOpenEdit = slot1
end

slot0_0.EditCardsForRandom = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot7, slot8 in ipairs(slot0.cards[slot1_0]) do
		if isActive(slot8._tf) then
			if not slot1 then
				slot2[slot8.slotIndex] = slot8:GetRandomFlagValue()
			end

			slot8:EditCardForRandom(slot1)
		end
	end

	slot0.IsOpenEditForRandom = slot1

	if #slot2 > 0 then
		slot0:SaveRandomSettings(slot2)
	end

	for slot8, slot9 in ipairs(slot0.cards[slot2_0]) do
		if isActive(slot9._tf) then
			slot9:EditCard(slot1)
		end
	end
end

slot0_0.SaveRandomSettings = function(slot0, slot1)
	slot2 = getProxy(PlayerProxy):getRawData()

	for slot6 = 1, slot0.max do
		if not slot1[slot6] then
			slot1[slot6] = slot2:RawGetRandomShipAndSkinValueInpos(slot6)
		end
	end

	slot0:emit(PlayerVitaeMediator.CHANGE_RANDOM_SETTING, slot1)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	Input.multiTouchEnabled = false
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.IsOpenEdit then
		triggerButton(slot0.settingBtn)
	end

	if slot0.IsOpenEditForRandom then
		triggerButton(slot0.randomBtn)
	end

	Input.multiTouchEnabled = true

	slot0:emit(PlayerVitaeScene.ON_PAGE_SWTICH, PlayerVitaeScene.PAGE_DEFAULT)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()

	for slot4, slot5 in pairs(slot0.cards) do
		for slot9, slot10 in pairs(slot5) do
			slot10:Dispose()
		end
	end

	slot0.exited = true
end

return slot0_0
