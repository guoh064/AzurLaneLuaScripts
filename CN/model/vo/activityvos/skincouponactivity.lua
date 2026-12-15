local slot0_0
slot0_0 = class("SkinCouponActivity", import("model.vo.Activity"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.dataConfig = pg.activity_event_shop_discount[slot0.configId]

	assert(slot0.dataConfig, "Invalid activity config for SkinCouponActivity>>>>>" .. slot0.configId)
end

slot0_0.GetDiscountPrice = function(slot0)
	return slot0.dataConfig.discount_price
end

slot0_0.GetNewPrice = function(slot0, slot1)
	return slot1 - slot0:GetDiscountPrice()
end

slot0_0.GetShopIdList = function(slot0)
	return slot0.dataConfig.shop_list
end

slot0_0.Left3Day = function(slot0)
	if slot0.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 259200 then
		return true
	end

	return false
end

slot0_0.ShouldTipUsage = function(slot0_1)
	return slot0_1:GetCanUsageCnt() > 0 and slot0_1:Left3Day() and (function ()
		local slot1, slot2
		slot1 = PlayerPrefs.GetInt(slot0_1.id .. "_SkinCouponActivity_Tip" .. getProxy(PlayerProxy):getRawData().id, 0)

		if slot1 <= 0 then
			return true
		end

		slot2 = pg.TimeMgr.GetInstance():GetServerTime()

		return slot1 < slot2 and not pg.TimeMgr.GetInstance():IsSameDay(slot2, slot1)
	end)()
end

slot0_0.SaveTipTime = function(slot0)
	PlayerPrefs.SetInt(slot0.id .. "_SkinCouponActivity_Tip" .. getProxy(PlayerProxy):getRawData().id, pg.TimeMgr.GetInstance():GetServerTime())
	PlayerPrefs.Save()
end

slot0_0.IncludeShop = function(slot0, slot1)
	return table.contains(slot0:GetShopIdList(), slot1)
end

slot0_0.GetCanUsageCnt = function(slot0)
	return slot0.data1 - slot0.data2
end

slot0_0.GetEquivalentRes = function(slot0)
	if slot0.dataConfig.change_resource_type == 0 or slot0.dataConfig.change_resource_num == 0 then
		return nil
	end

	slot1 = Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot0.dataConfig.change_resource_type,
		count = slot0.dataConfig.change_resource_num
	})
	slot1.name = slot1:getName()
end

slot0_0.GetLimitCnt = function(slot0)
	if slot0.dataConfig.max_count == 0 then
		return math.huge
	else
		return slot0.dataConfig.max_count
	end
end

slot0_0.IsMaxCnt = function(slot0)
	return slot0:GetLimitCnt() < slot0.data1
end

slot0_0.GetItemId = function(slot0)
	return slot0.dataConfig.item_id
end

slot0_0.GetItemConfig = function(slot0)
	return Item.getConfigData(slot0:GetItemId()) or {}
end

slot0_0.GetItemName = function(slot0)
	local slot2
	slot2 = Item.getConfigData(slot0:GetItemId())

	return slot2 and slot2.name or ""
end

slot0_0.ShopId2SkinId = function(slot0, slot1)
	return ShopConst.GetShopConfig(slot1).effect_args[1]
end

slot0_0.GetOwnCount = function(slot0_1)
	local slot1
	slot1 = underscore.map(slot0_1:GetShopIdList(), function (slot0)
		return slot0_1:ShopId2SkinId(slot0)
	end)

	return #underscore.filter(slot1, function (slot0)
		return getProxy(ShipSkinProxy):hasNonLimitSkin(slot0)
	end), #slot1
end

slot0_0.OwnAllSkin = function(slot0)
	slot1, slot2 = slot0:GetOwnCount()

	return slot1 == slot2
end

slot0_0.GetSkinCouponActivities = function(slot0)
	local slot1, slot7
	slot1 = {}
	slot2 = ipairs
	slot3 = pg.activity_template.get_id_list_by_type[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON] or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = getProxy(ActivityProxy):RawGetActivityById(slot6)

		if slot7 and not slot7:isEnd() and (not slot0 or slot7:IncludeShop(slot0)) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.GetBestReadySkinCouponAct = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = nil

	for slot6, slot7 in ipairs(slot0_0.GetSkinCouponActivities(slot0)) do
		if slot7:GetCanUsageCnt() > 0 and slot1 < slot7:GetDiscountPrice() then
			slot1 = slot7:GetDiscountPrice()
			slot2 = slot7
		end
	end

	return slot2
end

slot0_0.StaticExistActivityAndCoupon = function(slot0)
	return underscore.any(slot0_0.GetSkinCouponActivities(slot0), function (slot0)
		return slot0:GetCanUsageCnt() > 0
	end)
end

slot0_0.GetSkinCouponTotalCnt = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0_0.GetSkinCouponActivities(slot0)) do
		if slot6:GetCanUsageCnt() > 0 then
			slot1 = slot1 + slot6:GetCanUsageCnt()
		end
	end

	return slot1
end

slot0_0.GetSkinCouponActFromEncoreAct = function(slot0)
	local slot2
	if not slot0 then
		return
	end

	slot2 = getProxy(ActivityProxy):getActivityById(Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot0:GetConfigClientSetting("item_id")
	}):getConfig("link_id"))

	if slot2 and not slot2:isEnd() then
		return slot2
	end
end

slot0_0.GetSkinCouponEncoreActivities = function(slot0)
	local slot1, slot7
	slot1 = {}
	slot2 = ipairs
	slot3 = pg.activity_template.get_id_list_by_type[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING] or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = getProxy(ActivityProxy):RawGetActivityById(slot6)

		if slot7 and not slot7:isEnd() and (not slot0 or table.contains(slot7:getConfig("config_data")[2], slot0)) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.StaticEncoreActTip = function(slot0)
	local slot6
	assert(slot0)

	for slot4, slot5 in ipairs(slot0_0.GetSkinCouponEncoreActivities()) do
		slot6 = slot0_0.GetSkinCouponActFromEncoreAct(slot5)

		if slot6 and not slot6:isEnd() and slot5 and not slot5:isEnd() and slot6:IncludeShop(slot0) and slot6:GetCanUsageCnt() <= 0 and slot5:getData1() > 0 then
			return slot5
		end
	end
end

slot0_0.GetOvercountEncoreActs = function(slot0)
	local slot1, slot7, slot8, slot9
	slot1 = {}

	for slot5, slot6 in ipairs(slot0_0.GetSkinCouponEncoreActivities(slot0)) do
		slot7 = SkinCouponActivity.GetSkinCouponActFromEncoreAct(slot6)

		if slot7 and not slot7:isEnd() then
			slot8, slot9 = slot7:GetOwnCount()

			if slot7:GetCanUsageCnt() + slot6:getData1() + 1 > slot9 - slot8 - 1 then
				table.insert(slot1, slot6)
			end
		end
	end

	return slot1
end

slot0_0.UseSkinCoupon = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0)

	if not slot1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot1.data2 = slot1.data2 + 1

	getProxy(ActivityProxy):updateActivity(slot1)
end

return slot0_0
