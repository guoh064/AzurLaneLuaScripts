slot0 = class("GetShipEvaluationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().shipId
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(99999, {
		shipId = slot3_1
	}, 99999, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.GET_SHIP_EVALUATION_DONE, getProxy(BayProxy):getShipById(slot3_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("get_ship_evaluation", slot0.result))
		end
	end)
end

return slot0
