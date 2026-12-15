slot0 = class("GuildJoinEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(61031, {
		type = 0
	}, 61032, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()

			slot2:GetActiveEvent():IncreaseJoinCnt()
			slot2:getMemberById(getProxy(PlayerProxy):getRawData().id):AddLiveness(pg.guildset.operation_event_guild_active.key_value)
			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.ON_GUILD_JOIN_EVENT_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
