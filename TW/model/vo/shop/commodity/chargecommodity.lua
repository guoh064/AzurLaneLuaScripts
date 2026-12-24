local slot0_0
slot0_0 = class("ChargeCommodity", import(".BaseCommodity"))

slot0_0.bindConfigTable = function(slot0)
	return pg.pay_data_display
end

slot0_0.isChargeType = function(slot0)
	return true
end

slot0_0.canPurchase = function(slot0)
	local slot1
	slot1 = slot0:getLimitCount()

	return slot1 <= 0 or slot0.buyCount < slot1
end

slot0_0.firstPayDouble = function(slot0)
	return slot0:getConfig("first_pay_double") ~= 0
end

slot0_0.hasExtraGem = function(slot0)
	return slot0:getConfig("extra_gem") ~= 0
end

slot0_0.GetGemCnt = function(slot0)
	return slot0:getConfig("gem") + slot0:getConfig("extra_gem")
end

slot0_0.isGem = function(slot0)
	return slot0:getConfig("extra_service") == Goods.GEM
end

slot0_0.isGiftBox = function(slot0)
	return slot0:getConfig("extra_service") == Goods.GIFT_BOX
end

slot0_0.isMonthCard = function(slot0)
	return slot0:getConfig("extra_service") == Goods.MONTH_CARD
end

slot0_0.isItemBox = function(slot0)
	return slot0:getConfig("extra_service") == Goods.ITEM_BOX
end

slot0_0.isPassItem = function(slot0)
	return slot0:getConfig("extra_service") == Goods.PASS_ITEM
end

slot0_0.getLimitCount = function(slot0)
	return slot0:getConfig("limit_arg")
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetDropList = function(slot0)
	local slot2
	if #slot0:getConfig("display") == 0 then
		slot1 = slot0:getConfig("extra_service_item")
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		table.insert(slot2, Drop.Create(slot7))
	end

	return slot2
end

slot0_0.GetExtraServiceItem = function(slot0)
	local slot1, slot2
	slot1 = nil

	if slot0:isPassItem() then
		slot2, slot3, slot4 = slot0:GetActData()
		slot5 = nil

		if slot4 == 130 then
			slot1 = PlayerConst.MergePassItemDrop(underscore.map(pg.black_friday_battlepass_event_pt[slot2].award_pay, function (slot0)
				return Drop.Create(pg.black_friday_battlepass_event_award[slot0].drop_client)
			end))
		elseif slot4 == 54 then
			slot1 = PlayerConst.MergePassItemDrop(underscore.map(pg.battlepass_event_pt[slot2].award_pay, function (slot0)
				return Drop.Create(pg.battlepass_event_award[slot0].drop_client)
			end))
		end
	else
		slot1 = underscore.map(slot0:getConfig("extra_service_item"), function (slot0)
			return Drop.Create(slot0)
		end)
	end

	slot2 = slot0:GetGemCnt()

	if not slot0:isMonthCard() and slot2 > 0 then
		table.insert(slot1, Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResDiamond,
			count = slot2
		}))
	end

	return slot1
end

slot0_0.GetBonusItem = function(slot0)
	if slot0:isMonthCard() then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResDiamond,
			count = slot0:GetGemCnt()
		})
	end

	return nil
end

slot0_0.GetChargeTip = function(slot0)
	slot1, slot2 = nil

	if slot0:isPassItem() then
		slot1 = i18n("battlepass_pay_tip")
	elseif slot0:isMonthCard() then
		slot1 = i18n("charge_title_getitem_month")
		slot2 = i18n("charge_title_getitem_soon")
	else
		slot1 = i18n("charge_title_getitem")
	end

	return slot1, slot2
end

slot0_0.GetActData = function(slot0)
	local slot3, slot9
	slot1, slot2 = unpack(slot0:getConfig("sub_display"))
	slot3 = getProxy(ActivityProxy):getActivityById(slot1)
	slot4 = nil

	if not slot3 or slot3:isEnd() then
		slot5, slot6 = PrevPeriodCrusingActivity.StaticExistPrevPeriodCrusingActivity()

		if slot5 then
			slot9 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING):GetPreviousPeriodAct()
			slot1 = slot9.id

			if slot9 and not slot9:isEnd() then
				slot4 = slot9:getConfig("type")
			end
		end
	else
		slot4 = slot3:getConfig("type")
	end

	return slot1, slot2, slot4
end

slot0_0.GetExtraDrop = function(slot0)
	slot1 = nil

	if slot0:isPassItem() then
		slot2, slot3, slot4 = slot0:GetActData()

		assert(slot4, "activity type is nil")

		if slot4 == 130 then
			slot5 = pg.black_friday_battlepass_event_pt[slot2].pt
			slot1 = Drop.New({
				type = DROP_TYPE_VITEM,
				id = pg.black_friday_battlepass_event_pt[slot2].pt,
				count = slot3
			})
		elseif slot4 == 54 then
			slot5 = pg.battlepass_event_pt[slot2].pt
			slot1 = Drop.New({
				type = DROP_TYPE_VITEM,
				id = pg.battlepass_event_pt[slot2].pt,
				count = slot3
			})
		end
	end

	return slot1
end

slot0_0.getConfig = function(slot0, slot1)
	local slot2
	if slot1 == "money" and PLATFORM_CODE == PLATFORM_CHT then
		slot2 = pg.SdkMgr.GetInstance():GetProduct(slot0:getConfig("id_str"))

		if slot2 then
			return slot2.price
		else
			return slot0:RawGetConfig(slot1)
		end
	elseif slot1 == "money" and PLATFORM_CODE == PLATFORM_US then
		slot2 = slot0:RawGetConfig(slot1)

		return math.floor(slot2 / 100) .. "." .. slot2 - math.floor(slot2 / 100) * 100
	else
		return slot0:RawGetConfig(slot1)
	end
