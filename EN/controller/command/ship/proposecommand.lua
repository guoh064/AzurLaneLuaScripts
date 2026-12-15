slot0 = class("ProposeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot1:getBody().shipId
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot4_1:getShipById(slot3_1)

	if not slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3_1))

		return
	end

	slot6_1 = getProxy(BagProxy)

	if slot5_1:getProposeType() == "imas" then
		slot7_1 = ITEM_ID_FOR_PROPOSE_IMAS

		if not slot7_1 then
			slot7_1 = ITEM_ID_FOR_PROPOSE
		end
	end

	if slot6_1:getItemCountById(slot7_1) < 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(12032, {
		ship_id = slot3_1
	}, 12033, function (slot0)
		local slot3, slot4
		if slot0.result == 0 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_PROPOSE_SHIP, slot5_1.groupId)
			slot6_1:removeItemById(slot7_1, 1)

			slot5_1.propose = true
			slot5_1.proposeTime = slot0.time

			if not slot5_1:IsLocked() then
				slot5_1:SetLockState(Ship.LOCK_STATE_LOCK)
				slot4_1:updateShip(slot5_1)
				slot0_1:sendNotification(GAME.UPDATE_LOCK_DONE, slot5_1)
			else
				slot4_1:updateShip(slot5_1)
			end

			getProxy(CollectionProxy).shipGroups[slot5_1.groupId]:updateMarriedFlag()

			slot3 = getProxy(PlayerProxy)
			slot4 = slot3:getData()

			slot4:SetProposeShipId(slot3_1)
			slot3:updatePlayer(slot4)
			slot0_1:sendNotification(GAME.PROPOSE_SHIP_DONE, {
				ship = slot5_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_proposeShip", slot0.result))
		end
	end)
end

return slot0
