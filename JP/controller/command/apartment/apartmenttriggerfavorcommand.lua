slot0 = class("ApartmentTriggerFavorCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4_1 = slot2.triggerId
	slot5_1 = getProxy(ApartmentProxy)
	slot6_1 = slot5_1:getApartment(slot3_1)
	slot7 = pg.dorm3d_favor_trigger[slot4_1]

	if slot7.is_repeat == 0 and slot6_1.triggerCountDic[slot4_1] > 0 or slot5_1.stamina < slot7.is_daily_max then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(28003, {
		ship_group = slot3_1,
		trigger_id = slot4_1
	}, 28004, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1, slot2 = slot5_1:triggerFavor(slot3_1, slot4_1)

			slot0_1:sendNotification(GAME.APARTMENT_TRIGGER_FAVOR_DONE, {
				triggerId = slot4_1,
				cost = slot2,
				delta = slot1,
				apartment = slot6_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
