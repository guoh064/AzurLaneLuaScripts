local slot0, slot1_0
slot0 = class("BlackFridaySalesGiftPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "BlackFridaySalesGiftPage"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
end

slot0.initData = function(slot0)
	slot0.player = getProxy(PlayerProxy):getData()
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_GIFT_UP)

	slot0:initGiftGoods()

	slot0.openIndex = 1

	slot0:updateGiftGoodsVOList()
end

slot0.initUI = function(slot0_1)
	slot0_1.content = slot0_1._tf:Find("scrollrect/content")
	slot0_1.soldOutTF = slot0_1._tf:Find("sold_out")

	setText(slot0_1.soldOutTF:Find("Text"), i18n("newserver_soldout"))
	setActive(slot0_1.soldOutTF, #slot0_1.giftGoodsVOList == 0)

	slot0_1.pagefooters = {
		slot0_1._tf:Find("pagefooter/dailyPacks"),
		slot0_1._tf:Find("pagefooter/specialPacks")
	}

	setText(slot0_1._tf:Find("pagefooter/dailyPacks/Text"), i18n("blackfriday_dailypack"))
	setText(slot0_1._tf:Find("pagefooter/dailyPacks/mark"), i18n("blackfriday_dailypack"))
	setText(slot0_1._tf:Find("pagefooter/specialPacks/Text"), i18n("blackfriday_specialpack"))
	setText(slot0_1._tf:Find("pagefooter/specialPacks/mark"), i18n("blackfriday_specialpack"))

	slot0_1.pagefooterWid = slot0_1.pagefooters[1].rect.width
	slot0_1.pagefooterStartPosX = slot0_1.pagefooters[1].anchoredPosition.x
	slot0_1.giftItemList = UIItemList.New(slot0_1.content, slot0_1._tf:Find("gift_tpl"))
	slot0_1.chargeCardTable = {}

	slot0_1.giftItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventInit then
			slot0_1:initGift(go(slot2))
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:updateGift(go(slot2), slot1)
		end
	end)
	slot0_1.giftItemList:align(#slot0_1.giftGoodsVOList)
	slot0_1:UpdatePageFooters()
end

slot0.UpdatePageFooters = function(slot0)
	slot0.pagefooterTrs = {}

	for slot4 = 1, 2 do
		slot5 = slot0.pagefooters[slot4]

		slot0:UpdatePageFooter(slot5, slot4)

		slot0.pagefooterTrs[slot4] = slot5
	end

	triggerButton(slot0.pagefooterTrs[slot0.contextData.index or 1])
end

slot1_0 = 0

slot0.UpdatePageFooter = function(slot0_1, slot1, slot2_1)
	setAnchoredPosition(slot1, {
		x = slot0_1.pagefooterStartPosX + (slot1_0 + slot0_1.pagefooterWid) * (slot2_1 - 1)
	})
	slot0_1:OnSwitch(slot1, function ()
		slot0_1:SwitchTab(slot2_1)
	end)
end

slot0.OnSwitch = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot1:Find("mark")

	slot4_1 = function()
		if slot0_1.markTr then
			setActive(slot0_1.markTr, false)
		end

		slot0_1.markTr = slot3_1

		setActive(slot3_1, true)
	end

	onButton(slot0_1, slot1, function ()
		slot4_1()
		slot2_1()
	end, SFX_PANEL)
end

slot0.SwitchTab = function(slot0, slot1)
	slot0.openIndex = slot1

	slot0:onUpdateGift()
end

slot0.initGift = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BlackFridayChargeCard.New(slot1)

	onButton(slot0_1, slot2_1.tr, function ()
		if slot2_1:inTime() then
			slot0_1:confirm(slot2_1.goods)
		end
	end, SFX_PANEL)

	slot0_1.chargeCardTable[slot1] = slot2_1
end

slot0.updateGift = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.chargeCardTable[slot1]

	if not slot3 then
		slot0.initGift(slot1)

		slot3 = slot0.chargeCardTable[slot1]
	end

	slot4 = slot0.giftGoodsVOList[slot2]

	if slot4 then
		slot3:update(slot4, slot0.player, slot0.firstChargeIds)
	end
end

slot0.confirm = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot7, slot8, slot9, slot4_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)

	if slot1_1:isChargeType() then
		slot4_1 = (table.contains(slot0_1.firstChargeIds, slot1_1.id) or slot1_1:firstPayDouble()) and 4 or slot1_1:getConfig("tag")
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

		slot0_1:emit(BlackFridaySalesMediator.GIFT_OPEN_ITEM_PANEL, {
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
					slot0_1:emit(BlackFridaySalesMediator.OPEN_CHARGE_BIRTHDAY)
				else
					slot0_1:emit(BlackFridaySalesMediator.CHARGE, slot1_1.id)
				end
			end
		})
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

		slot0_1:emit(BlackFridaySalesMediator.GIFT_OPEN_ITEM_PANEL, {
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
						slot0_1:emit(BlackFridaySalesMediator.GIFT_BUY_ITEM, slot1_1.id, 1)
					end
				})
			end
		})
	end
