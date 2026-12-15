local slot0_0
slot0_0 = class("Dorm3dGift", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.dorm3d_gift
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetRarity = function(slot0)
	return slot0:getConfig("rarity")
end

slot0_0.GetShipGroupId = function(slot0)
	return slot0:getConfig("ship_group_id")
end

slot0_0.GetIcon = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("display")
end

slot0_0.InTime = function(slot0)
	return pg.TimeMgr.GetInstance():inTime(slot0:getConfig("time"))
end

slot0_0.IsSingleGiveGift = function(slot0)
	return pg.dorm3d_gift[slot0].unlock_dialogue_id ~= 0
end

slot0_0.IsExpireSoon = function(slot0)
	local slot1, slot3, slot4
	slot1 = pg.dorm3d_gift[slot0].time

	if type(slot1) ~= "table" or #slot1 <= 1 then
		return false
	end

	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot2:GetServerTime()
	slot4 = slot2:parseTimeFromConfig(slot1[2])

	return slot2:inTime(slot1) and slot4 - slot3 <= 172800
end

slot0_0.GetExpireSoonTipFlag = function(slot0)
	return PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftExpireSoonTip_" .. slot0, 0)
end

slot0_0.SetExpireSoonTipFlag = function(slot0)
	if slot0_0.GetExpireSoonTipFlag(slot0) > 0 then
		return
	end

	PlayerPrefs.SetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftExpireSoonTip_" .. slot0, 1)

	return true
end

slot0_0.GetShopID = function(slot0)
	local slot1, slot2, slot7, slot8, slot9
	slot1 = slot0:getConfig("shop_id")
	slot2 = getProxy(ApartmentProxy):GetGiftShopCount(slot0.configId)

	for slot6 = 1, #slot1 - 1 do
		slot7 = slot1[slot6]
		slot8 = pg.shop_template[slot7]
		slot9 = slot8.limit_args[1]

		if not slot9 and slot8.group_type == 0 then
			return slot7
		elseif slot9 and (slot9[1] == "dailycount" or slot9[1] == "count") then
			if slot2 < slot9[3] then
				return slot7
			end
		elseif slot8.group_type == 2 then
			if slot2 < slot8.group_limit then
				return slot7
			end
		else
			return slot7
		end
	end

	return slot1[#slot1] or 0
end

slot0_0.CheckBuyLimit = function(slot0)
	local slot2, slot3, slot4
	slot2 = pg.shop_template[slot0:GetShopID()]
	slot3 = getProxy(ApartmentProxy):GetGiftShopCount(slot2.effect_args[1])

	if slot2.limit_args then
		slot4 = slot2.limit_args[1]

		if type(slot4) == "table" and (slot4[1] == "dailycount" or slot4[1] == "count") and slot4[3] <= slot3 then
			return false
		end
	end

	if slot2.group_limit > 0 and slot2.group_limit <= slot3 then
		return false
	end

	return true
end

slot0_0.NeedViewTip = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_0.bindConfigTable()

	return _.any(_.keys(slot1_1.get_id_list_by_ship_group_id), function (slot0)
		if slot0 == 0 then
			return
		end

		if slot0_1 and slot0_1 > 0 and slot0 ~= slot0_1 then
			return
		end

		return _.any(slot1_1.get_id_list_by_ship_group_id[slot0], function (slot0)
			local slot1
			slot1 = Dorm3dGift.New({
				configId = slot0
			})

			return slot1:GetShopID() and type(slot1:getConfig("time")) ~= "table" and (not Dorm3dGift.IsSingleGiveGift(slot0) or not getProxy(ApartmentProxy):isGiveGiftDone(slot0)) and Dorm3dGift.GetViewedFlag(slot0) == 0
		end)
	end)
end

slot0_0.NeedViewTipByGiftId = function(slot0)
	return Dorm3dGift.GetViewedFlag(slot0) == 0 and (not Dorm3dGift.IsSingleGiveGift(slot0) or not getProxy(ApartmentProxy):isGiveGiftDone(slot0))
end

slot0_0.GetViewedFlag = function(slot0)
	return PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftViewed_" .. slot0, 0)
end

slot0_0.SetViewedFlag = function(slot0)
	if slot0_0.GetViewedFlag(slot0) > 0 then
		return
	end

	PlayerPrefs.SetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftViewed_" .. slot0, 1)

	return true
end

return slot0_0
