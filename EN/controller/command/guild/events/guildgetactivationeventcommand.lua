slot0 = class("GuildGetActivationEventCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = slot2.force
	slot4_1 = slot2.callback
	slot5_1 = getProxy(GuildProxy)

	if not slot5_1:ShouldFetchActivationEvent() and not slot3 then
		if slot4_1 then
			slot4_1()
		end

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(61005, {
		type = 0
	}, 61006, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = slot0.operation.operation_id
			slot2 = slot5_1:getData()
			slot3 = slot2:GetActiveEvent()

			if slot3 then
				slot3:Deactivate()
			end

			slot2:GetEventById(slot1):Active(slot0.operation)
			slot5_1:AddFetchActivationEventCDTime()
			slot5_1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT_DONE)
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildEvent")
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildBossEvent")

			if slot4_1 then
				slot4_1()
			end
		else
			slot1 = slot5_1:getData()
			slot2 = slot1:GetActiveEvent()

			if slot2 then
				slot2:Deactivate()
			end

			slot5_1:updateGuild(slot1)
			slot0_1:sendNotification(GAME.ON_GUILD_EVENT_END)

			if slot4_1 then
				slot4_1()
			end
		end
	end)
end

return slot0
