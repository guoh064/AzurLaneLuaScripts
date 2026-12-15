slot0 = class("FragmentSellCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot8, slot14, slot2_1, slot7_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(BagProxy)
	slot5 = getProxy(PlayerProxy):getRawData()
	slot6 = {}
	slot7_1 = {}

	for slot11, slot12 in pairs(slot2_1) do
		if slot3:getItemCountById(slot12.id) < slot12.count then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot12:getConfig("name")))

			return
		end

		slot14 = slot12:getConfig("price")
		slot7_1[slot14[1]] = (slot7_1[slot14[1]] or 0) + slot14[2] * slot12.count

		table.insert(slot6, {
			id = slot12.id,
			count = slot12.count
		})
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(15008, {
		item_list = slot6
	}, 15009, function (slot0)
		local slot1, slot7
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot2_1) do
				reducePlayerOwn(slot5)
			end

			slot1 = {}

			for slot5, slot6 in pairs(slot7_1) do
				slot7 = {
					type = DROP_TYPE_RESOURCE,
					id = slot5,
					count = slot6
				}

				addPlayerOwn(slot7)
				table.insert(slot1, slot7)
			end

			slot0_1:sendNotification(GAME.FRAG_SELL_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
