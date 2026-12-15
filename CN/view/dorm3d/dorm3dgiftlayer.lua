local slot0_0
slot0_0 = class("Dorm3dGiftLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dGiftUI"
end

slot0_0.init = function(slot0_1)
	local slot2, slot5, slot9, slot6_1
	slot5 = function()
		slot0_1:closeView()
	end

	slot6_1 = SFX_CANCEL

	onButton(slot0_1, slot0_1._tf:Find("btn_back"), slot5, slot6_1)

	slot0_1.rtGiftPanel = slot0_1._tf:Find("gift_panel")

	for slot5, slot6_1 in ipairs({
		"all",
		"normal",
		"pro"
	}) do
		slot9 = slot0_1.rtGiftPanel

		onToggle(slot0_1, slot9:Find("content/toggles/" .. slot6_1), function (slot0)
			if slot0 then
				if slot0_1.afterFirst then
					quickPlayAnimation(slot0_1.rtGiftPanel, "anim_dorm3d_giftui_change")
				else
					slot0_1.afterFirst = true
				end

				slot0_1:UpdateSelectToggle(slot6_1)
			end
		end, SFX_PANEL)
	end

	slot2 = slot0_1.rtGiftPanel:Find("content/view/container")
	slot0_1.giftItemList = UIItemList.New(slot2, slot2:Find("tpl"))

	slot0_1.giftItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateGift(slot2, slot0_1.filterGiftIds[slot1])
		end
	end)

	slot0_1.showedGiftRecords = {}

	onScroll(slot0_1, slot2, function (slot0)
		slot0_1:OnGiftListScroll(slot0)
	end)

	slot0_1.btnConfirm = slot0_1.rtGiftPanel:Find("bottom/btn_confirm")

	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:ConfirmGiveGifts()
	end, SFX_CONFIRM)

	slot0_1.rtInfoWindow = slot0_1._tf:Find("info_window")

	onButton(slot0_1, slot0_1.rtInfoWindow:Find("bg"), function ()
		slot0_1:HideInfoWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtInfoWindow:Find("panel/title/btn_close"), function ()
		slot0_1:HideInfoWindow()
	end, SFX_CANCEL)

	slot0_1.rtLackWindow = slot0_1._tf:Find("lack_window")

	onButton(slot0_1, slot0_1.rtLackWindow:Find("bg"), function ()
		slot0_1:HideLackWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtLackWindow:Find("panel/title/btn_close"), function ()
		slot0_1:HideLackWindow()
	end, SFX_CANCEL)
	slot0_1:TempOverlayPanelPB(slot0_1.rtGiftPanel, {
		pbList = {
			slot0_1.rtGiftPanel
		},
		baseCamera = slot0_1.contextData.baseCamera
	})
end

slot0_0.SetApartment = function(slot0, slot1)
	slot0.apartment = slot1
	slot0.giftIds = slot0.apartment:getGiftIds()
	slot0.proxy = getProxy(ApartmentProxy)
end

slot0_0.didEnter = function(slot0)
	triggerToggle(slot0.rtGiftPanel:Find("content/toggles/all"), true)
	slot0:UpdateConfirmBtn()
end

