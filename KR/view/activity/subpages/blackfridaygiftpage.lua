local slot0, slot1_0
slot0 = class("BlackFridayGiftPage", import("...base.BaseActivityPage"))
slot0.DAY_COLOR = {
	"110C08",
	"C8A471"
}

slot0.OnInit = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.rtGift = slot1:Find("AD/gift")
	slot1 = slot0_1._tf
	slot0_1.rtFreeGift = slot1:Find("AD/gift_free")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("AD/days")
	slot0_1.uiList = UIItemList.New(slot1, slot1:Find("day"))
	slot2 = slot0_1.uiList

	slot2:make(function (slot0, slot1_2, slot2_2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			setText(slot2_2:Find("Text"), "DAY" .. slot1_2)
			setTextColor(slot2_2:Find("Text"), Color.NewHex(slot0_1.DAY_COLOR[2]))
			setActive(slot2_2:Find("lock"), slot0_1.nday < slot1_2)
			setActive(slot2_2:Find("tip"), slot1_2 <= slot0_1.nday and slot0_1.freeGifts[slot1_2]:canPurchase())
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.index = slot1_2

					slot0_1:ShowGifts(slot1_2)
				end

				setTextColor(slot2_2:Find("Text"), Color.NewHex(slot0_1.DAY_COLOR[slot0 and 1 or 2]))
			end, SFX_PANEL)
		end
	end)
end

slot0.OnDataSetting = function(slot0)
	local slot3, slot1_1
	if not slot0.idLists then
		slot0.idLists = slot0.activity:getConfig("config_client").gifts

		assert(#slot0.idLists[1] == #slot0.idLists[2])
	end

	slot3 = slot0.activity
	slot0.nday = math.min(#slot0.idLists[1], slot3:getNDay())
	slot1_1 = getProxy(ShopsProxy)
	slot0.gifts = underscore.map(slot0.idLists[1], function (slot0)
		return slot1_1:GetGiftCommodity(slot0, Goods.TYPE_CHARGE)
	end)
	slot0.freeGifts = underscore.map(slot0.idLists[2], function (slot0)
		return slot1_1:GetGiftCommodity(slot0, Goods.TYPE_GIFT_PACKAGE)
	end)
end

slot0.OnUpdateFlush = function(slot0)
	slot0.uiList:align(#slot0.idLists[1])

	if not slot0.index then
		slot0.index = slot0.nday

		while slot0.index > 0 and not slot0.gifts[slot0.index]:canPurchase() and not slot0.freeGifts[slot0.index]:canPurchase() do
			slot0.index = slot0.index - 1
		end

		slot0.index = (slot0.index - 1) % slot0.nday + 1

		triggerToggle(slot0.uiList.container:GetChild(slot0.index - 1), true)
	else
		slot0:ShowGifts(slot0.index)
	end
end

slot0.ShowGifts = function(slot0, slot1)
	slot0:UpdateCard(slot0.rtGift, slot0.gifts[slot0.index])
	slot0:UpdateCard(slot0.rtFreeGift, slot0.freeGifts[slot0.index])
end

slot1_0 = function(slot0)
	return ({
		"hot",
		"new_tag",
		"tuijian",
		"shuangbei_tag",
		"activity",
		"xianshi"
	})[slot0] or "hot"
end

slot0.UpdateCard = function(slot0_1, slot1, slot2_1)
	local slot4, slot6, slot7, slot3_1, slot5_1, slot9_1
	slot3_1 = nil

	if slot2_1:isChargeType() then
		slot3_1 = {
			isFree = false,
			name = slot2_1:getConfig("name_display"),
			price = slot2_1:getConfig("money"),
			count = slot2_1:GetLimitDesc(),
			desc = slot2_1:getConfig("descrip"),
			free = i18n("shop_free_tag"),
			purchased = i18n("blackfriday_pack_purchased"),
			icon = "ChargeIcon/" .. slot2_1:getConfig("picture"),
			items = underscore(slot2_1:getConfig("display")):chain():first(3):map(function (slot0)
				slot2, slot3, slot4 = unpack(slot0)

				return {
					count = slot4,
					id = slot3,
					type = slot2
				}
			end):value()
		}
	else
		slot4 = Item.getConfigData(slot2_1:getConfig("effect_args")[1])
		slot3_1 = {
			isFree = true,
			name = slot4.name,
			price = slot2_1:getConfig("resource_num"),
			count = slot2_1:GetLimitDesc(),
			desc = slot4.display,
			free = i18n("shop_free_tag"),
			purchased = i18n("blackfriday_pack_purchased"),
			icon = slot4.icon,
			items = underscore(slot4.display_icon):chain():first(3):map(function (slot0)
				slot2, slot3, slot4 = unpack(slot0)

				return {
					count = slot4,
					id = slot3,
					type = slot2
				}
			end):value()
		}
	end

	setText(slot1:Find("name/Text"), slot3_1.name)

	slot4 = slot3_1.isFree

	if not tonumber(slot3_1.price) then
		setText(slot1:Find("price"), slot3_1.price)
	else
		setText(slot1:Find("price"), GetMoneySymbol() .. slot3_1.price)
	end

	setText(slot1:Find("count"), slot3_1.count)
	setText(slot1:Find("desc"), slot3_1.desc)
	setText(slot1:Find("free"), slot3_1.free)
	setText(slot1:Find("purchased"), slot3_1.purchased)

	slot5_1 = slot2_1:inTime()

	setActive(slot1:Find("mask_lock"), not slot5_1)

	slot6 = slot2_1:canPurchase()

	setActive(slot1:Find("mask_purchased"), not slot6)
	setActive(slot1:Find("purchased"), not slot6)

	slot9_1 = slot1

	setActive(slot1.Find(slot9_1, "free"), slot6 and slot4)

	slot9_1 = slot1

	setActive(slot1.Find(slot9_1, "price"), slot6 and not slot4)
	GetImageSpriteFromAtlasAsync(slot3_1.icon, "", slot1:Find("icon/Image"), true)
	GetImageSpriteFromAtlasAsync("chargeTag", slot1_0(slot2_1:getConfig("tag")), slot1:Find("icon/tag"), true)
	UIItemList.StaticAlign(slot1:Find("awards"), slot1:Find("awards/award"), #slot3_1.items, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1.items[slot1 + 1]

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end)

	slot7 = slot1:Find("tip")

	if slot7 then
		setActive(slot7, slot5_1 and slot6)
	end

	slot9_1 = pg.TimeMgr.GetInstance()
	slot9_1 = slot9_1:STimeDescS(slot2_1:getTimeStamp(), "%m.%d")

	onButton(slot0_1, slot1, function ()
		if not slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("blackfriday_pack_lock", slot9_1))
		elseif not slot2_1:canPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))
		else
			slot0_1:OnCharge(slot2_1)
		end
	end, SFX_PANEL)
