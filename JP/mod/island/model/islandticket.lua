local slot0_0
slot0_0 = class("IslandTicket", import("model.vo.BaseVO"))
slot0_0.TYPES = {
	ONE_HOUR = 3,
	TEN_MINUTE = 2,
	ONE_MINUTE = 1
}
slot0_0.TYPE2BG = {
	[slot0_0.TYPES.ONE_MINUTE] = "bg_blue",
	[slot0_0.TYPES.TEN_MINUTE] = "bg_purple",
	[slot0_0.TYPES.ONE_HOUR] = "bg_gold"
}
slot0_0.TYPE2FRAME = {
	[slot0_0.TYPES.ONE_MINUTE] = "rarity_blue",
	[slot0_0.TYPES.TEN_MINUTE] = "rarity_purple",
	[slot0_0.TYPES.ONE_HOUR] = "rarity_orange"
}

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.id = slot1
	slot0.configId = slot0.id
	slot0.count = slot3
	slot0.endTime = slot2
end

slot0_0.bindConfigTable = function(slot0)
	return pg.island_speedup_ticket
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetTime = function(slot0)
	return slot0:getConfig("speedup_time")
end

slot0_0.GetBgName = function(slot0)
	return slot0_0.TYPE2BG[slot0:GetType()]
end

slot0_0.GetFrameName = function(slot0)
	return slot0_0.TYPE2FRAME[slot0:GetType()]
end

slot0_0.GetIconName = function(slot0)
	return "island/" .. slot0:getConfig("icon")
end

slot0_0.GetCount = function(slot0)
	return slot0.count
end

slot0_0.AddCount = function(slot0, slot1)
	slot0.count = slot0.count + slot1
end

slot0_0.ReduceCount = function(slot0, slot1)
	slot0.count = slot0.count - slot1
end

slot0_0.IsEmpty = function(slot0)
	return slot0.count <= 0
end

slot0_0.IsForever = function(slot0)
	return slot0.endTime == 0
end

slot0_0.GetEndTime = function(slot0)
	return slot0.endTime
end

slot0_0.GetRemainTime = function(slot0)
	return slot0.endTime - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.IsExpired = function(slot0)
	if slot0:IsForever() then
		return false
	end

	return slot0:GetRemainTime() < 0
end

slot0_0.WillExpire = function(slot0)
	local slot1
	if slot0:IsForever() then
		return false
	end

	slot1 = slot0:GetRemainTime()

	return slot1 > 0 and slot1 < 172800
end

slot0_0.GetEndTimeById = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.island_speedup_ticket[slot0]

	if slot2.expiration_type == 2 then
		slot3 = slot2.expiration_time

		if slot3 == "always" then
			return 0
		end

		return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot3)
	elseif slot2.expiration_type == 1 then
		return (slot1 or pg.TimeMgr.GetInstance():GetTimeToNextTime() - 86400) + 86400 * slot2.duration - 1
	end

	return 0
end

return slot0_0
