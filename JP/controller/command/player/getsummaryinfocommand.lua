slot0 = class("GetSummaryInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(26021, {
		act_id = slot1:getBody().activityId
	}, 26022, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = Summary.New(slot0)

			getProxy(PlayerProxy):setSummaryInfo(slot1)
			slot0_1:sendNotification(GAME.GET_PLAYER_SUMMARY_INFO_DONE, Clone(slot1))
		end
	end)
end

return slot0
