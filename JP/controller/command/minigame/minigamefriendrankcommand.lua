slot0 = class("MiniGameFriendRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()

	if slot2_1.id == nil then
		return
	end

	slot3_1 = slot2_1.id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(26111, {
		gameid = slot3_1
	}, 26112, function (slot0)
		local slot1
		slot1 = underscore(slot0.ranks):chain():sort(function (slot0, slot1)
			return slot1.score < slot0.score
		end):reduce({}, function (slot0, slot1)
			local slot2
			slot2 = {
				position = #slot0 + 1,
				player_id = slot1.id,
				name = slot1.name,
				score = slot1.score,
				display = slot1.display,
				time_data = slot1.time_data
			}
			slot0[#slot0 + 1] = slot2

			if #slot0 > 1 and slot0[#slot0 - 1].score == slot1.score then
				slot2.position = slot0[#slot0 - 1].position
			end

			return slot0
		end):value()

		getProxy(MiniGameProxy):SetRank(slot3_1, slot1)

		if slot2_1.callback then
			slot2_1.callback(slot1)
		end
	end)
end

return slot0
