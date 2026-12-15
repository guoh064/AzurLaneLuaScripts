local slot0_0
slot0_0 = class("Dorm3dShopDetailWindow", import("view.base.BaseUI"))
slot0_0.SELECTED_WIDTH = 52
slot0_0.UNSELECTED_WIDTH = 12
slot0_0.LOOP_DURATION = 5

slot0_0.getUIName = function(slot0)
	return "Dorm3dShopDetailWindow"
end

slot0_0.getResource = function(slot0)
	local slot3, slot5, slot6, slot7, slot8, slot1_1, slot4_1
	slot1_1 = {
		"weaponframes",
		"ui/shoptip_atlas"
	}
	slot3 = (slot0.contextData or {}).shopCfg

	slot4_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot5 = function(slot0)
		local slot1, slot2
		slot1 = ipairs
		slot2 = slot0 or {}

		for slot4, slot5 in slot1(slot2) do
			slot4_1("dorm3dbanner/" .. slot5)
		end
	end

	if slot3 then
		slot5(slot3.banners)

		slot6 = pg.dorm3d_gift[slot3.item_id]

		if slot6 then
			slot7 = ipairs
			slot8 = slot6.unlock_banners or {}

			for slot10, slot11 in slot7(slot8) do
				slot5(slot11[2])
			end
		end

		slot4_1(Drop.New({
			count = 0,
			type = DROP_TYPE_DORM3D_GIFT,
			id = slot3.item_id
		}):getIcon())
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0)
	local slot3, slot4, slot1_1
	slot0.previewTf = slot0._tf:Find("Window/Preview")
	slot0.bubbleContent = slot0._tf:Find("Window/Bubbles/content")
	slot0.bubbleTpl = slot0._tf:Find("Window/Bubbles/tpl")
	slot0.bubbleList = UIItemList.New(slot0.bubbleContent, slot0.bubbleTpl)
	slot0.scrollSnap = BannerScrollRect4Dorm.New(slot0._tf:Find("Window/banner/mask/content"), slot0._tf:Find("Window/banner/dots"))

	setActive(slot0.bubbleTpl, false)

	slot0.minusBtn = slot0._tf:Find("Window/countList/minusBtn")
	slot0.addBtn = slot0._tf:Find("Window/countList/addBtn")
	slot0.maxBtn = slot0._tf:Find("Window/countList/maxBtn")
	slot0.countText = slot0._tf:Find("Window/countList/count/Text")
	slot0.shopCfg = slot0.contextData.shopCfg
	slot0.unlockTips = pg.dorm3d_gift[slot0.shopCfg.item_id].unlock_tips or {}
	slot1_1 = slot0.shopCfg.room_id
	slot0.unlockBanners = slot0.shopCfg.banners

	if slot0.contextData.groupId ~= 0 then
		slot1_1 = slot0.contextData.groupId
		slot4 = pg.dorm3d_gift[slot0.shopCfg.item_id].unlock_banners or {}
		slot3 = table.Find(slot4, function (slot0, slot1)
			if slot1[1] == slot1_1 then
				return true
			end
		end)
		slot0.unlockBanners = slot3 and slot3[2]
	end

	slot0.isExclusive = pg.dorm3d_gift[slot0.shopCfg.item_id].ship_group_id ~= 0
	slot0.isSpecial = false
	slot0.addFavor = pg.dorm3d_favor_trigger[pg.dorm3d_gift[slot0.shopCfg.item_id].favor_trigger_id].num

	setActive(slot0._tf:Find("Window/Title/gift"), true)

	slot0.curCount = 1
	slot0.buyCount = getProxy(ApartmentProxy):GetGiftShopCount(slot0.shopCfg.item_id)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot10, slot15, slot2_1, slot8_1, slot9_1, slot11_1, slot12_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Window/Cancel"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Mask"), function ()
		slot0_1:closeView()
	end)
	slot0_1:InitUIList()
	slot0_1:InitDropIcon()
	slot0_1:InitBanner()

	slot1 = Dorm3dGift.New({
		configId = slot0_1.shopCfg.item_id
	})
	slot2_1 = CommonCommodity.New({
		id = slot1:GetShopID()
	}, Goods.TYPE_SHOPSTREET)
	slot3, slot4, slot5 = slot2_1:GetPrice()
	slot6 = Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot2_1:GetResType(),
		count = slot3
	})
	slot7 = i18n("dorm3d_shop_buy_tips", "<icon name=" .. slot2_1:GetResIcon() .. " w=1.1 h=1.1/>", "x" .. slot6.count, "x" .. slot6.count, slot0_1.shopCfg.name)
	slot8_1 = nil
	slot9_1 = 0

	_.each(slot1:getConfig("shop_id"), function (slot0)
		local slot1
		slot1 = ShopConst.GetShopConfig(slot0)

		if slot1.group_type == 2 then
			slot9_1 = math.max(slot1.group_limit, slot9_1)
		end
	end)

	if slot9_1 > 0 then
		slot8_1 = {
			slot0_1.buyCount,
			slot9_1
		}
	end

	if slot8_1 then
		slot7 = slot7 .. i18n("dorm3d_purchase_weekly_limit", slot8_1[1], slot8_1[2])
	end

	setText(slot0_1._tf:Find("Window/Content"), slot7)
	setText(slot0_1._tf:Find("Window/Confirm/Text"), i18n("msgbox_text_confirm"))

	slot11_1 = slot0_1._tf

	setText(slot11_1:Find("Window/Cancel/Text"), i18n("msgbox_text_cancel"))
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)

	slot10 = slot1:GetShopID()
	slot0_1.itemList = {
		slot10
	}
	slot0_1.sumPrice = slot0_1:GetGoodPrice(slot10)

	setText(slot0_1.countText, slot0_1.curCount)

	slot11_1 = 1

	if slot8_1 then
		slot11_1 = slot8_1[2] - slot8_1[1]
	end

	slot12_1 = function(slot0)
		local slot2, slot3
		slot0 = math.min(math.max(slot0, 1), slot11_1)
		slot0_1.curCount = slot0

		setText(slot0_1.countText, slot0)

		slot2 = slot0_1:GetGoodPrice(slot0_1:GetShopId(slot0_1.buyCount + slot0_1.curCount - 1))
		slot0_1.sumPrice = 0

		for slot6 = slot0_1.buyCount, slot0_1.buyCount + slot0_1.curCount - 1 do
			slot0_1.sumPrice = slot0_1.sumPrice + slot0_1:GetGoodPrice(slot0_1:GetShopId(slot6))
		end

		slot3 = i18n("dorm3d_shop_buy_tips", "<icon name=" .. slot2_1:GetResIcon() .. " w=1.1 h=1.1/>", "x" .. slot2, "x" .. slot0_1.sumPrice, slot0_1.shopCfg.name)

		if slot8_1 then
			slot3 = slot3 .. i18n("dorm3d_purchase_weekly_limit", slot8_1[1], slot8_1[2])
		end

		setText(slot0_1._tf:Find("Window/Content"), slot3)
		slot0_1.contextData.changeCount(slot0)
	end

	onButton(slot0_1, slot0_1.minusBtn, function ()
		if slot0_1.curCount - 1 > 0 then
			table.remove(slot0_1.itemList, #slot0_1.itemList)
		end

		slot12_1(slot0_1.curCount - 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot0_1.buyCount + slot0_1.curCount + 1 <= slot9_1 then
			table.insert(slot0_1.itemList, slot0_1:GetShopId(slot0_1.buyCount + slot0_1.curCount))
		end

		slot12_1(slot0_1.curCount + 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot0_1.itemList = {}

		for slot3 = slot0_1.buyCount, slot9_1 - 1 do
			table.insert(slot0_1.itemList, slot0_1:GetShopId(slot3))
		end

		slot12_1(slot11_1)
	end, SFX_PANEL)

	slot15 = slot0_1._tf

	onButton(slot0_1, slot15:Find("Window/Confirm"), function ()
		local slot0, slot1, slot2, slot4
		slot0 = getProxy(PlayerProxy):getData()
		slot1 = ShopConst.GetShopConfig(slot0_1.itemList[1])

		if slot0[id2res(slot1.resource_type)] < slot0_1.sumPrice then
			slot2 = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot1.resource_type
			}):getName()

			if slot1.resource_type == 1 then
				slot4 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

				GoShoppingMsgBox(slot4, ChargeScene.TYPE_ITEM, {
					{
						59001,
						slot0_1.sumPrice - slot0[id2res(slot1.resource_type)],
						slot0_1.sumPrice
					}
				})
			elseif slot1.resource_type == 4 or slot1.resource_type == 14 then
				GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
			elseif not ItemTipPanel.ShowItemTip(DROP_TYPE_RESOURCE, slot1.resource_type) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot2))
			end

			slot0_1:closeView()

			return
		end

		for slot5, slot6 in ipairs(slot0_1.itemList) do
			slot0_1:emit(Dorm3dShopDetailMediator.SHOPPING, {
				silentTip = true,
				count = 1,
				shopId = slot6
			})
		end

		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0_0.InitBanner = function(slot0)
	for slot4 = 1, #slot0.unlockBanners do
		LoadImageSpriteAsync("dorm3dbanner/" .. slot0.unlockBanners[slot4], slot0.scrollSnap:AddChild())
	end

	slot0.scrollSnap:SetUp()
