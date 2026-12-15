local slot0_0
slot0_0 = class("LatestSkinGiftPackLayer", import(".LatestSkinShopLayer"))

slot0_0.Overlay = function(slot0)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0.adapt, {
		pbList = {
			slot0.charContainer:Find("bg"),
			slot0.filterUI:Find("panel")
		}
	})
end

slot0_0.UnOverlay = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.adapt, slot0._tf)
end

slot0_0.GetAllCommodities = function(slot0)
	if slot0.contextData.commodityId then
		slot0.giftPackCommodity = slot0:GetCommodity(slot0.contextData.commodityId)
		slot1 = slot0.giftPackCommodity:GetSkinProbability()
		slot0.commodities = getProxy(ShipSkinProxy):GetProbabilitySkins(slot1)
		slot0.skinProbabilitys = getProxy(ShipSkinProxy):GetSkinProbabilitys(slot1)
	else
		slot0.giftPackCommodity = slot0.contextData.giftPackCommodity
		slot0.commodities = slot0.contextData.skinCommodities
		slot0.skinProbabilitys = slot0.contextData.skinProbabilitys
	end
end

slot0_0.GetCommodity = function(slot0, slot1)
	slot2 = Goods.Create({
		shop_id = slot1
	}, Goods.TYPE_CHARGE)

	slot2:updateBuyCount(ChargeConst.getBuyCount(getProxy(ShopsProxy):getChargedList() or {}, slot2.id))

	return slot2
end

