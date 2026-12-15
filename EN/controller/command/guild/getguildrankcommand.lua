slot0 = class("GetGuildRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(GuildProxy)
	slot5_1 = slot4_1:getRawData()
	slot6_1 = {}

	if slot5_1.memberCount < 1 then
		slot4_1:SetRank(slot3_1, slot6_1)
	else
		slot7 = pg.ConnectionMgr.GetInstance()

		slot7:Send(62029, {
			type = slot3_1
		}, 62030, function (slot0)
			local slot11, slot12
			for slot4, slot5 in ipairs(slot0.list) do
				for slot9, slot10 in ipairs(slot5.rankuserinfo) do
					slot11 = slot5_1:getMemberById(slot10.user_id)

					if slot11 then
						slot12 = slot6_1[slot10.user_id]

						if not slot12 then
							slot12 = GuildRank.New(slot10.user_id)

							slot12:SetName(slot11.name)

							slot6_1[slot12.id] = slot12
						end

						slot12:SetScore(slot5.period, slot10.count)
					end
				end
			end

			slot4_1:SetRank(slot3_1, slot6_1)
			slot0_1:sendNotification(GAME.GUILD_GET_RANK_DONE, {
				id = slot3_1,
				list = slot6_1
			})
		end)
	end
end

return slot0
