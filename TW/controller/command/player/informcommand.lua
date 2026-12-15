slot0 = class("InformCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.playerId
	slot4 = slot2.info
	slot5_1 = slot2.content

	if not slot3_1 or not slot4 or not slot5_1 then
		return
	end

	if getProxy(PlayerProxy):getRawData().level < 20 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("inform_level_limit"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(50111, {
		id = slot3_1,
		info = slot4,
		content = slot5_1
	}, 50112, function (slot0)
		if slot0.result == 0 then
			table.insert(getProxy(ChatProxy).informs, slot3_1 .. slot5_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("inform_sueecss"))
			slot0_1:sendNotification(GAME.INFORM_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("inform_failed"))
		end
	end)
end

return slot0
