slot0 = class("GuildQuitCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(60018, {
		id = slot1:getBody()
	}, 60019, function (slot0)
		local slot2, slot3
		if slot0.result == 0 then
			getProxy(GuildProxy):exitGuild()
			slot0_1:sendNotification(GAME.GUILD_QUIT_DONE)

			slot2 = getProxy(PlayerProxy)
			slot3 = slot2:getData()

			slot3:setGuildWaitTime(pg.TimeMgr.GetInstance():GetServerTime() + 86400)
			slot2:updatePlayer(slot3)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_quit_sucess"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_quit_erro", slot0.result))
		end
	end)
end

return slot0
