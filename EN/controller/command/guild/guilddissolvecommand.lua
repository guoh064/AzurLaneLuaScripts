slot0 = class("GuildDissolveCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)

	if not slot3_1:getData() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(60010, {
		id = slot2
	}, 60011, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot3_1:exitGuild()
			slot0_1:sendNotification(GAME.GUILD_DISSOLVE_DONE)

			slot1 = getProxy(PlayerProxy)
			slot2 = slot1:getData()

			slot2:setGuildWaitTime(pg.TimeMgr.GetInstance():GetServerTime() + 86400)
			slot1:updatePlayer(slot2)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_dissolve_sucess"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_dissolve_erro", slot0.result))
		end
	end)
end

return slot0
