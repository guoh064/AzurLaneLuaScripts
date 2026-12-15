local slot0_0
NewServerPTShopConst = {}
slot0_0 = NewServerPTShopConst
slot0_0.ConfigTable = pg.newserver_shop_template

slot0_0.GetActivity = function()
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP)

	if slot1 and not slot1:isEnd() then
		return slot1
	end
end

slot0_0.GoodStatu = {
	Locked = 2,
	OnSell = 1,
	SellOut = 3
}

slot0_0.GetGoodStatu = function(slot0, slot1)
	slot1 = slot1 or slot0_0.GetActivity()

	if slot0_0.isGoodOnSell(slot0, slot1) then
		return slot0_0.GoodStatu.OnSell
	elseif slot0_0.isGoodSellOut(slot0, slot1) then
		return slot0_0.GoodStatu.SellOut
	elseif slot0_0.isGoodLocked(slot0, slot1) then
		return slot0_0.GoodStatu.Locked
	end
end

slot0_0.isGoodOnSell = function(slot0, slot1)
	local slot3, slot4
	slot4 = slot0
	slot3 = slot0.isLeftCount(slot4)

	return slot0_0.isGoodInTime(slot0, slot1) and slot3
end

slot0_0.isGoodSellOut = function(slot0, slot1)
	local slot3, slot4
	slot4 = slot0
	slot3 = not slot0.isLeftCount(slot4)

	return slot0_0.isGoodInTime(slot0, slot1) and slot3
end

slot0_0.isGoodLocked = function(slot0, slot1)
	return not slot0_0.isGoodInTime(slot0, slot1)
end

slot0_0.GetAllGoodVOList = function(slot0)
	local slot1, slot8
	slot0 = slot0 or slot0_0.GetActivity()
	slot1 = {}

	for slot6, slot7 in pairs(slot0.data2KeyValueList) do
		slot8 = NewServerPTGood.New(slot6)

		slot8:updateAllInfo(slot0)
		table.insert(slot1, slot8)
	end

	return slot1
end

slot0_0.GetGoodVOListByIndex = function(slot0, slot1, slot2)
	local slot3
	slot1 = slot1 or slot0_0.GetActivity()
	slot2 = slot2 or slot0_0.GetAllGoodVOList()
	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		if slot8:getUnlockIndex() == slot0 then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0_0.SortGoodVOList = function(slot0, slot1_1)
	slot1_1 = slot1_1 or slot0_0.GetActivity()

	table.sort(slot0, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0:getUnlockIndex()
		slot3 = slot1:getUnlockIndex()
		slot4 = slot0_0.GetGoodStatu(slot0, slot1_1)
		slot5 = slot0_0.GetGoodStatu(slot1, slot1_1)

		if slot2 < slot3 then
			return true
		elseif slot3 < slot2 then
			return false
		elseif slot2 == slot3 then
			if slot4 < slot5 then
				return true
			elseif slot5 < slot4 then
				return false
			elseif slot4 == slot5 then
				return slot0.configID < slot1.configID
			end
		end
	end)

	return slot0
end

slot0_0.GetStartTime = function(slot0)
	return (slot0 or slot0_0.GetActivity()).stopTime - 1814400
end

slot0_0.GetSecSinceStart = function(slot0)
	return pg.TimeMgr.GetInstance():GetServerTime() - slot0_0.GetStartTime(slot0 or slot0_0.GetActivity())
end

slot0_0.isGoodInTime = function(slot0, slot1)
	return slot0:getConfig("unlock_time") <= slot0_0.GetSecSinceStart(slot1 or slot0_0.GetActivity())
end

return slot0_0
