slot0 = class("StopTechnologyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.pool_id
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getTechnologyById(slot3)

	if not slot6_1 or not slot6_1:isActivate() or slot6_1:isCompleted() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63005, {
		tech_id = slot3,
		refresh_id = slot4
	}, 63006, function (slot0)
		if slot0.result == 0 then
			slot6_1:reset()
			slot5_1:updateTechnology(slot6_1)
			slot0_1:sendNotification(GAME.STOP_TECHNOLOGY_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_stop_erro") .. slot0.result)
		end
	end)
end

return slot0
