slot0 = class("GetGuildInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()

	if not getProxy(GuildProxy):getRawData() and not getProxy(GuildProxy).isFetchMainInfo then
		slot3 = pg.ConnectionMgr.GetInstance()

		slot3:Send(60037, {
			type = 0
		}, 60000, function (slot0)
			getProxy(GuildProxy).isFetchMainInfo = true

			slot0_1:sendNotification(GAME.GET_GUILD_INFO_DONE)
		end)
	else
		slot0_1:sendNotification(GAME.GET_GUILD_INFO_DONE)
	end
end

return slot0
