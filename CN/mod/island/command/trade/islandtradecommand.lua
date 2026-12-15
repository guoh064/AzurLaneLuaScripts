slot0 = class("IslandTradeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.islandId
	slot4_1 = slot2.op
	slot5_1 = slot2.num
	slot6_1 = slot2.price
	slot7_1 = getProxy(IslandProxy):GetIsland()
	slot8_1 = slot7_1:GetInventoryAgency()
	slot9_1 = slot7_1:GetTradeAgency()

	if slot4_1 == IslandConst.TRADE_PURCHASE then
		if not slot8_1:CanAddItem(IslandItem.PEARL_ID, slot5_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_trade_bag_full_label"))

			return
		end
	elseif slot4_1 == IslandConst.TRADE_SELL and slot9_1:GetCanSellCnt(slot3_1) < slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_trade_sell_failed_label2"))

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(21240, {
		island_id = slot3_1,
		type = slot4_1,
		num = slot5_1
	}, 21241, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0)
			slot2 = {}

			if slot4_1 == IslandConst.TRADE_PURCHASE then
				table.insert(slot2, {
					id = IslandItem.GOLD_ID,
					count = slot5_1 * slot6_1
				})
				slot9_1:UpdateWeekNum(slot5_1)
			elseif slot4_1 == IslandConst.TRADE_SELL then
				if slot3_1 ~= slot7_1.id then
					slot9_1:UpdateSellLimit(slot3_1, slot5_1)
				end

				table.insert(slot2, {
					id = IslandItem.PEARL_ID,
					count = slot5_1
				})
			end

			for slot6, slot7 in ipairs(slot2) do
				slot8_1:RemoveItem(slot7.id, slot7.count)
			end

			slot0_1:sendNotification(GAME.ISLAND_TRADE_DONE, {
				dropData = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
