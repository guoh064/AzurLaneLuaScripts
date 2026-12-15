local slot0_0
slot0_0 = class("GuildAssaultShip", import(".CheckCustomNameShip"))

slot0_0.IsOwner = function(slot0)
	return tonumber(GuildAssaultFleet.GetUserId(slot0.id)) == getProxy(PlayerProxy):getRawData().id
end

slot0_0.GetUniqueId = function(slot0)
	return GuildAssaultFleet.GetRealId(slot0.id)
end

slot0_0.ConverteFromShip = function(slot0_1)
	return setmetatable({}, {
		__index = function (slot0, slot1)
			return slot0_0[slot1] and slot0_0[slot1] or slot0_1[slot1]
		end
	})
end

return slot0_0
