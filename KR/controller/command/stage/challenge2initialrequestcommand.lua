slot0 = class("Challenge2InitialRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot8, slot10, slot11, slot17, slot3_1
	slot3_1 = slot1:getBody().mode
	slot5 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)
	slot8 = getProxy(FleetProxy):getActivityFleets()[slot5.id]
	slot10 = {}

	for slot14, slot15 in pairs({
		[slot3_1 + 1] = slot8[slot3_1 + 1],
		[slot3_1 + 11] = slot8[slot3_1 + 11]
	}) do
		if slot15 then
			local slot16_1
			slot16_1 = {}

			_.each(slot15.vanguardShips, function (slot0)
				slot16_1[#slot16_1 + 1] = slot0
			end)
			_.each(slot15.mainShips, function (slot0)
				slot16_1[#slot16_1 + 1] = slot0
			end)
			_.each(slot15.subShips, function (slot0)
				slot16_1[#slot16_1 + 1] = slot0
			end)

			slot17 = {}

			for slot21, slot22 in pairs(slot15.commanderIds) do
				table.insert(slot17, {
					pos = slot21,
					id = slot22
				})
			end

			table.insert(slot10, {
				id = slot14,
				ship_list = slot16_1,
				commanders = slot17
			})
		end
	end

	if not slot5 or slot5:isEnd() then
		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(24002, {
		activity_id = slot5.id,
		group_list = slot10,
		mode = slot3_1
	}, 24003, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.CHALLENGE2_INFO, {
				callback = function ()
					slot0_1:sendNotification(GAME.CHALLENGE2_INITIAL_DONE, {
						mode = slot3_1
					})
				end
			})
		end
	end)
end

return slot0
