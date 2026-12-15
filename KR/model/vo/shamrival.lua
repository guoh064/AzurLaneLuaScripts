local slot0_0
slot0_0 = class("ShamRival", import(".Rival"))

slot0_0.Ctor = function(slot0_1, slot1)
	slot0_0.super.super.Ctor(slot0_1, slot1)

	slot0_1.id = slot1.id
	slot0_1.level = slot1.level
	slot0_1.name = slot1.name
	slot0_1.vanguardShips = {}
	slot0_1.mainShips = {}

	_.each(slot1.ship_list, function (slot0)
		local slot1, slot2
		slot1 = Ship.New(slot0)
		slot2 = slot1:getTeamType()

		if slot2 == TeamType.Vanguard then
			table.insert(slot0_1.vanguardShips, slot1)
		elseif slot2 == TeamType.Main then
			table.insert(slot0_1.mainShips, slot1)
		end
	end)
end

return slot0_0
