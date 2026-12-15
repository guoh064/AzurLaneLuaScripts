slot0 = class("ActivityBossExchangeTicketCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot8, slot3_1, slot7_1
	slot3_1 = slot1:getBody().stageId

	if not slot3_1 then
		return
	end

	slot4 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	if not slot4 or slot4:isEnd() then
		return
	end

	slot5 = pg.activity_event_worldboss[slot4:getConfig("config_id")]

	if not slot5 then
		return
	end

	slot7_1 = slot5.ticket

	if getProxy(PlayerProxy):getRawData():getResource(slot7_1) <= 0 then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(11202, {
		cmd = 1,
		activity_id = slot4.id,
		arg1 = slot3_1,
		arg_list = {}
	}, 11203, function (slot0)
		local slot2
		if slot0.result == 0 then
			slot2 = getProxy(PlayerProxy):getRawData()

			slot2:consume({
				[id2res(slot7_1)] = 1
			})
			slot0_1:sendNotification(GAME.ACT_BOSS_NORMAL_UPDATE, {
				num = 1,
				stageId = slot3_1
			})
			slot0_1:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
