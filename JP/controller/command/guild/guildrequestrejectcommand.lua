slot0 = class("GuildRequestRejectCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot1:getType()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(60022, {
		player_id = slot2_1
	}, 60023, function (slot0)
		if slot0.result == 0 then
			getProxy(GuildProxy):deleteRequest(slot2_1)
			slot0_1:sendNotification(GAME.GUIDL_REQUEST_REJECT_DONE)

			if not slot3_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_rejecet_apply_sucess"))
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_reject_erro", slot0.result))
		end
	end)
end

return slot0
