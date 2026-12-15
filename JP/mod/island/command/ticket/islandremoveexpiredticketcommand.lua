slot0 = class("IslandRemoveExpiredTicketCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.tickets
	slot4_1 = slot2.callback
	slot5_1 = {}

	for slot9, slot10 in ipairs(slot3_1) do
		table.insert(slot5_1, {
			speed_id = slot10.id,
			end_time = slot10.endTime
		})
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21425, {
		ticket_keys = slot5_1
	}, 21426, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetTicketAgency()

			for slot5, slot6 in ipairs(slot5_1) do
				slot1:RemoveTicket(slot6.speed_id, slot6.end_time)
			end

			slot0_1:sendNotification(GAME.ISLAND_REMOVE_EXPIRED_TICKET_DONE, {
				tickets = slot3_1,
				callback = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
