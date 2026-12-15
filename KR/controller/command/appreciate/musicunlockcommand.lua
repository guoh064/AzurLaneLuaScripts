slot0 = class("MusicUnlockCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.musicID
	slot4_1 = slot2.unlockCBFunc
	slot5_1 = getProxy(AppreciateProxy)
	slot6_1 = getProxy(BagProxy)
	slot7_1 = getProxy(PlayerProxy)
	slot8_1 = slot7_1:getData()

	for slot13, slot14 in pairs(slot5_1:getMusicUnlockMaterialByID(slot3_1)) do
		if slot14.type == DROP_TYPE_RESOURCE then
			if slot8_1:getResById(slot14.id) < slot14.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return
			end
		elseif slot14.type == DROP_TYPE_ITEM and slot6_1:getItemCountById(slot14.id) < slot14.count then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

			return
		end
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(17503, {
		id = slot3_1
	}, 17504, function (slot0)
		if slot0.result == 0 then
			slot5_1:addMusicIDToUnlockList(slot3_1)

			for slot5, slot6 in pairs(slot5_1:getMusicUnlockMaterialByID(slot3_1)) do
				if slot6.type == DROP_TYPE_RESOURCE then
					slot8_1:consume({
						[id2res(slot6.id)] = slot6.count
					})
					slot7_1:updatePlayer(slot8_1)
				elseif slot6.type == DROP_TYPE_ITEM then
					slot6_1:removeItemById(slot6.id, slot6.count)
				end
			end

			if slot4_1 then
				slot4_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips("UnLock Fail, Code:" .. tostring(slot0.result))
		end
	end)
end

return slot0
