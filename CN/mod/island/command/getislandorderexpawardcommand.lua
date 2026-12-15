slot0 = class("GetIslandOrderExpAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.level
	slot4_1 = slot2.callback
	slot5_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	if not slot5_1:CanGetAward(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_order_not_get_award"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21412, {
		lv = slot3_1
	}, 21413, function (slot0)
		if slot0.result == 0 then
			slot5_1:UpdateGotAwardList(slot3_1)
			slot0_1:sendNotification(GAME.ISLAND_GET_ORDER_EXP_AWARD_DONE, {
				dropData = IslandDropHelper.AddItems(slot0),
				callback = slot4_1,
				level = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
