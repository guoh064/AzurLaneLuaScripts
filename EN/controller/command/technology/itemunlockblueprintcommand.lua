slot0 = class("ItemUnlockBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.itemId
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getBluePrintById(slot3)
	slot7_1 = getProxy(BagProxy)

	if not slot6_1 or not slot7_1:getItemCountById(slot4_1) then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(63214, {
		group = slot3,
		itemid = slot4_1
	}, 63215, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = Ship.New(slot0.ship)

			getProxy(BayProxy):addShip(slot1)
			slot6_1:unlock(slot1.id)
			slot5_1:updateBluePrint(slot6_1)
			slot7_1:removeItemById(slot4_1, 1)
			slot0_1:sendNotification(GAME.ITEM_LOCK_SHIP_BLUPRINT_DONE, {
				ship = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("printblue_build_erro") .. slot0.result)
		end
	end)
end

return slot0
