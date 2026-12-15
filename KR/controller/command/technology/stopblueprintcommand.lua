slot0 = class("StopBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.callback
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getBluePrintById(slot3)

	if not slot6_1 then
		return
	end

	if not slot6_1:isDeving() and not slot6_1:isFinished() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63206, {
		blueprint_id = slot3
	}, 63207, function (slot0)
		if slot0.result == 0 then
			slot6_1:updateStartUpTime(pg.TimeMgr.GetInstance():GetServerTime() - slot6_1.startTime)
			slot6_1:reset()
			slot5_1:updateBluePrint(slot6_1)
			slot0_1:sendNotification(GAME.STOP_BLUEPRINT_DONE, {
				id = slot6_1.id
			})

			if slot4_1 then
				slot4_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_stop_erro") .. slot0.result)
		end
	end)
end

return slot0
