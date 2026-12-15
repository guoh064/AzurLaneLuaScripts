slot0 = class("GetGuildBossRankCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(61029, {
		type = 0
	}, 61030, function (slot0)
		local slot1, slot2, slot3, slot9
		slot1 = getProxy(GuildProxy)
		slot2 = slot1:getRawData()
		slot3 = {}

		for slot7, slot8 in ipairs(slot0.list) do
			slot9 = slot2:getMemberById(slot8.user_id)

			if slot9 then
				table.insert(slot3, {
					name = slot9.name,
					damage = slot8.damage
				})
			end
		end

		slot1:UpdateBossRank(slot3)
		slot1:UpdateBossRankRefreshTime(pg.TimeMgr.GetInstance():GetServerTime())

		if slot3_1 then
			slot3_1()
		end

		slot0_1:sendNotification(GAME.GET_GUILD_BOSS_RANK_DONE)
	end)
end

return slot0
