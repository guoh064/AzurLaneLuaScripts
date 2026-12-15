slot0 = class("ProposeExchangeRingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(BagProxy)
	slot4_1 = pg.gameset.vow_prop_conversion.description

	if slot3_1:getItemCountById(slot4_1[1]) < 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(15010, {
		id = 0
	}, 15011, function (slot0)
		if slot0.result == 0 then
			slot3_1:removeItemById(slot4_1[1], 1)
			slot3_1:addItemById(slot4_1[2], 1)
			slot0_1:sendNotification(GAME.PROPOSE_EXCHANGE_RING_DONE, {
				items = {
					Drop.New({
						count = 1,
						type = DROP_TYPE_ITEM,
						id = slot4_1[2]
					})
				}
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
