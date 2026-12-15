slot0 = class("UpdateShipLockCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ship_id_list
	slot4_1 = slot2.is_locked
	slot5_1 = slot2.callback

	slot6 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(12022, {
			ship_id_list = slot3_1,
			is_locked = slot4_1
		}, 12023, function (slot0)
			local slot1, slot2, slot8
			if slot0.result == 0 then
				slot1 = getProxy(BayProxy)
				slot2 = nil

				if slot4_1 == Ship.LOCK_STATE_LOCK then
					slot2 = "ship_updateShipLock_ok_lock"
				elseif slot4_1 == Ship.LOCK_STATE_UNLOCK then
					slot2 = "ship_updateShipLock_ok_unlock"
				end

				for slot6, slot7 in ipairs(slot3_1) do
					slot8 = slot1:getShipById(slot7)

					slot8:SetLockState(slot4_1)
					slot1:updateShip(slot8)
					slot0_1:sendNotification(GAME.UPDATE_LOCK_DONE, slot8)
					pg.TipsMgr.GetInstance():ShowTips(i18n(slot2, slot8:getName()))
				end

				if slot5_1 then
					slot5_1()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_updateShipLock", slot0.result))
			end
		end)
	end

	if slot4_1 == Ship.LOCK_STATE_UNLOCK then
		slot7 = pg.SecondaryPWDMgr

		slot7:LimitedOperation(slot7.UNLOCK_SHIP, slot2.ship_id_list, slot6)
	else
		slot6()
	end
end

return slot0
