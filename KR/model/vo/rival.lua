local slot0_0
slot0_0 = class("Rival", import(".PlayerAttire"))

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2, slot8
	slot0_0.super.Ctor(slot0_1, slot1)

	slot0_1.id = slot1.id
	slot0_1.level = slot1.level
	slot0_1.name = slot1.name
	slot0_1.score = slot1.score or 0
	slot0_1.rank = slot1.rank
	slot0_1.vanguardShips = {}
	slot0_1.mainShips = {}

	slot2 = function(slot0)
		if slot0:getTeamType() == TeamType.Vanguard then
			table.insert(slot0_1.vanguardShips, slot0)
		elseif slot0:getTeamType() == TeamType.Main then
			table.insert(slot0_1.mainShips, slot0)
		end
	end

	for slot6, slot7 in ipairs(slot1.vanguard_ship_list) do
		slot8 = RivalShip.New(slot7)
		slot8.isRival = true

		slot2(slot8)
	end

	for slot6, slot7 in ipairs(slot1.main_ship_list) do
		slot8 = RivalShip.New(slot7)
		slot8.isRival = true

		slot2(slot8)
	end

	slot0_1.score = slot0_1.score + SeasonInfo.INIT_POINT
end

slot0_0.getPainting = function(slot0)
	local slot1, slot3
	slot1 = pg.ship_skin_template[slot0.skinId]
	slot2 = nil

	if slot1 then
		if not HXSet.isHx() then
			slot2 = slot1.painting
		else
			slot3 = slot1.painting_hx
			slot2 = slot3 ~= "" and slot1.painting_hx or slot1.painting
		end
	end

	return slot2 or "unknown"
end

slot0_0.getShips = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.vanguardShips) do
		table.insert(slot1, slot6)
	end

	for slot5, slot6 in ipairs(slot0.mainShips) do
		table.insert(slot1, slot6)
	end

	return slot1
end

slot0_0.GetGearScoreSum = function(slot0, slot1)
	local slot3
	slot2 = nil

	if slot1 == "main" then
		slot2 = slot0.mainShips
	elseif slot1 == "vanguard" then
		slot2 = slot0.vanguardShips
	end

	slot3 = 0

	for slot7, slot8 in ipairs(slot2) do
		slot3 = slot3 + slot8:getShipCombatPower()
	end

	return slot3
end

return slot0_0
