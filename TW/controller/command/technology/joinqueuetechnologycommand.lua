slot0 = class("JoinQueueTechnologyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot7, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.pool_id
	slot5_1 = getProxy(TechnologyProxy)

	if TechnologyConst.QUEUE_TOTAL_COUNT <= #slot5_1.queue then
		return
	end

	slot6 = slot5_1:getTechnologyById(slot3_1)

	if not slot6 or not slot6:isActivate() or not slot6:finishCondition() or slot6:isCompleted() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63013, {
		tech_id = slot3_1,
		refresh_id = slot4
	}, 63014, function (slot0)
		if slot0.result == 0 then
			slot5_1:moveTechnologyToQueue(slot3_1)
			slot5_1:updateTechnologys(slot0.refresh_list)
			slot0_1:sendNotification(GAME.JOIN_QUEUE_TECHNOLOGY_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_queue_in_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_stop_erro") .. slot0.result)
		end
	end)
end

return slot0
