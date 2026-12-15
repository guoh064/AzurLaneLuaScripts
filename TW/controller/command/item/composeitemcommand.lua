slot0 = class("ComposeItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot10, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5_1 = getProxy(BagProxy)
	slot6 = slot5_1:getItemById(slot3_1)

	if slot4_1 == 0 then
		return
	end

	slot7_1 = slot6:getConfig("target_id")
	slot8_1 = slot6:getConfig("compose_number")

	if slot4_1 > slot6.count / slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(15006, {
		id = slot3_1,
		num = slot4_1
	}, 15007, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot5_1:removeItemById(slot3_1, slot4_1 * slot8_1)

			slot1 = Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot7_1,
				count = slot4_1
			})

			slot0_1:sendNotification(GAME.ADD_ITEM, slot1)
			slot0_1:sendNotification(GAME.USE_ITEM_DONE, {
				drops = {
					slot1
				}
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
