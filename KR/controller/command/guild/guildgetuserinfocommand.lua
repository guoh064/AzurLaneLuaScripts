slot0 = class("GuildGetUserInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)

	if not slot3_1:getData() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(60102, {
		type = 0
	}, 60103, function (slot0)
		local slot1
		slot1 = slot3_1:getData()

		slot1:updateUserInfo(slot0)
		slot3_1:updateGuild(slot1)
		slot0_1:sendNotification(GAME.GUILD_GET_USER_INFO_DONE)
	end)
end

return slot0