end

slot0_0.RawGetConfig = function(slot0, slot1)
	return slot0_0.super.getConfig(slot0, slot1)
end

slot0_0.IsLocalPrice = function(slot0)
	return slot0:getConfig("money") ~= slot0:RawGetConfig("money")
end

slot0_0.isLevelLimit = function(slot0, slot1, slot2)
	slot3, slot4 = slot0:getLevelLimit()

	if slot2 and slot4 then
		return false
	end

	return slot3 > 0 and slot1 < slot3
end

slot0_0.getLevelLimit = function(slot0)
	for slot5, slot6 in ipairs(slot0:getConfig("limit_args")) do
		if type(slot6) == "table" and slot6[1] == "level" then
			return slot6[2], slot6[3]
		end
	end

	return 0
end

slot0_0.getSameLimitGroupTecGoods = function(slot0)
	local slot1, slot3
	slot1 = {}
	slot2 = slot0:getConfig("limit_group")
	slot3 = slot0:bindConfigTable()

	for slot7, slot8 in ipairs(slot3.all) do
		if slot3[slot8].limit_group == slot2 then
			table.insert(slot1, Goods.Create({
				shop_id = slot8
			}, Goods.TYPE_CHARGE))
		end
	end

	return slot1
end

slot0_0.getShowType = function(slot0)
	local slot1
	slot1 = slot0:getConfig("show_group")

	if slot1 == "" then
		-- Nothing
	end

	return slot1
end

slot0_0.CanViewSkinProbability = function(slot0)
	local slot1
	slot1 = slot0:getConfig("skin_inquire_relation")

	if not slot1 or slot1 <= 0 then
		return false
	end

	if pg.gameset.package_view_display.key_value == 0 then
		return false
	end

	return true
end

slot0_0.GetSkinProbability = function(slot0)
	slot1 = {}

	if slot0:CanViewSkinProbability() then
		slot1 = Item.getConfigData(slot0:getConfig("skin_inquire_relation")).combination_display
	end

	return slot1
end

slot0_0.GetSkinProbabilityItem = function(slot0)
	local slot1
	if not slot0:CanViewSkinProbability() then
		return nil
	end

	slot1 = slot0:getConfig("skin_inquire_relation")

	return {
		count = 1,
		type = DROP_TYPE_ITEM,
		id = slot1
	}
end

slot0_0.GetDropItem = function(slot0)
	local slot1
	slot1 = slot0:getConfig("drop_item")

	if #slot1 > 0 then
		return slot1
	else
		assert(false, "should exist drop item")
	end
end

slot0_0.GetLimitDesc = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0:getLimitCount()
	slot2 = slot0.buyCount or 0

	if slot1 > 0 then
		return i18n("charge_limit_all", slot1 - slot2, slot1)
	end

	slot3 = slot0:getConfig("group_limit")

	if slot3 > 0 then
		slot4 = slot0:getConfig("group_type")
		slot4 = slot4 or 0

		if slot4 == 1 then
			return i18n("charge_limit_daily", slot3 - slot0.groupCount, slot3)
		elseif slot4 == 2 then
			return i18n("charge_limit_weekly", slot3 - slot0.groupCount, slot3)
		elseif slot4 == 3 then
			return i18n("charge_limit_monthly", slot3 - slot0.groupCount, slot3)
		end
	end

	return ""
end

slot0_0.GetInfoTip = function(slot0)
	if not slot0:isItemBox() or slot0:getConfig("tip_open") == 0 then
		return ""
	else
		return slot0:getConfig("tip")
	end
end

slot0_0.GetPackageTag = function(slot0)
	if not slot0:isItemBox() or slot0:getConfig("package_tag_open") == 0 then
		return ""
	else
		return slot0:getConfig("package_tag")
	end
end

slot0_0.isTip = function(slot0)
	local slot2
	if slot0:isGiftPackage() or slot0:isActGiftPackage() then
		slot2 = slot0:getConfig("akashi_pick") > 0 and "payshop_pack_red_dot" or "gemshop_pack_red_dot"
		slot3, slot4 = unpack(getGameset(slot2))

		if PlayerPrefs.GetInt(slot2, 0) ~= slot3 and table.contains(slot4[1], slot0.id) then
			return true
		end

		return slot0:isFree()
	end
end

slot0_0.GetCgSkinList = function(slot0)
	local slot1
	slot1 = {}

	if #slot0:getConfig("display") == 0 then
		slot2 = slot0:getConfig("extra_service_item")
	end

	if slot2 and #slot2 > 0 and type(slot2) == "table" then
		for slot6, slot7 in ipairs(slot2) do
			if slot7 and #slot7 >= 2 and slot7[1] == DROP_TYPE_CG then
				table.insert(slot1, slot7[2])
			end
		end
	end

	return slot1
end

slot0_0.isTip = function(slot0)
	local slot2
	slot2 = slot0:getConfig("akashi_pick") > 0 and "payshop_pack_red_dot" or "gemshop_pack_red_dot"
	slot3, slot4 = unpack(getGameset(slot2))

	if PlayerPrefs.GetInt(slot2, 0) ~= slot3 and table.contains(slot4[2], slot0.id) then
		return true
	end

	return slot0:isFree()
end

return slot0_0
