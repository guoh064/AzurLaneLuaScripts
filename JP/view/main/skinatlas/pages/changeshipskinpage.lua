local slot0_0
slot0_0 = class("ChangeShipSkinPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ChangeShipSkinPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.cancelBtn = slot0._tf:Find("window/cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("window/exchange_btn")
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.shipContent = slot0._tf:Find("window/sliders/scroll_rect/content")
	slot0.shipCardTpl = slot0.shipContent:GetChild(0)
	slot0.flagShipToggle = slot0._tf:Find("window/flag_bg/flag_ship")
	slot0.flagRandomToggle = slot0._tf:Find("window/flag_bg/flag_random")

	setText(slot0._tf:Find("window/top/title_list/infomation/title"), i18n("chang_ship_skin_window_title"))
	setText(slot0._tf:Find("window/sliders/please/Text"), i18n("choose_ship_to_wear_this_skin"))
	setText(slot0._tf:Find("window/exchange_btn/Image"), i18n("change"))
	setText(slot0._tf:Find("window/cancel_btn/Image"), i18n("word_cancel"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:OnConfirm()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg0"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.flagShipToggle, function (slot0)
		slot0_1.flagShipMark = slot0
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.flagRandomToggle, function (slot0)
		slot0_1.flagRandomMark = slot0
	end, SFX_PANEL)
end

slot0_0.OnConfirm = function(slot0_1)
	local slot1, slot6, slot7
	if not slot0_1.selectIds or #slot0_1.selectIds <= 0 then
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("new_skin_no_choose"),
			onYes = function ()
				slot0_1:Hide()
			end
		})

		return
	end

	for slot4, slot5 in ipairs(slot0_1.selectIds) do
		slot6, slot7 = ShipPhantom.UnpackMark(slot5)

		pg.m02:sendNotification(GAME.SET_SHIP_SKIN, {
			shipId = slot6,
			phantomId = slot7,
			skinId = slot0_1.skin.id
		})
	end

	slot0_1:SetFlagRandomMark(slot0_1.flagRandomMark)

	if slot0_1.flagRandomMark then
		pg.m02:sendNotification(GAME.CHANGE_RANDOM_SHIPS, {
			addList = underscore.to_array(slot0_1.selectIds),
			deleteList = {}
		})
	end

	slot0_1:SetFlagShipMark(slot0_1.flagShipMark)

	if slot0_1.flagShipMark then
		slot0_1:ShowAdmiral()
	else
		slot0_1:Hide()
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	setActive(slot0._tf:Find("window"), true)
	setActive(slot0._tf:Find("select_skin"), false)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.selectIds = {}
	slot0.skin = slot1
	slot0.ships = slot0:GetShips(slot1)

	triggerToggle(slot0.flagShipToggle, slot0:GetFlagShipMark())
	triggerToggle(slot0.flagRandomToggle, slot0:GetFlagRandomMark())
	slot0:FlushShips()
end

