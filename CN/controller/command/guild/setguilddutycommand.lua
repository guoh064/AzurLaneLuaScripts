slot0 = class("SetGuildDutyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.playerId
	slot4_1 = slot2.dutyId

	if not slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_duty_id_is_null"))

		return
	end

	if not slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_player_is_null"))

		return
	end

	slot6 = getProxy(GuildProxy):getData()

	if slot4_1 == GuildConst.DUTY_DEPUTY_COMMANDER and slot6:getAssistantCount() == slot6:getAssistantMaxCount() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_duty_commder_max_count"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(60012, {
		player_id = slot3_1,
		duty_id = slot4_1
	}, 60013, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()
			slot3 = slot2:getMemberById(slot3_1)

			slot3:setDuty(slot4_1)

			if slot4_1 == GuildConst.DUTY_COMMANDER then
				slot2:getMemberById(getProxy(PlayerProxy):getRawData().id):setDuty(GuildConst.DUTY_ORDINARY)
			end

			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.SET_GUILD_DUTY_DONE, slot3)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_set_duty_sucess"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_setduty_erro", slot0.result))
		end
	end)
end

return slot0