slot0_0.SetGiftPackLayer = function(slot0_1)
	local slot1, slot2, slot4, slot6, slot7, slot8, slot3_1_1, slot5_1
	setActive(slot0_1.mainTitle, true)
	setActive(slot0_1.backBtn, true)
	setActive(slot0_1.homeBtn, true)
	setActive(slot0_1.giftPack, true)
	setActive(slot0_1.showOwnBtn, false)
	setActive(slot0_1.filterBtn, false)
	setActive(slot0_1.search, false)
	setActive(slot0_1.giftPackBtn, false)
	setActive(slot0_1.price, false)

	slot0_1.top:Find("title").anchoredPosition = Vector2(544.6, -208.3)
	slot0_1.top:Find("change_skin").anchoredPosition = Vector2(431.1, -337.8)
	slot0_1.bottom:Find("scroll").offsetMin = Vector2(378, 0)
	slot0_1.bottom:Find("scroll").offsetMax = Vector2(-19.6, 227.9)

	setText(slot0_1.giftPack:Find("panel/name"), slot0_1.giftPackCommodity:getConfig("name_display"))

	slot1 = slot0_1.giftPackCommodity:getConfig("time")

	setActive(slot0_1.giftPack:Find("panel/leftTimeText"), type(slot1) == "table")

	if type(slot1) == "table" then
		local slot3_1
		slot2 = slot1[2]
		slot3_1 = pg.TimeMgr.GetInstance()
		slot3_1 = slot3_1:Table2ServerTime({
			year = slot2[1][1],
			month = slot2[1][2],
			day = slot2[1][3],
			hour = slot2[2][1],
			min = slot2[2][2],
			sec = slot2[2][3]
		})

		slot0_1:StartTimer(function ()
			local slot1, slot2, slot3, slot4
			slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()
			slot2 = math.floor(slot1 / 86400)
			slot3 = math.floor(slot1 % 86400 / 3600)
			slot4 = math.floor(slot1 % 86400 % 3600 / 60)

			if slot2 > 0 then
				setText(slot0_1.giftPack:Find("panel/leftTimeText"), i18n("shop_new_during_day", slot2))
			elseif slot3 > 0 then
				setText(slot0_1.giftPack:Find("panel/leftTimeText"), i18n("shop_new_during_hour", slot3))
			else
				setText(slot0_1.giftPack:Find("panel/leftTimeText"), i18n("shop_new_during_minite", slot4))
			end
		end)
	end

	slot7 = "panel/icon"

	GetImageSpriteFromAtlasAsync("chargeicon/" .. slot0_1.giftPackCommodity:getConfig("picture"), "", slot0_1.giftPack:Find(slot7))
	setText(slot0_1.giftPack:Find("panel/tip1/Text"), slot0_1.giftPackCommodity:getConfig("first_text"))
	setText(slot0_1.giftPack:Find("panel/tip2/Text"), slot0_1.giftPackCommodity:getConfig("second_text"))

	slot3_1_1 = {}

	for slot7, slot8 in ipairs(slot0_1.giftPackCommodity:getConfig("first_icon")) do
		table.insert(slot3_1_1, Drop.Create(slot8))
	end

	while #slot3_1_1 > 3 do
		table.remove(slot3_1_1, #slot3_1_1)
	end

	slot4 = UIItemList.New(slot0_1.giftPack:Find("panel/firstItems"), slot0_1.giftPack:Find("panel/firstItems/item"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2:Find("mask/item"), slot3_1_1[slot1 + 1])
		end
	end)
	slot4:align(#slot3_1_1)

	slot5_1 = slot0_1.giftPackCommodity:GetDropList()

	while #slot5_1 > 3 do
		table.remove(slot5_1, #slot5_1)
	end

	slot6 = UIItemList.New(slot0_1.giftPack:Find("panel/items"), slot0_1.giftPack:Find("panel/items/item"))

	slot6:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2:Find("mask/item"), slot5_1[slot1 + 1])
		end
	end)
	slot6:align(#slot5_1)
	setText(slot0_1.giftPack:Find("price/consume/Text"), slot0_1.giftPackCommodity:GetLimitDesc())
	setText(slot0_1.giftPack:Find("price/btns/goumai_button/Text"), GetMoneySymbol() .. slot0_1.giftPackCommodity:getConfig("money"))

	if PLATFORM_CODE == PLATFORM_CHT and slot0_1.giftPackCommodity:IsLocalPrice() then
		setText(slot0_1.giftPack:Find("price/btns/goumai_button/Text"), slot0_1.giftPackCommodity:getConfig("money"))
	end

	setGray(slot0_1.giftPack:Find("price/btns/yigoumai_button"), true, true)

	slot7 = slot0_1.giftPackCommodity:getLimitCount()
	slot8 = slot0_1.giftPackCommodity.buyCount
	slot8 = slot8 or 0

	setActive(slot0_1.giftPack:Find("price/btns/goumai_button"), slot8 < slot7)
	setActive(slot0_1.giftPack:Find("price/btns/yigoumai_button"), slot7 <= slot8)
	onButton(slot0_1, slot0_1.giftPack:Find("price/btns/goumai_button"), function ()
		slot0_1:confirm(slot0_1.giftPackCommodity)
	end, SFX_PANEL)
end

slot0_0.FlushGifgPackBtn = function(slot0, slot1)
	setActive(slot0.giftPackBtn, false)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	if not slot4 then
		return
	end

	slot3:Update(slot4, slot0.selectedId == slot4.id, table.contains(slot0.returnSkins, slot4.id), slot0.skinProbabilitys[slot4:getSkinId()])

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = false

		triggerButton(slot3._go)
	end
end

slot0_0.confirm = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot4_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)

	if slot1_1:isChargeType() then
		slot3 = false and slot1_1:firstPayDouble()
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

			slot0_1:emit(LatestSkinGiftPackMediator.OPEN_CHARGE_ITEM_PANEL, {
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
				limitArgs = slot1_1:getConfig("limit_args"),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(LatestSkinGiftPackMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(LatestSkinGiftPackMediator.CHARGE, slot1_1.id)
					end
				end
			})
		elseif slot1_1:isGem() then
			slot6 = slot1_1:getConfig("gem")

			slot0_1:emit(LatestSkinGiftPackMediator.OPEN_CHARGE_ITEM_BOX, {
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
						slot0_1:emit(LatestSkinGiftPackMediator.OPEN_CHARGE_BIRTHDAY)
					else
						slot0_1:emit(LatestSkinGiftPackMediator.CHARGE, slot1_1.id)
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
				table.insert(slot2, Drop.New({
					type = slot10[1],
					id = slot10[2],
					count = slot10[3]
				}))
			end
		end

		slot0_1:emit(LatestSkinGiftPackMediator.OPEN_CHARGE_ITEM_PANEL, {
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
						slot0_1:emit(LatestSkinGiftPackMediator.BUY_ITEM, slot1_1.id, 1)
					end
				})
			end
		})
	end
end

slot0_0.StartTimer = function(slot0, slot1_1)
	slot0.cardTimer = Timer.New(function ()
		slot1_1()
	end, 1, -1)

	slot1_1()
	slot0.cardTimer:Start()
end

slot0_0.RemoveAllTimer = function(slot0)
	if slot0.cardTimer then
		slot0.cardTimer:Stop()

		slot0.cardTimer = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	slot0:RemoveAllTimer()
end

return slot0_0
