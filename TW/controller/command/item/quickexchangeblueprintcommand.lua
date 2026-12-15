slot0 = class("QuickExchangeBlueprintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(BagProxy)
	slot4_1 = {}
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(15012, {
		use_list = slot2_1
	}, 15013, function (slot0)
		local slot6
		for slot4, slot5 in ipairs(slot0.ret_list) do
			if slot5.result == 0 then
				slot6 = slot2_1[slot4]

				slot3_1:removeItemById(slot6.id, slot6.count)

				slot4_1 = table.mergeArray(slot4_1, PlayerConst.addTranDrop(slot5.drop_list))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			end
		end

		slot0_1:sendNotification(GAME.QUICK_EXCHANGE_BLUEPRINT_DONE, slot4_1)
	end)
end

return slot0