slot0_0.ShowAdmiral = function(slot0_1)
	local slot1, slot2, slot5, slot3_1, slot4_1
	setActive(slot0_1._tf:Find("window"), false)
	setActive(slot0_1._tf:Find("select_skin"), true)

	slot1 = slot0_1._tf:Find("select_skin")

	onButton(slot0_1, slot1:Find("btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.selectIndex = 1

	onButton(slot0_1, slot1:Find("exchange_btn"), function ()
		local slot1
		slot1 = getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()
		slot1[slot0_1.selectIndex] = slot0_1.selectIds[1]

		pg.m02:sendNotification(GAME.CHANGE_PLAYER_ICON, {
			skinPage = true,
			after = slot1
		})
		slot0_1:Hide()
	end, SFX_CONFIRM)

	slot0_1.paintingInfo = {}
	slot2, slot3_1 = PlayerVitaeShipsPage.GetSlotMaxCnt()
	slot4_1 = getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()
	slot5 = slot1:Find("frame/style_scroll/view_port")

	UIItemList.StaticAlign(slot5, slot5:GetChild(0), slot2, function (slot0, slot1_2, slot2)
		local slot3, slot4, slot5
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.selectIndex = slot1_2
				end
			end, SFX_PANEL)

			slot3 = slot4_1[slot1_2] and getProxy(BayProxy):GetShipPhantom(slot4_1[slot1_2])
			slot3 = slot3 or nil

			setActive(slot2:Find("Style_card"), slot3)
			setActive(slot2:Find("empty"), not slot3)

			if slot3 then
				slot4 = slot3:getSkinId()
				slot5 = pg.ship_skin_template[slot4]
				slot0_1.paintingInfo[slot1_2] = {
					paintingName = slot5.painting or "unknown",
					painting = slot2:Find("Style_card/bg/mask/painting"),
					skinID = slot4
				}

				slot0_1:loadPainting(slot0_1.paintingInfo[slot1_2])
				changeToScrollText(slot2:Find("Style_card/bg/desc/name_bar/name"), slot5.name)
				setToggleEnabled(slot2, true)
			else
				slot4 = slot3_1 < slot1_2

				setActive(slot2:Find("empty/add"), not slot4)
				setActive(slot2:Find("empty/lock"), slot4)
				setText(slot2:Find("empty/lock/Text"), i18n("secretary_unlock" .. slot1_2))
				setToggleEnabled(slot2, not slot4)
			end

			triggerToggle(slot2, slot1_2 == slot0_1.selectIndex)
		end
	end)
	setText(slot0_1._tf:Find("select_skin/title/Text"), i18n("choose_secretary_change_title"))
	setText(slot0_1._tf:Find("select_skin/please"), i18n("choose_secretary_change_to_this_ship"))
	setText(slot0_1._tf:Find("select_skin/exchange_btn/Image"), i18n("change"))
end

slot0_0.GetFlagShipMark = function(slot0)
	if slot0.isNew then
		return getProxy(SettingsProxy):GetSetFlagShip()
	else
		return getProxy(SettingsProxy):GetSetFlagShipForSkinAtlas()
	end
end

slot0_0.SetFlagShipMark = function(slot0, slot1)
	if slot0.isNew then
		getProxy(SettingsProxy):SetFlagShip(slot1)
	else
		getProxy(SettingsProxy):SetFlagShipForSkinAtlas(slot1)
	end
end

slot0_0.GetFlagRandomMark = function(slot0)
	return getProxy(SettingsProxy):GetFlagRandom()
end

slot0_0.SetFlagRandomMark = function(slot0, slot1)
	getProxy(SettingsProxy):SetFlagRandom(slot1)
end

slot0_0.GetShips = function(slot0, slot1)
	slot2 = getProxy(BayProxy)
	slot2 = slot2:CanUseShareSkinPhantoms(slot1.id)

	table.sort(slot2, CompareFuncs({
		function (slot0)
			return -slot0.level
		end,
		function (slot0)
			return -slot0:getStar()
		end,
		function (slot0)
			return slot0.inFleet and 0 or 1
		end,
		function (slot0)
			return slot0.createTime
		end,
		function (slot0)
			return slot0.phantomId
		end
	}))

	return slot2
end

slot0_0.FlushShips = function(slot0_1)
	UIItemList.StaticAlign(slot0_1.shipContent, slot0_1.shipCardTpl, #slot0_1.ships, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.ships[slot1]
			slot4_2 = ShipDetailCard.New(slot2.gameObject)

			slot4_2:update(slot3_2, slot0_1.skin.id)
			setActive(slot4_2.maskStatusOb, slot3_2:getSkinId() == slot0_1.skin.id)
			setText(slot4_2.maskStatusOb:Find("Text"), "-  " .. i18n("shop_skin_already_inuse") .. "  -")
			setActive(slot2:Find("phantom_mark"), slot3_2.phantomId > 0)
			onToggle(slot0_1, slot4_2.tr, function (slot0)
				if slot3_2:getSkinId() == slot0_1.skin.id then
					return
				end

				slot4_2:updateSelected(slot0)

				if slot0 then
					table.insert(slot0_1.selectIds, slot4_2.shipVO:GetSelectMark())
				else
					table.removebyvalue(slot0_1.selectIds, slot4_2.shipVO:GetSelectMark())
				end
			end, SFX_PANEL)
		end
	end)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	slot0.selectIds = {}

	existCall(slot0.hideCallback)
end

slot0_0.loadPainting = function(slot0, slot1)
	slot2 = checkABExist("painting/" .. slot1.paintingName .. "_n")

	setPaintingPrefabAsync(slot1.painting, slot1.paintingName, "pifu", nil, {
		rotateZ = 0,
		skinID = slot1.skinID
	})
end

slot0_0.clearPainting = function(slot0, slot1)
	if slot1.paintingName then
		retPaintingPrefab(slot1.painting, slot1.paintingName)

		slot1.paintingName = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	if slot0.paintingInfo then
		for slot4, slot5 in pairs(slot0.paintingInfo) do
			slot0:clearPainting(slot5)
		end
	end

	slot0.shipCards = nil
	slot0.selectIds = nil
end

return slot0_0
