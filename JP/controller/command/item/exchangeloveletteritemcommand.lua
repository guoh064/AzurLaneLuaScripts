slot0 = class("ExchangeLoveLetterItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy)
	slot4_1 = slot3_1:getActivityById(slot2_1.activity_id)

	if not slot4_1 or slot4_1:isEnd() or slot4_1.data1 <= 0 then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 1,
		activity_id = slot2_1.activity_id
	}, 11203, function (slot0)
		local slot6
		if slot0.result == 0 then
			slot4_1 = slot3_1:getActivityById(slot2_1.activity_id)
			slot4_1.data1 = slot4_1.data1 - 1

			slot3_1:updateActivity(slot4_1)

			for slot4, slot5 in ipairs(slot0.award_list) do
				slot6 = Drop.New({
					type = slot5.type,
					id = slot5.id,
					count = slot5.number
				}):getSubClass()

				getProxy(BagProxy):removeItemById(slot6.id, slot6.count, slot6.extra)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_exchange_tip3"))
		elseif slot0.result == 20 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_exchange_tip1"))
		elseif slot0.result == 21 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_exchange_tip2"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