slot0_0.UpdateSelectToggle = function(slot0, slot1)
	if slot0.toggleState == slot1 then
		return
	end

	slot0.toggleState = slot1

	slot0:UpdateFilterGiftIds()
	slot0.giftItemList:align(#slot0.filterGiftIds)
end

slot0_0.UpdateFilterGiftIds = function(slot0_1)
	slot0_1.filterGiftIds = underscore.filter(slot0_1.giftIds, function (slot0)
		local slot1
		slot1 = pg.dorm3d_gift[slot0]

		if slot1.hide_if_not_owned == 1 and slot0_1.proxy:getGiftCount(slot0) <= 0 then
			return false
		end

		return slot0_1.toggleState == "all" or slot0_1.toggleState == "normal" == (slot1.ship_group_id == 0)
	end)

	table.sort(slot0_1.filterGiftIds, CompareFuncs({
		function (slot0)
			return (slot0_1.proxy:getGiftCount(slot0) > 0 and -1 or 1) * (pg.dorm3d_gift[slot0].ship_group_id == 0 and 1 or 2)
		end,
		function (slot0)
			return Dorm3dGift.IsSingleGiveGift(slot0) and slot0_1.proxy:isGiveGiftDone(slot0) and 1 or 0
		end,
		function (slot0)
			return slot0
		end
	}))

	if slot0_1.selectGiftId and not table.indexof(slot0_1.filterGiftIds, slot0_1.selectGiftId) then
		slot0_1.selectGiftId = nil
		slot0_1.selectGiftCount = nil

		slot0_1:UpdateConfirmBtn()
	end
end

slot0_0.UpdateGift = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot6, slot7, slot10, slot13, slot19, slot4_1, slot5_1, slot9_1, slot11_1, slot12_1_1
	slot1_1.name = slot2_1
	slot4_1 = slot1_1:Find("base")
	slot5_1 = Drop.New({
		type = DROP_TYPE_DORM3D_GIFT,
		id = slot2_1,
		count = slot0_1.proxy:getGiftCount(slot2_1)
	})

	updateCustomDrop(slot4_1:Find("Dorm3dIconTpl"), slot5_1)
	setText(slot4_1:Find("info/name"), slot5_1:getName())

	slot6 = slot5_1:getConfig("ship_group_id") ~= 0

	setActive(slot4_1:Find("mark"), slot6)
	setActive(slot4_1:Find("bg/normal"), not slot6)
	setActive(slot4_1:Find("bg/pro"), slot6)
	setText(slot4_1:Find("info/Text"), i18n("dorm3d_gift_owner_num") .. string.format("%d", slot5_1.count))
	setActive(slot4_1:Find("info/overtime"), Dorm3dGift.IsExpireSoon(slot2_1))

	slot7 = slot4_1:Find("info/effect")

	setActive(slot7:Find("favor"), true)
	setText(slot7:Find("favor/number"), "+" .. pg.dorm3d_favor_trigger[slot5_1.cfg.favor_trigger_id].num)
	setActive(slot7:Find("story"), pg.dorm3d_gift[slot2_1].unlock_dialogue_id ~= 0)
	onButton(slot0_1, slot4_1:Find("info/btn_info"), function ()
		slot0_1:OpenLackWindow(slot5_1)
	end, SFX_PANEL)

	slot9_1 = Dorm3dGift.New({
		configId = slot2_1
	})
	slot10 = Dorm3dGift.IsSingleGiveGift(slot2_1)
	slot10 = slot10 and slot0_1.proxy:isGiveGiftDone(slot2_1)
	slot11_1 = slot9_1:GetShopID()

	setActive(slot4_1:Find("info/lack"), slot11_1 ~= 0)

	if slot11_1 ~= 0 then
		local slot12_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
		slot12_1 = CommonCommodity.New({
			id = slot11_1
		}, Goods.TYPE_SHOPSTREET)
		slot13, slot14_1, slot15_1 = slot12_1:GetPrice()
		slot16_1 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot12_1:GetResType(),
			count = slot13
		})
		slot19 = slot4_1

		setActive(slot4_1.Find(slot19, "info/lack/tip"), slot6 and not slot10 and Dorm3dGift.GetViewedFlag(slot2_1) == 0)

		slot17_1 = nil
		slot18_1 = 0

		_.each(slot9_1:getConfig("shop_id"), function (slot0)
			local slot1
			slot1 = ShopConst.GetShopConfig(slot0)

			if slot1.group_type == 2 then
				slot18_1 = math.max(slot1.group_limit, slot18_1)
			end
		end)

		if slot18_1 > 0 then
			slot17_1 = {
				getProxy(ApartmentProxy):GetGiftShopCount(slot9_1:GetConfigID()),
				slot18_1
			}
		end

		onButton(slot0_1, slot4_1:Find("info/lack"), function ()
			Dorm3dGift.SetViewedFlag(slot2_1)
			setActive(slot4_1:Find("info/lack/tip"), false)

			if not slot9_1:CheckBuyLimit() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_shop_gift_owned"))

				return
			end

			slot0_1:emit(Dorm3dGiftMediator.SHOW_SHOPPING_CONFIRM_WINDOW, {
				content = {
					icon = "<icon name=" .. slot12_1:GetResIcon() .. " w=1.1 h=1.1/>",
					off = slot14_1,
					cost = slot16_1.count,
					old = slot15_1,
					name = slot5_1:getConfig("name"),
					weekLimit = slot17_1
				},
				tip = i18n("dorm3d_shop_gift_tip"),
				drop = slot9_1,
				groupId = slot0_1.apartment:GetConfigID(),
				onYes = function ()
					slot0_1:emit(GAME.SHOPPING, {
						silentTip = true,
						count = 1,
						shopId = slot11_1
					})
				end
			})
		end, SFX_PANEL)
	end

	setActive(slot1_1:Find("mask"), slot10)
	setText(slot1_1:Find("mask/Image/Text"), i18n("dorm3d_already_gifted"))

	slot12_1_1 = function(slot0)
		slot0_1.selectGiftCount = slot0

		setText(slot1_1:Find("base/PageUtil/Text"), slot0)
		setGray(slot1_1:Find("base/PageUtil/Add"), math.min(20, slot5_1.count) <= slot0)
		setGray(slot1_1:Find("base/PageUtil/Minus"), slot0 <= 1)
	end

	(function ()
		local slot2, slot0_2
		slot0_2 = math.min(20, slot5_1.count)
		slot2 = slot1_1

		pressPersistTrigger(slot2:Find("base/PageUtil/Minus"), 0.5, function ()
			local slot0
			slot0 = slot0_1.selectGiftCount - 1

			if slot0 <= 0 then
				slot0 = slot0_1.selectGiftCount or slot0
			end

			slot12_1_1(slot0)
		end, nil, true, true, 0.1, SFX_PANEL)

		slot2 = slot1_1

		pressPersistTrigger(slot2:Find("base/PageUtil/Add"), 0.5, function ()
			local slot0
			slot0 = slot0_1.selectGiftCount + 1

			if slot0_2 < slot0 then
				slot0 = slot0_2 or slot0
			end

			slot12_1_1(slot0)
		end, nil, true, true, 0.1, SFX_PANEL)
	end)()
	onToggle(slot0_1, slot1_1, function (slot0)
		if slot0 then
			slot0_1.selectGiftId = slot2_1

			slot0_1:UpdateConfirmBtn()
			slot12_1_1(math.min(1, slot5_1.count))
		elseif slot0_1.selectGiftId == slot2_1 then
			slot0_1.selectGiftId = nil

			slot0_1:UpdateConfirmBtn()
		end

		setActive(slot1_1:Find("base/PageUtil"), slot0)
	end, SFX_PANEL)
	setToggleEnabled(slot1_1, not slot10)
	triggerToggle(slot1_1, slot3)
