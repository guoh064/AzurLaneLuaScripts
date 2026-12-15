slot0 = class("GuildRequestAcceptCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)
	slot4 = slot3_1:getData()

	if slot4:getMaxMember() <= slot4.memberCount then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_member_max_count"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(60020, {
		player_id = slot2_1
	}, 60021, function (slot0)
		if slot0.result == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_new_member_join"))
			slot0_1:sendNotification(GAME.GUIDL_REQUEST_ACCEPT_DONE)
		elseif slot0.result == 4 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_player_in_cd_time"))
		elseif slot0.result == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_player_already_join"))
			slot0_1:sendNotification(GAME.GUIDL_REQUEST_REJECT, slot2_1, true)
		elseif slot0.result == 4305 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tip_grand_fleet_is_frozen"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_accept_erro", slot0.result))
		end

		slot3_1:deleteRequest(slot2_1)
	end)
end

return slot0
