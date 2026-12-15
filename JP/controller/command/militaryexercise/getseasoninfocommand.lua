slot0 = class("GetSeasonInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(18001, {
		type = 0
	}, 18002, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1 = SeasonInfo.New(slot0)
		slot2 = getProxy(MilitaryExerciseProxy)

		if slot2:getData() then
			slot2:updateSeasonInfo(slot1)
		else
			slot2:addSeasonInfo(slot1)
		end

		slot3 = getProxy(PlayerProxy)
		slot4 = slot3:getData()

		slot4:updateScoreAndRank(slot1.score, slot1.rank)
		slot3:updatePlayer(slot4)
		slot0_1:sendNotification(GAME.GET_SEASON_INFO_DONE, slot1)
	end)
end

return slot0
