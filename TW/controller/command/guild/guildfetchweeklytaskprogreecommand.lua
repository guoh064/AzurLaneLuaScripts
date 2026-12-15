slot0 = class("GuildFetchWeeklyTaskProgreeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)
	slot4 = slot3_1:getRawData()

	if not slot4 then
		return
	end

	slot5_1 = slot4:getWeeklyTask()

	if not slot5_1 or slot5_1:getState() ~= GuildTask.STATE_ONGOING then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(62022, {
		type = 0
	}, 62023, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot3_1:getRawData()
			slot5_1 = slot1:getWeeklyTask()

			slot5_1:updateProgress(slot0.progress)
			slot3_1:updateGuild(slot1)
			slot1:setRefreshWeeklyTaskProgressTime()
			slot0_1:sendNotification(GAME.GUILD_WEEKLY_TASK_PROGREE_UPDATE_DONE)

			if slot5_1:getState() ~= slot5_1:getState() then
				slot0_1:sendNotification(GAME.GUILD_REFRESH_CAPITAL)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