end

slot0.OnCharge = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6
	if slot1_1:isChargeType() then
		slot2 = slot1_1:getConfig("tag")
		slot3 = slot1_1:GetExtraServiceItem()
		slot6 = i18n("charge_title_getitem")

		slot0_1:emit(ActivityMediator.OPEN_CHARGE_ITEM_PANEL, {
			isChargeType = true,
			commodity = slot1_1,
			infoTip = slot1_1:GetInfoTip(),
			icon = "chargeicon/" .. slot1_1:getConfig("picture"),
			name = slot1_1:getConfig("name_display"),
			tipExtra = slot6,
			extraItems = slot3,
			price = slot1_1:getConfig("money"),
			isLocalPrice = slot1_1:IsLocalPrice(),
			tagType = slot2,
			isMonthCard = slot1_1:isMonthCard(),
			tipBonus = nil,
			bonusItem = nil,
			extraDrop = nil,
			descExtra = slot1_1:getConfig("descrip_extra"),
			limitArgs = slot1_1:getConfig("limit_args"),
			onYes = function ()
				if ChargeConst.isNeedSetBirth() then
					slot0_1:emit(ActivityMediator.OPEN_CHARGE_BIRTHDAY)
				else
					slot0_1:emit(ActivityMediator.CHARGE, slot1_1.id)
				end
			end
		})
	else
		local slot4_1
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

		slot0_1:emit(ActivityMediator.OPEN_CHARGE_ITEM_PANEL, {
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
						slot0_1:emit(ActivityMediator.BUY_ITEM, slot1_1.id, 1)
					end
				})
			end
		})
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
