local slot0_0
slot0_0 = class("GuildAssaultFleet", import("..BaseVO"))

slot0_0.GetRealId = function(slot0)
	return tonumber(string.split(tostring(slot0), "_")[1])
end

slot0_0.GetUserId = function(slot0)
	return tonumber(string.split(tostring(slot0), "_")[2])
end

slot0_0.GetVirtualId = function(slot0, slot1)
	return slot1 .. "_" .. slot0
end

slot0_0.IsSameUserId = function(slot0, slot1)
	return slot0_0.GetUserId(slot0) == slot0_0.GetUserId(slot1)
end

slot0_0.Ctor = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = ipairs
	slot4 = slot1.ships or {}

	for slot6, slot7 in slot3(slot4) do
		slot2[slot6] = GuildAssaultShip.New(slot7)
	end

	slot0:InitShips(slot1.user_id, slot2)
end

slot0_0.InitShips = function(slot0, slot1, slot2)
	slot0.ships = {}
	slot0.userId = slot1

	for slot6, slot7 in pairs(slot2) do
		slot7.id = slot0_0.GetVirtualId(slot0.userId, slot7.id)
		slot0.ships[slot6] = slot7
	end
end

slot0_0.ClearAllRecommandShip = function(slot0)
	for slot4, slot5 in ipairs(slot0.ships) do
		slot0:MarkShipBeRecommanded(slot5, false)
	end
end

slot0_0.SetRecommendList = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.ships) do
		local slot7_1
		slot7_1 = slot0_0.GetRealId(slot6.id)

		if _.any(slot1, function (slot0)
			return slot0 == slot7_1
		end) then
			slot0:MarkShipBeRecommanded(slot6, true)
		end
	end
end

slot0_0.MarkShipBeRecommanded = function(slot0, slot1, slot2)
	slot1.guildRecommand = slot2
end

slot0_0.SetShipBeRecommanded = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot0.ships) do
		if slot1 == slot0_0.GetRealId(slot7.id) then
			slot0:MarkShipBeRecommanded(slot7, slot2)

			break
		end
	end
end

slot0_0.GetStrongestShip = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.ships) do
		if slot7:getTeamType() == slot1 then
			table.insert(slot2, slot7)
		end
	end

	table.sort(slot2, function (slot0, slot1)
		return slot1.level < slot0.level
	end)

	return slot2[1]
end

slot0_0.GetShipList = function(slot0)
	return slot0.ships
end

slot0_0.IsEmpty = function(slot0)
	return table.getCount(slot0.ships) == 0
end

slot0_0.ExistShip = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.ships) do
		if slot1 == slot6.id then
			return true
		end
	end

	return false
end

slot0_0.GetShipIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.ships) do
		table.insert(slot1, slot6.id)
	end

	return slot1
end

slot0_0.GetShipById = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.ships) do
		if slot6.id == slot1 then
			return slot6
		end
	end
end

slot0_0.GetShipByRealId = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.GetVirtualId(slot1, slot2)

	for slot7, slot8 in pairs(slot0.ships) do
		if slot8.id == slot3 then
			return slot8
		end
	end
end

slot0_0.GetShipByPos = function(slot0, slot1)
	return slot0.ships[slot1]
end

slot0_0.InsertBayShip = function(slot0, slot1, slot2)
	slot2.id = slot0_0.GetVirtualId(slot0.userId, slot2.id)
	slot0.ships[slot1] = slot2
end

slot0_0.AnyShipChanged = function(slot0, slot1)
	for slot5 = 1, 2 do
		if slot0:PositionIsChanged(slot1, slot5) then
			return true
		end
	end

	return false
end

slot0_0.PositionIsChanged = function(slot0, slot1, slot2)
	local slot4, slot5
	slot3 = function(slot0, slot1)
		local slot7, slot8, slot9
		if slot0 and slot1 and slot0.id == slot1.id then
			for slot5, slot6 in ipairs(slot0.equipments) do
				slot7 = slot1.equipments[slot5]
				slot8 = slot6 and 1 or 0
				slot9 = slot7 and 1 or 0

				if slot8 ~= slot9 or slot8 == slot9 and slot8 == 1 and slot6.id ~= slot7.id then
					return true
				end
			end
		end

		return false
	end

	slot4 = slot1:GetShipByPos(slot2)
	slot5 = slot0:GetShipByPos(slot2)

	if (slot4 and slot4.id or 0) ~= (slot5 and slot5.id or 0) or slot3(slot4, slot5) then
		return true
	end

	return false
end

return slot0_0