end

slot0_0.SingleUpdateGift = function(slot0, slot1)
	local slot2
	slot0:UpdateFilterGiftIds()
	slot0.giftItemList:align(#slot0.filterGiftIds)

	slot2 = table.indexof(slot0.filterGiftIds, slot1)

	if slot2 then
		slot0:UpdateGift(slot0.giftItemList.container:GetChild(slot2 - 1), slot1, true)
	end
end

slot0_0.OnGiftListScroll = function(slot0, slot1)
	local slot15
	slot2 = slot0.rtGiftPanel:Find("content/view/container")
	slot3 = GetComponent(slot2, typeof(VerticalLayoutGroup))
	slot6 = slot2:GetChild(0).rect.height + slot3.spacing
	slot7 = slot2.anchoredPosition.y
	slot14 = math.ceil((slot7 + slot2.rect.height - slot3.padding.top) / slot6)

	for slot14 = math.max(1, math.floor((slot7 - slot3.padding.top) / slot6)), math.min(#slot0.filterGiftIds, slot14) do
		slot15 = slot0.filterGiftIds[slot14]

		if not slot0.showedGiftRecords[slot15] then
			slot0.showedGiftRecords[slot15] = true
			slot16 = Dorm3dGift.SetViewedFlag(slot15)
		end
	end
end

slot0_0.UpdateConfirmBtn = function(slot0)
	setButtonEnabled(slot0.btnConfirm, tobool(slot0.selectGiftId))
end

slot0_0.ConfirmGiveGifts = function(slot0_1)
	local slot1
	if slot0_1.proxy:getGiftCount(slot0_1.selectGiftId) == 0 then
		if Dorm3dGift.IsSingleGiveGift(slot0_1.selectGiftId) and slot0_1.proxy:isGiveGiftDone(slot0_1.selectGiftId) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_shop_gift_already_given"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_shop_gift_not_owned"))
		end

		return
	end

	slot1 = {}

	if slot0_1.apartment:isMaxFavor() then
		table.insert(slot1, function (slot0)
			local slot1
			slot1 = pg.NewStyleMsgboxMgr.GetInstance()

			slot1:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
				contentText = i18n("dorm3d_gift_favor_max"),
				onConfirm = slot0
			})
		end)
	else
		local slot4_1
		slot4_1 = slot0_1.apartment.favor + pg.dorm3d_favor_trigger[pg.dorm3d_gift[slot0_1.selectGiftId].favor_trigger_id].num * slot0_1.selectGiftCount - slot0_1.apartment:getMaxFavor()

		if slot4_1 > 0 then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.NewStyleMsgboxMgr.GetInstance()

				slot1:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
					contentText = i18n("dorm3d_gift_favor_exceed", slot4_1),
					onConfirm = slot0
				})
			end)
		end
	end

	seriesAsync(slot1, function ()
		slot0_1:emit(Dorm3dGiftMediator.GIVE_GIFT, slot0_1.selectGiftId, slot0_1.selectGiftCount)
	end)
end

