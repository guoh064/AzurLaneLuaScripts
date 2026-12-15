slot0 = class("GuildFetchCapitalCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(62024, {
		type = 0
	}, 62025, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()

			slot2:setRefreshCaptialTime()
			slot2:updateCapital(slot0.capital)
			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_REFRESH_CAPITAL_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
