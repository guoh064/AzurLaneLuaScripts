slot0 = class("EditActivityFleetCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot12
	slot2 = slot1:getBody()
	slot3 = slot2.actID
	slot5 = {}

	for slot9, slot10 in pairs(slot2.fleets) do
		local slot11_1
		slot11_1 = {}

		_.each(slot10.vanguardShips, function (slot0)
			slot11_1[#slot11_1 + 1] = slot0
		end)
		_.each(slot10.mainShips, function (slot0)
			slot11_1[#slot11_1 + 1] = slot0
		end)
		_.each(slot10.subShips, function (slot0)
			slot11_1[#slot11_1 + 1] = slot0
		end)

		slot12 = {}

		for slot16, slot17 in pairs(slot10.commanderIds) do
			table.insert(slot12, {
				pos = slot16,
				id = slot17
			})
		end

		table.insert(slot5, {
			id = slot9,
			ship_list = slot11_1,
			commanders = slot12
		})
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11204, {
		activity_id = slot3,
		group_list = slot5
	}, 11205, function (slot0)
		if slot0.result == 0 then
			-- Nothing
		end
	end)
end

return slot0
