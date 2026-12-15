local slot0_0
slot0_0 = class("HurricaneTreasureGiftPage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.getResource = function(slot0, slot1)
	local slot2
	slot2 = {
		"ui/hurricanetreasuregiftpage_atlas"
	}

	table.insertto(slot2, slot0_0.super.getResource(slot0, slot1))

	return slot2
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("bg")
	slot1 = slot0_1.bg
	slot0_1.itemListTF = slot1:Find("scrollView/Viewport/Content")
	slot1 = slot0_1.bg
	slot0_1.itemTpl = slot1:Find("scrollView/Viewport/Content/tpl")
	slot0_1.uiList = UIItemList.New(slot0_1.itemListTF, slot0_1.itemTpl)
	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateGiftItem(slot1 + 1, slot2)
		end
	end)
end

slot0_0.OnDataSetting = function(slot0_1)
	local slot1, slot6, slot7
	if not slot0_1.idLists then
		slot0_1.idLists = slot0_1.activity:getConfig("config_client").gifts

		assert(#slot0_1.idLists[1] == #slot0_1.idLists[2])
	end

	slot0_1.nday = math.min(#slot0_1.idLists[1], slot0_1.activity:getNDay())
	slot1 = getProxy(ShopsProxy)
	slot0_1.dataList = {}

	for slot5 = 1, #slot0_1.idLists[1] do
		slot6 = slot1:GetGiftCommodity(slot0_1.idLists[1][slot5], Goods.TYPE_CHARGE)
		slot7 = slot1:GetGiftCommodity(slot0_1.idLists[2][slot5], Goods.TYPE_GIFT_PACKAGE)
		slot6.dayIdx = slot5
		slot7.dayIdx = slot5

		table.insert(slot0_1.dataList, slot6)
		table.insert(slot0_1.dataList, slot7)
	end

	table.sort(slot0_1.dataList, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		slot2 = function(slot0)
			if not slot0:canPurchase() then
				return 1
			elseif slot0_1.nday < slot0.dayIdx then
				return 2
			elseif slot0.dayIdx == slot0_1.nday then
				return 4
			else
				return 3
			end
		end

		slot3 = slot2(slot0)
		slot4 = slot2(slot1)

		if slot3 ~= slot4 then
			return slot4 < slot3
		end

		if slot3 == 3 and slot4 == 3 and slot0.dayIdx ~= slot1.dayIdx then
			return slot1.dayIdx < slot0.dayIdx
		end

		if slot0.dayIdx ~= slot1.dayIdx then
			return slot0.dayIdx < slot1.dayIdx
		end

		slot5 = slot0:isChargeType() and 0 or 1
		slot6 = slot1:isChargeType() and 0 or 1

		if slot5 ~= slot6 then
			return slot6 < slot5
		end

		if slot0.id ~= slot1.id then
			return slot0.id < slot1.id
		end

		return slot0.type < slot1.type
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.uiList:align(#slot0.dataList)
end

slot0_0.UpdateGiftItem = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot17, slot3_1, slot4_1, slot15_1
	slot3_1 = slot0_1.dataList[slot1]
	slot4_1 = slot0_1:getCommodityData(slot3_1)
	slot5 = slot3_1.dayIdx
	slot6 = slot4_1.isFree and slot4_1.price == 0
	slot7 = slot2_1:Find("limit/text")
	slot8 = slot2_1:Find("lock")
	slot9 = slot2_1:Find("lock/day")
	slot10 = slot2_1:Find("lock/hour")
	slot11 = slot2_1:Find("btnGet")
	slot12 = slot2_1:Find("btnBuy")
	slot13 = slot2_1:Find("got")

	UIItemList.StaticAlign(slot2_1:Find("awards"), slot2_1:Find("awards/item"), #slot4_1.items, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1.items[slot1 + 1]

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end)
	setText(slot7, slot4_1.count)
	GetImageSpriteFromAtlasAsync("ui/hurricanetreasuregiftpage_atlas", string.format("tpl_title_%s_%d", slot6 and "free" or "day", slot5), slot2_1:Find("title"))

	slot14 = LoadSpriteAsync

	if slot6 then
		slot15_1 = "chargeicon/fengfanv4_free"
	else
		slot17 = slot3_1
		slot15_1 = "chargeicon/" .. slot3_1.getConfig(slot17, "picture")
	end

	slot14(slot15_1, function (slot0)
		local slot1
		slot1 = slot2_1:Find("icon")

		if slot0 and not IsNil(slot1) then
			setImageSprite(slot1, slot0, true)
		end
	end)

	slot14 = slot3_1:canPurchase()
	slot17 = slot14 and slot6

	setActive(slot11, slot17)
	setActive(slot12, slot14 and not slot6)
	setActive(slot13, not slot14)

	slot15_1 = slot5 <= slot0_1.nday
	slot16 = pg.TimeMgr.GetInstance():STimeDescC(slot3_1:getTimeStamp(), "*t")

	setActive(slot8, not slot15_1)
	setText(slot9, slot16.day)
	setText(slot10, slot16.hour)
	onButton(slot0_1, slot6 and slot11 or slot12, function ()
		if not slot15_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("blackfriday_pack_lock", pg.TimeMgr.GetInstance():STimeDescC(slot3_1:getTimeStamp(), "%m.%d")))
		elseif not slot3_1:canPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))
		else
			slot0_1:OnCharge(slot3_1)
		end
	end, SFX_PANEL)
end

slot0_0.getCommodityData = function(slot0, slot1)
	slot2 = nil

	if slot1:isChargeType() then
		slot2 = {
			isFree = false,
			name = slot1:getConfig("name_display"),
			price = slot1:getConfig("money"),
			count = slot1:GetLimitDesc(),
			desc = slot1:getConfig("descrip"),
			free = i18n("shop_free_tag"),
			purchased = i18n("blackfriday_pack_purchased"),
			icon = "ChargeIcon/" .. slot1:getConfig("picture"),
			items = underscore(slot1:getConfig("display")):chain():first(3):map(function (slot0)
				slot2, slot3, slot4 = unpack(slot0)

				return {
					count = slot4,
					id = slot3,
					type = slot2
				}
			end):value()
		}
	else
		slot3 = Item.getConfigData(slot1:getConfig("effect_args")[1])
		slot2 = {
			isFree = true,
			name = slot3.name,
			price = slot1:getConfig("resource_num"),
			count = slot1:GetLimitDesc(),
			desc = slot3.display,
			free = i18n("shop_free_tag"),
			purchased = i18n("blackfriday_pack_purchased"),
			icon = slot3.icon,
			items = underscore(slot3.display_icon):chain():first(3):map(function (slot0)
				slot2, slot3, slot4 = unpack(slot0)

				return {
					count = slot4,
					id = slot3,
					type = slot2
				}
			end):value()
		}
	end

	return slot2
end

slot0_0.OnCharge = function(slot0_1, slot1_1)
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
				table.insert(slot2, Drop.New({
					type = slot10[1],
					id = slot10[2],
					count = slot10[3]
				}))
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

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
