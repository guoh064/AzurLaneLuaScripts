slot0 = class("GuildBuySupplyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot7
	slot2 = slot1:getBody()
	slot4 = getProxy(GuildProxy):getData()

	if not slot4 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	if not GuildMember.IsAdministrator(slot4:getSelfDuty()) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_op_only_administrator"))

		return
	end

	if slot4:getCapital() < slot4:getSupplyConsume() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(62007, {
		type = 0
	}, 62008, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.GUILD_BUY_SUPPLY_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
