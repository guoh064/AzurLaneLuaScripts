slot0 = class("SellItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.items
	slot4_1 = slot2.callback
	slot5_1 = getProxy(BagProxy)

	for slot9, slot10 in pairs(slot3_1) do
		if slot5_1:getItemCountById(slot10.id) < slot10.count then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot5_1:RawGetItemById(slot10.id):getConfig("name")))

			if slot4_1 then
				slot4_1(false)
			end

			return
		end
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(15008, {
		item_list = slot3_1
	}, 15009, function (slot0)
		local slot1, slot8
		if slot0.result == 0 then
			for slot4, slot5 in pairs(slot3_1) do
				reducePlayerOwn(Drop.Create({
					DROP_TYPE_ITEM,
					slot5.id,
					slot5.count
				}))
			end

			slot1 = {}

			for slot6, slot7 in pairs(slot5_1:GetSellingPrice(slot3_1)) do
				slot8 = Drop.Create(slot7)

				if slot8.count > 0 then
					addPlayerOwn(slot8)
					table.insert(slot1, slot8)
				end
			end

			slot0_1:sendNotification(GAME.SELL_ITEM_DONE, {
				awards = slot1
			})

			if slot4_1 then
				slot4_1(slot1)
			end
		else
			if slot4_1 then
				slot4_1(nil)
			end

			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
