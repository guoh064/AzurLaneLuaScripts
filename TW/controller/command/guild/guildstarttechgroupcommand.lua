slot0 = class("GuildStartTechGroupCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot7
	slot3 = slot1:getBody().id
	slot5 = getProxy(GuildProxy):getData()

	if not slot5 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	if not slot5:CanCancelTech() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_cancel_only_once_pre_day"))

		return
	end

	slot6 = slot5:getTechnologyGroupById(slot3)

	if not slot6 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_not_exist_tech"))

		return
	end

	if slot6:isMaxLevel() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_is_max_level"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(62020, {
		id = slot6.pid
	}, 62021, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.GUILD_START_TECH_TASK_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
