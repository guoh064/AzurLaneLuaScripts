local slot0_0
slot0_0 = class("ChargeDiamondShopView", import("...base.BaseSubView"))
slot0_0.MonthCardID = 1

slot0_0.getUIName = function(slot0)
	return "ChargeDiamondShopUI"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:Show()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.isNeedHideMonthCard = (PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US) and pg.SdkMgr.GetInstance():CheckAudit()
	slot0.diamondGoodsVOList = {}
	slot0.diamondGoodsVOListForShow = {}
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:updateData()
end

slot0_0.initUI = function(slot0)
	slot0.itemTpl = slot0._tf:Find("ItemTpl")
	slot1 = slot0._tf:Find("content")
	slot0.monthCardTF = slot1:Find("ItemMonth")
	slot0.itemContainerTF = slot1:Find("ItemList")
	slot0.uiItemList = slot0:initUIItemList()

	slot0:updateView()
end

slot0_0.initUIItemList = function(slot0_1)
	local slot1
	slot1 = UIItemList.New(slot0_1.itemContainerTF, slot0_1.itemTpl)

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = ChargeDiamondCard.New(go(slot2), slot0_1.monthCardTF, slot0_1)

			slot3_2:update(slot0_1.diamondGoodsVOListForShow[slot1 + 1], slot0_1.player, slot0_1.firstChargeIds)
			onButton(slot0_1, slot3_2.tr, function ()
				slot0_1:confirm(slot3_2.goods)
			end, SFX_PANEL)
		end
	end)

	slot0_1.uiItemList = slot1

	return slot1
end

slot0_0.updateUIItemList = function(slot0)
	slot0.uiItemList:align(#slot0.diamondGoodsVOListForShow)
end

slot0_0.updateView = function(slot0)
	setActive(slot0.monthCardTF, not slot0.isNeedHideMonthCard)
	slot0:updateUIItemList()
end

slot0_0.confirm = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot4_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)

	if slot1_1:isChargeType() then
		slot3 = table.contains(slot0_1.firstChargeIds, slot1_1.id) or slot1_1:firstPayDouble()
		slot4_1 = slot3 and 4 or slot1_1:getConfig("tag")

		if slot1_1:isMonthCard() or slot1_1:isGiftBox() or slot1_1:isItemBox() or slot1_1:isPassItem() then
			slot5 = slot1_1:GetExtraServiceItem()
			slot6 = slot1_1:GetExtraDrop()
			slot7 = slot1_1:GetBonusItem()
			slot8, slot9 = nil

			if slot1_1:isPassItem() then
				slot8 = i18n("battlepass_pay_tip")
			elseif slot1_1:isMonthCard() then
				slot8 = i18n("charge_title_getitem_month")
				slot9 = i18n("charge_title_getitem_soon")
			else
				slot8 = i18n("charge_title_getitem")
			end

			slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_PANEL, {
				isChargeType = true,
				commodity = slot1_1,
				infoTip = slot1_1:GetInfoTip(),
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				tipExtra = slot8,
				extraItems = slot5,
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4_1,
				isMonthCard = slot1_1:isMonthCard(),
				tipBonus = slot9,
				bonusItem = slot7,
				extraDrop = slot6,
				descExtra = slot1_1:getConfig("descrip_extra"),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(NewShopMainMediator.CHARGE, slot1_1.id)
					end
				end
			})
		elseif slot1_1:isGem() then
			slot6 = slot1_1:getConfig("gem")

			slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_BOX, {
				isChargeType = true,
				commodity = slot1_1,
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4_1,
				normalTip = i18n("charge_start_tip", slot1_1:getConfig("money"), slot3 and slot6 + slot1_1:getConfig("gem") or slot6 + slot1_1:getConfig("extra_gem")),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(NewShopMainMediator.CHARGE, slot1_1.id)
					end
				end
			})
		end
	else
		slot2 = {}
		slot4_1 = Item.getConfigData(slot1_1:getConfig("effect_args")[1])
		slot5 = slot4_1.display_icon

		if type(slot5) == "table" then
			for slot9, slot10 in ipairs(slot5) do
				table.insert(slot2, {
					type = slot10[1],
					id = slot10[2],
					count = slot10[3]
				})
			end
		end

		slot0_1:emit(NewShopMainMediator.OPEN_CHARGE_ITEM_PANEL, {
			isLocalPrice = false,
			isChargeType = false,
			isMonthCard = false,
			commodity = slot1_1,
			icon = slot4_1.icon,
			name = slot4_1.name,
			tipExtra = i18n("charge_title_getitem"),
			extraItems = slot2,
			price = slot1_1:getConfig("resource_num"),
			tagType = slot1_1:getConfig("tag"),
			onYes = function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("charge_scene_buy_confirm", slot1_1:getConfig("resource_num"), slot4_1.name),
					onYes = function ()
						slot0_1:emit(NewShopMainMediator.BUY_ITEM, slot1_1.id, 1)
					end
				})
			end
		})
	end
