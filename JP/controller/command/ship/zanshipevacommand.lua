slot0 = class("ZanShipEvaCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4_1 = slot2.evaId
	slot5_1 = slot2.operation
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17105, {
		ship_group_id = slot3_1,
		discuss_id = slot4_1,
		good_or_bad = slot5_1
	}, 17106, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1 = getProxy(CollectionProxy)
		slot2 = slot1:getShipGroup(slot3_1)
		slot3 = nil

		if slot2 then
			slot4 = slot2.evaluation

			if slot4 then
				slot3 = _.detect(slot4.evas, function (slot0)
					return slot0.id == slot4_1
				end)
			end
		end

		if slot0.result == 0 then
			if slot3 then
				if slot5_1 == 0 then
					slot3.good_count = slot3.good_count + 1
				elseif slot5_1 == 1 then
					slot3.bad_count = slot3.bad_count + 1
				end

				slot3.izan = true

				slot2.evaluation:sortEvas()
				slot1:updateShipGroup(slot2)
				slot0_1:sendNotification(CollectionProxy.GROUP_EVALUATION_UPDATE, slot3_1)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("zan_ship_eva_success"))
		elseif slot0.result == 7 then
			if slot3 then
				slot3.izan = true

				slot1:updateShipGroup(slot2)
				slot0_1:sendNotification(CollectionProxy.GROUP_EVALUATION_UPDATE, slot3_1)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("zan_ship_eva_error_7"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("zan_ship_eva", slot0.result))
		end
	end)
end

return slot0
