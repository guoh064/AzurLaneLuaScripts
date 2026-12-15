slot0 = class("GuildJoinMissionCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.shipIds

	if not slot3_1 or #slot4_1 == 0 then
		return
	end

	if not slot0_1:CanFormationMission(slot3_1) then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(61007, {
		event_tid = slot3_1,
		ship_ids = slot4_1
	}, 61008, function (slot0)
		local slot1, slot2, slot4
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()
			slot4 = slot2:GetActiveEvent():GetMissionById(slot3_1)

			slot4:UpdateFleet(slot4:GetCanFormationIndex(), slot4_1)
			slot4:UpdateFormationTime(pg.TimeMgr.GetInstance():GetServerTime())
			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_JOIN_MISSION_DONE, {
				id = slot3_1
			})
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildEvent")
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
