slot0 = class("FetchEvaluationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot2_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3 = pg.TimeMgr.GetInstance():GetServerTime()
	slot4_1 = getProxy(CollectionProxy)
	slot5_1 = slot4_1:getShipGroup(slot2_1)

	if not slot5_1 then
		return
	end

	assert(slot5_1, "shipGroup is nil" .. slot2_1)

	if ShipGroup.REQ_INTERVAL < slot3 - slot5_1.lastReqStamp then
		slot6 = pg.ConnectionMgr.GetInstance()

		slot6:Send(17101, {
			ship_group_id = slot2_1
		}, 17102, function (slot0)
			local slot1
			slot1 = slot0.ship_discuss

			if slot1 and slot1.ship_group_id == slot2_1 then
				if slot5_1 then
					slot5_1.evaluation = ShipEvaluation.New(slot1)
					slot5_1.lastReqStamp = pg.TimeMgr.GetInstance():GetServerTime()

					slot4_1:updateShipGroup(slot5_1)
					slot0_1:sendNotification(GAME.FETCH_EVALUATION_DONE, slot2_1)
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("fetch_ship_eva", slot0.result))
			end
		end)
	elseif slot5_1.evaluation then
		slot0_1:sendNotification(GAME.FETCH_EVALUATION_DONE, slot2_1)
	end
end

return slot0
