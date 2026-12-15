slot0 = class("GuildFireCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot9, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)
	slot6 = slot3_1:getData()

	if slot6:getDutyByMemberId(slot2_1) <= slot6:getDutyByMemberId(getProxy(PlayerProxy):getData().id) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_fire_duty_limit"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(60014, {
		player_id = slot2_1
	}, 60015, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot3_1:getData()
			slot1 = slot3_1:getData()

			slot1:deleteMember(slot2_1)
			slot3_1:updateGuild(slot1)
			slot0_1:sendNotification(GAME.GUILD_FIRE_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_fire_succeed"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_fire_erro", slot0.result))
		end
	end)
end

return slot0