end

slot0_0.updateDiamondGoodsVOList = function(slot0)
	local slot1, slot8
	slot0.diamondGoodsVOList = {}
	slot1 = pg.pay_data_display

	for slot5, slot6 in pairs(slot1.all) do
		slot8 = slot1[slot6].extra_service

		if slot0.isNeedHideMonthCard and slot6 == slot0_0.MonthCardID then
			-- Nothing
		elseif pg.SdkMgr.GetInstance():IgnorePlatform(slot1[slot6].ignorePlatform) then
			-- Nothing
		elseif slot8 == Goods.MONTH_CARD or slot8 == Goods.GEM or slot8 == Goods.GIFT_BOX then
			table.insert(slot0.diamondGoodsVOList, Goods.Create({
				shop_id = slot6
			}, Goods.TYPE_CHARGE))
		end
	end
end

slot0_0.sortDiamondGoodsVOList = function(slot0_1)
	slot0_1.diamondGoodsVOListForShow = {}

	for slot4, slot5 in ipairs(slot0_1.diamondGoodsVOList) do
		slot5:updateBuyCount(ChargeConst.getBuyCount(slot0_1.chargedList, slot5.id))

		if slot5:canPurchase() and slot5:inTime() then
			table.insert(slot0_1.diamondGoodsVOListForShow, slot5)
		end
	end

	table.sort(slot0_1.diamondGoodsVOListForShow, CompareFuncs({
		function (slot0)
			return slot0:isFree() and 0 or 1
		end,
		function (slot0)
			local slot1
			if slot0:isChargeType() and slot0:isMonthCard() then
				slot1 = slot0_1.player:getCardById(VipCard.MONTH)

				if slot1 and math.floor((slot1:getLeftDate() - pg.TimeMgr.GetInstance():GetServerTime()) / 86400) > (slot0:getConfig("limit_arg") or 0) then
					return 1
				end
			end

			return 0
		end,
		function (slot0)
			return not table.contains(slot0_1.firstChargeIds, slot0.id) and slot0:firstPayDouble() and 0 or 1
		end,
		function (slot0)
			return slot0:getConfig("tag") == 2 and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.updateGoodsData = function(slot0)
	slot0.firstChargeIds = slot0.contextData.firstChargeIds
	slot0.chargedList = slot0.contextData.chargedList
	slot0.normalList = slot0.contextData.normalList
	slot0.normalGroupList = slot0.contextData.normalGroupList
end

slot0_0.setGoodData = function(slot0, slot1, slot2, slot3, slot4)
	slot0.firstChargeIds = slot1
	slot0.chargedList = slot2
	slot0.normalList = slot3
	slot0.normalGroupList = slot4
end

slot0_0.updateData = function(slot0)
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:updateDiamondGoodsVOList()
	slot0:sortDiamondGoodsVOList()
end

slot0_0.IsSupplyShop = function(slot0)
	return false
end

slot0_0.reUpdateAll = function(slot0)
	slot0:updateData()
	slot0:updateView()
end

slot0_0.ShowPanel = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

return slot0_0
