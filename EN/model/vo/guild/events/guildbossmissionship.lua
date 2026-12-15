slot0 = class("GuildBossMissionShip")

slot0.Ctor = function(slot0, slot1_1)
	slot0.super = slot1_1

	setmetatable(slot0, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = rawget(slot0, "class")

			return slot2[slot1] and slot2[slot1] or slot1_1[slot1]
		end
	})
end

slot0.IsOwner = function(slot0)
	return tonumber(GuildAssaultFleet.GetUserId(slot0.id)) == getProxy(PlayerProxy):getRawData().id
end

slot0.GetUniqueId = function(slot0)
	return GuildAssaultFleet.GetRealId(slot0.id)
end

slot0.getProperties = function(slot0, slot1, slot2)
	local slot4, slot5
	slot3 = getProxy(GuildProxy):getRawData()
	slot4 = {}
	slot5 = slot0.super:getProperties(slot1, slot2)

	for slot9, slot10 in pairs(slot5) do
		slot4[slot9] = (slot5[slot9] or 0) + slot3:getShipAddition(slot9, slot0:getShipType())
	end

	return slot4
end

return slot0
