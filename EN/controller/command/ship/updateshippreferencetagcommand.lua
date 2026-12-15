slot0 = class("UpdateShipPreferenceTagCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.tag
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(12040, {
		ship_id = slot3_1,
		flag = slot4_1
	}, 12041, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(BayProxy)
			slot2 = nil

			if slot4_1 == Ship.PREFERENCE_TAG_COMMON then
				slot2 = "ship_preference_common"
			elseif slot4_1 == Ship.PREFERENCE_TAG_NONE then
				slot2 = "ship_preference_non"
			end

			slot3 = slot1:getShipById(slot3_1)

			slot3:SetPreferenceTag(slot4_1)
			slot1:updateShip(slot3)
			slot0_1:sendNotification(GAME.UPDATE_PREFERENCE_DONE, slot3)
			pg.TipsMgr.GetInstance():ShowTips(i18n(slot2, slot3:getName()))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_updateShipLock", slot0.result))
		end
	end)
end

return slot0
