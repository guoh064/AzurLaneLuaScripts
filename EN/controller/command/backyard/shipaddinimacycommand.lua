slot0 = class("ShipAddInimacyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(19011, {
		id = slot2_1
	}, 19012, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(BayProxy):getShipById(slot2_1)
			slot2 = getProxy(DormProxy)
			slot3 = slot2:getRawData()
			slot4, slot5 = slot3:HarvestInimacyAndMoney(slot2_1)

			slot2:updateDrom(slot3, BackYardConst.DORM_UPDATE_TYPE_SHIP)

			if inimacy == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_getResource_emptry"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_shipAddInimacy_ok", slot1:getName()))
			end

			slot0_1:sendNotification(GAME.BACKYARD_ADD_INTIMACY_DONE, {
				id = slot2_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("backyard_shipAddInimacy", slot0.result))
		end
	end)
end

return slot0
