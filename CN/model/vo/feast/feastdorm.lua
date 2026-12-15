local slot0_0
slot0_0 = class("FeastDorm", import("model.vo.Dorm.Dorm"))
slot0_0.OP_RANDOM_SHIPS = 0
slot0_0.OP_ENTER = 1
slot0_0.OP_MAKE_TICKET = 2
slot0_0.OP_GIVE_TICKET = 3
slot0_0.OP_GIVE_GIFT = 4
slot0_0.OP_INTERACTION = 5

slot0_0.Ctor = function(slot0, slot1, slot2)
	local slot8, slot9
	slot0_0.super.Ctor(slot0, slot1)

	slot0.refreshTime = slot2.refresh_time
	slot0.invitedFeastShips = {}

	for slot6, slot7 in ipairs(slot2.special_roles) do
		slot8 = InvitedFeastShip.New(slot7)

		slot8:SetInvitationState(slot7.state)
		slot8:SetGiftState(slot7.gift)

		slot0.invitedFeastShips[slot7.tid] = slot8
	end

	slot0.feastShips = {}

	for slot6, slot7 in ipairs(slot2.party_roles) do
		slot8 = FeastShip.New(slot7)
		slot9 = slot0.invitedFeastShips[slot7.tid]

		if slot9 then
			slot8:SetSkinId(slot9:GetSkinId())
		end

		slot0.feastShips[slot7.tid] = slot8
	end
end

slot0_0.GetInvitedFeastShips = function(slot0)
	return slot0.invitedFeastShips
end

slot0_0.GetInvitedFeastShipList = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0:GetInvitedFeastShips()) do
		table.insert(slot2, slot7)
	end

	table.sort(slot2, function (slot0, slot1)
		return slot0.configId < slot1.configId
	end)

	return slot2
end

slot0_0.GetInvitedFeastShip = function(slot0, slot1)
	return slot0.invitedFeastShips[slot1]
end

slot0_0.GetFeastShipList = function(slot0)
	return slot0.feastShips
end

slot0_0.GetFeastShip = function(slot0, slot1)
	return slot0.feastShips[slot1]
end

slot0_0.RemoveShip = function(slot0, slot1)
	slot0.feastShips[slot1] = nil
end

slot0_0.AddShip = function(slot0, slot1)
	slot0.feastShips[slot1.tid] = slot1
end

slot0_0.SetRefreshTime = function(slot0, slot1)
	slot0.refreshTime = slot1
end

slot0_0.ShouldRandomShips = function(slot0)
	local slot1
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	return slot0.refreshTime < slot1 and pg.TimeMgr.GetInstance():DiffDay(slot0.refreshTime, slot1) > 0
end

slot0_0.GetMapSize = function(slot0)
	slot3 = BackYardConst.MAX_FEAST_MAP_SIZE

	return Vector4(0, 0, slot3.x, slot3.y)
end

slot0_0.GetPutFurnitureList = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot4 = FeastThemeTemplate.New({
		id = -1,
		furniture_put_list = require("GameCfg.backyardTheme.theme_feast").furnitures or {}
	}, 1, slot0:GetMapSize())
	slot5 = slot4 and slot4:GetAllFurniture() or {}

	for slot9, slot10 in pairs(slot5) do
		table.insert(slot2, slot10)
	end

	table.sort(slot2, BackyardThemeFurniture._LoadWeight)

	return slot2
end

slot0_0.GetBayShipOnFloor = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.feastShips) do
		table.insert(slot2, slot7)
	end

	return slot2
end

return slot0_0
