slot0 = class("GuildGetReportRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot3_1, slot4_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(GuildProxy)
	slot5 = slot4_1:GetReportRankList(slot3_1)

	if slot5 then
		slot0_1:sendNotification(GAME.GET_GUILD_REPORT_RANK_DONE, {
			ranks = slot5
		})
	else
		slot6 = pg.ConnectionMgr.GetInstance()

		slot6:Send(61037, {
			id = slot3_1
		}, 61038, function (slot0)
			local slot1, slot2, slot8
			slot1 = slot4_1:getRawData()
			slot2 = {}

			for slot6, slot7 in ipairs(slot0.list) do
				slot8 = slot1:getMemberById(slot7.user_id)

				if slot8 then
					table.insert(slot2, {
						name = slot8.name,
						damage = slot7.damage
					})
				end
			end

			table.sort(slot2, function (slot0, slot1)
				return slot1.damage < slot0.damage
			end)
			slot4_1:SetReportRankList(slot3_1, slot2)
			slot0_1:sendNotification(GAME.GET_GUILD_REPORT_RANK_DONE, {
				ranks = slot2
			})
		end)
	end
end

return slot0
