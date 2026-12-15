slot0 = class("GuildRefreshMissionCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.callback
	slot5 = slot2.force

	if not slot0_1:ExistMission(slot3_1) then
		return
	end

	if not slot0_1:GetMissionById(slot3_1):ShouldRefresh() and not slot5 then
		if slot4_1 then
			slot4_1()
		end

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(61023, {
		event_tid = slot3_1
	}, 61024, function (slot0)
		local slot1, slot2, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()
			slot4 = slot2:GetActiveEvent():GetMissionById(slot3_1)
			slot5 = slot0.event_info

			if not slot5 or slot5.event_id == 0 then
				slot5 = GuildMission.CompleteData2FullData(slot0.completed_info)
			end

			slot4:Flush(slot5, GuildConst.REFRESH_MISSION_TIME)
			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_REFRESH_MISSION_DONE, {
				id = slot4.id
			})
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildEvent")

			if slot4_1 then
				slot4_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
