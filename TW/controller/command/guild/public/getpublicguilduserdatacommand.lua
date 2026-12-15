slot0 = class("GetPublicGuildUserDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = slot1:getBody()

	seriesAsync({
		function (slot0)
			slot0_1:CreatePublicGuild(slot0)
		end,
		function (slot0)
			slot0_1:InitPublicGuild(slot0)
		end
	}, function ()
		slot0_1:sendNotification(GAME.HANDLE_GUILD_AND_PUBLIC_GUILD_TECH)
		slot0_1:sendNotification(GAME.GET_PUBLIC_GUILD_USER_DATA_DONE)
	end)
end

slot0.CreatePublicGuild = function(slot0, slot1_1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(62100, {
		type = 0
	}, 62101, function (slot0)
		getProxy(GuildProxy):AddPublicGuild(PublicGuild.New(slot0))
		slot1_1()
	end)
end

slot0.InitPublicGuild = function(slot0, slot1_1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(60102, {
		type = 0
	}, 60103, function (slot0)
		getProxy(GuildProxy):GetPublicGuild():InitUser(slot0.user_info)
		slot1_1()
	end)
end

return slot0