end

slot0.onUpdatePlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0.onUpdateGift = function(slot0)
	slot0:updateGiftGoodsVOList()
	slot0.giftItemList:align(#slot0.giftGoodsVOList)
	setActive(slot0.soldOutTF, #slot0.giftGoodsVOList == 0)
end

slot0.initGiftGoods = function(slot0)
	local slot1
	slot0.giftList = {
		{},
		{}
	}
	slot1 = slot0.activity:getConfig("config_client")
	slot2 = getProxy(ShopsProxy):getChargedList() or {}

	for slot6, slot7 in pairs(slot1.gifts[1]) do
		table.insert(slot0.giftList[1], Goods.Create({
			shop_id = slot7
		}, Goods.TYPE_CHARGE))
	end

	for slot6, slot7 in pairs(slot1.gifts[2]) do
		table.insert(slot0.giftList[1], Goods.Create({
			shop_id = slot7
		}, Goods.TYPE_NEW_SERVER))
	end

	for slot6, slot7 in pairs(slot1.gifts_2) do
		slot8 = Goods.Create({
			shop_id = slot7
		}, Goods.TYPE_CHARGE)

		slot8:updateBuyCount(ChargeConst.getBuyCount(slot2, slot7))
		table.insert(slot0.giftList[2], slot8)
	end
end

slot0.updateGiftGoodsVOList = function(slot0, slot1)
	local slot2, slot8, slot3_1
	slot0.giftGoodsVOList = Clone(slot0.giftList[slot1 or slot0.openIndex])
	slot0.normalList = getProxy(ShopsProxy):GetNormalList()
	slot0.chargedList = getProxy(ShopsProxy):getChargedList()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.giftGoodsVOList) do
		slot8 = nil

		slot7:updateBuyCount((not slot7:isChargeType() or ChargeConst.getBuyCount(slot0.chargedList, slot7.id)) and ChargeConst.getBuyCount(slot0.normalList, slot7.id))

		if slot7:canPurchase() then
			table.insert(slot2, slot7)
		end
	end

	slot3_1 = pg.TimeMgr.GetInstance()

	table.sort(slot2, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot3_1:inTime(slot0:getConfig("time")) and 1 or 0
		slot3 = slot3_1:inTime(slot1:getConfig("time")) and 1 or 0
		slot4 = slot0:isChargeType() and 1 or 0
		slot5 = slot1:isChargeType() and 1 or 0

		if slot2 == slot3 then
			if slot4 == slot5 then
				return slot0.id < slot1.id
			else
				return slot4 < slot5
			end
		else
			return slot3 < slot2
		end
	end)

	slot0.giftGoodsVOList = slot2
end

slot0.isTip = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = false
	slot2_1 = pg.TimeMgr.GetInstance()

	slot3 = function(slot0)
		local slot1
		slot1 = false

		for slot6, slot7 in ipairs(Clone(slot0_1.giftList[slot0])) do
			if slot7:isChargeType() then
				count = ChargeConst.getBuyCount(slot0_1.chargedList, slot7.id)
			else
				count = ChargeConst.getBuyCount(slot0_1.normalList, slot7.id)
			end

			slot7:updateBuyCount(count)

			if slot7:canPurchase() and not slot7:isChargeType() and slot2_1:inTime(slot7:getConfig("time")) then
				slot1 = true
			end
		end

		return slot1
	end

	return slot3(1) or slot3(2)
end

slot0.OnDestroy = function(slot0)
end

return slot0
