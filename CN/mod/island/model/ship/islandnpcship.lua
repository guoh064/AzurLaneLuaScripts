local slot0_0
slot0_0 = class("IslandNpcShip", import(".IslandShip"))

slot0_0.GetState = function(slot0)
	return slot0_0.STATE_NORMAL
end

slot0_0.GetEnergy = function(slot0)
	return slot0.maxEnerey
end

slot0_0.GetCurrentEnergy = function(slot0)
	return slot0.maxEnerey
end

return slot0_0