slot0_0.AfterGiveGift = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6_1
	slot2 = slot1.giftId
	slot3 = table.indexof(slot0_1.filterGiftIds, slot2)

	if slot3 then
		quickPlayAnimation(slot0_1.giftItemList.container:GetChild(slot3 - 1), "anim_dorm3d_giftui_Select")
	end

	slot4 = pg.dorm3d_gift[slot2]
	slot5 = {}
	slot6_1 = Apartment.getGroupConfig(slot0_1.apartment.configId, slot4.reply_dialogue_id)

	if slot6_1 and ApartmentProxy.CheckUnlockConfig(pg.dorm3d_dialogue_group[slot6_1].unlock) then
		table.insert(slot5, function (slot0)
			slot0_1:emit(Dorm3dGiftMediator.DO_TALK, slot6_1, slot0)
		end)
	end

	if slot4.unlock_dialogue_id > 0 then
		table.insert(slot5, function (slot0)
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_gift_story_unlock"))
			slot0()
		end)
	end

	seriesAsync(slot5, function ()
		slot0_1:CheckLevelUp()
	end)
end

slot0_0.CheckLevelUp = function(slot0)
	if slot0.apartment:canLevelUp() then
		slot0:emit(Dorm3dRoomMediator.FAVOR_LEVEL_UP, slot0.apartment.configId)
	end
end

slot0_0.OpenInfoWindow = function(slot0, slot1)
	local slot2
	slot2 = slot0.rtInfoWindow:Find("panel")

	setText(slot2:Find("title/Text"), i18n("words_information"))
	updateCustomDrop(slot2:Find("middle/Dorm3dIconTpl"), slot1)
	setActive(slot2:Find("middle/Dorm3dIconTpl/mark"), slot1:getConfig("ship_group_id") ~= 0)
	setText(slot2:Find("middle/Text"), "???")
	onButton(slot0, slot2:Find("bottom/btn_buy"), function ()
		pg.TipsMgr.GetInstance():ShowTips("without shop config")
	end, SFX_CONFIRM)
	setActive(slot0.rtInfoWindow, true)
	slot0:OverlayPanel(slot0.rtInfoWindow)
end

slot0_0.HideInfoWindow = function(slot0)
	setActive(slot0.rtInfoWindow, false)
	slot0:UnOverlayPanel(slot0.rtInfoWindow, slot0._tf)
end

slot0_0.OpenLackWindow = function(slot0_1, slot1)
	local slot2, slot6, slot4_1, slot5_1
	slot2 = slot0_1.rtLackWindow:Find("panel")

	setText(slot2:Find("title/Text"), i18n("child_msg_title_detail"))
	updateCustomDrop(slot2:Find("middle/Dorm3dIconTpl"), slot1)
	setActive(slot2:Find("middle/Dorm3dIconTpl/mark"), slot1:getConfig("ship_group_id") ~= 0)
	setText(slot2:Find("middle/info/name"), slot1:getName())
	setText(slot2:Find("middle/info/count"), string.format("count:<color=#39bfff>%d</color>", slot1.count))
	setText(slot2:Find("middle/info/desc"), slot1:getConfig("display"))
	setText(slot2:Find("line/lack/Text"), "lack")

	slot4_1 = ItemTipPanel.GetDropLackConfig(slot1)

	if slot4_1 then
		slot5_1 = slot4_1.description

		if not slot5_1 then
			slot5_1 = {}
		end
	end

	slot6 = slot2:Find("bottom/container")

	UIItemList.StaticAlign(slot6, slot6:Find("tpl"), #slot5_1, function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot12
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot10_2, slot11_2
			slot4, slot5, slot6 = unpack(slot5_1[slot1])

			setText(slot2:Find("Text"), slot4)
			setText(slot2:Find("btn_go/Text"), i18n("feast_res_window_go_label"))

			slot7, slot8, slot9 = unpack(slot4_1)
			slot10_2, slot11_2 = unpack(slot8)
			slot12 = #slot10_2 > 0

			if slot9 and slot9 ~= 0 then
				slot12 = slot12 and getProxy(ActivityProxy):IsActivityNotEnd(slot9)
			end

			setActive(slot2:Find("btn_go"), slot12)
			onButton(slot0_1, slot2:Find("btn_go"), function ()
				ItemTipPanel.ConfigGoScene(slot10_2, slot11_2, function ()
					slot0_1:closeView()
				end)
			end, SFX_PANEL)
		end
	end)
	setActive(slot0_1.rtLackWindow, true)
	slot0_1:OverlayPanel(slot0_1.rtLackWindow)
end

slot0_0.HideLackWindow = function(slot0)
	setActive(slot0.rtLackWindow, false)
	slot0:UnOverlayPanel(slot0.rtLackWindow, slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.rtInfoWindow) then
		slot0:HideInfoWindow()

		return
	end

	if isActive(slot0.rtLackWindow) then
		slot0:HideLackWindow()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.rtInfoWindow) then
		slot0:HideInfoWindow()
	end

	if isActive(slot0.rtLackWindow) then
		slot0:HideLackWindow()
	end

	slot0:TempUnOverlayPanelPB(slot0.rtGiftPanel, slot0._tf)
end

return slot0_0