end

slot0_0.InitUIList = function(slot0_1)
	slot0_1.bubbleList:make(function (slot0, slot1, slot2_2)
		local slot4
		if slot0 == UIItemList.EventInit then
			slot4 = slot0_1.unlockTips[slot1 + 1]

			LoadImageSpriteAtlasAsync("ui/shoptip_atlas", "icon_" .. slot4, slot2_2:Find("icon/icon"), true)
			setText(slot2_2:Find("bubble/Text"), i18n("dorm3d_shop_tag" .. slot4))
			setActive(slot2_2:Find("bubble"), false)
			onToggle(slot0_1, slot2_2, function (slot0)
				setActive(slot2_2:Find("icon/select"), slot0)
				setActive(slot2_2:Find("icon/unselect"), not slot0)
				setActive(slot2_2:Find("bubble"), slot0)
			end)
		end
	end)
	slot0_1.bubbleList:align(#slot0_1.unlockTips)
end

slot0_0.InitDropIcon = function(slot0)
	LoadImageSpriteAtlasAsync(Drop.New({
		type = DROP_TYPE_DORM3D_GIFT,
		id = slot0.shopCfg.item_id,
		count = getProxy(ApartmentProxy):getGiftCount(slot0.shopCfg.item_id)
	}):getIcon(), "", slot0._tf:Find("Window/Item/Dorm3dIconTpl/icon"), true)
	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(slot0.shopCfg.rarity), slot0._tf:Find("Window/Item/Dorm3dIconTpl"))
	setActive(slot0._tf:Find("Window/Item/sp"), slot0.isExclusive or slot0.isSpecial)

	if slot0.isSpecial then
		setText(slot0._tf:Find("Window/Item/sp/Text"), i18n("dorm3d_purchase_label_special"))
	elseif slot0.isExclusive then
		setText(slot0._tf:Find("Window/Item/sp/Text"), i18n("dorm3d_purchase_confirm_tip"))
	end

	if slot0.addFavor then
		setActive(slot0._tf:Find("Window/Item/gift"), true)
		setText(slot0._tf:Find("Window/Item/gift/Text"), "+" .. slot0.addFavor)
	end
end

slot0_0.GetShopId = function(slot0, slot1)
	local slot2, slot7, slot8, slot9
	slot2 = slot0.shopCfg.shop_id

	for slot6 = 1, #slot2 - 1 do
		slot7 = slot2[slot6]
		slot8 = ShopConst.GetShopConfig(slot7)
		slot9 = slot8.limit_args[1]

		if not slot9 and slot8.group_type == 0 then
			return slot7
		elseif slot9 and (slot9[1] == "dailycount" or slot9[1] == "count") then
			if slot1 < slot9[3] then
				return slot7
			end
		elseif slot8.group_type == 2 then
			if slot1 < slot8.group_limit then
				return slot7
			end
		else
			return slot7
		end
	end

	return slot2[#slot2] or 0
end

slot0_0.GetGoodPrice = function(slot0, slot1)
	return CommonCommodity.New({
		id = slot1
	}, Goods.TYPE_SHOPSTREET):GetPrice()
end

slot0_0.willExit = function(slot0)
	if slot0.timerRefreshTime then
		slot0.timerRefreshTime:Stop()

		slot0.timerRefreshTime = nil
	end

	slot0.scrollSnap:Dispose()

	slot0.scrollSnap = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
