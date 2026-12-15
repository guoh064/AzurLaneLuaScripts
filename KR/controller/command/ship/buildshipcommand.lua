slot0 = class("BuildShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot8, slot9, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.buildId
	slot4_1 = slot2.count
	slot4_1 = slot4_1 or 1
	slot5_1 = slot2.isTicket
	slot6, slot7, slot8 = BuildShip.canBuildShipByBuildId(slot3_1, slot4_1, slot5_1)

	if not slot6 then
		if slot8 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_1"), ChargeScene.TYPE_ITEM, slot8)
		else
			pg.TipsMgr.GetInstance():ShowTips(slot7)
		end

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(12002, {
		id = slot3_1,
		count = slot4_1,
		costtype = slot5_1 and 1 or 0
	}, 12003, function (slot0)
		local slot1, slot2, slot3, slot4
		if slot0.result == 0 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_SHIP, slot4_1)

			slot1 = pg.ship_data_create_material[slot3_1]

			if slot5_1 then
				slot2 = getProxy(ActivityProxy)
				slot3 = slot2:getBuildFreeActivityByBuildId(slot3_1)
				slot3.data1 = slot3.data1 - slot4_1

				slot2:updateActivity(slot3)
			else
				getProxy(BagProxy):removeItemById(slot1.use_item, slot1.number_1 * slot4_1)

				slot3 = getProxy(PlayerProxy)
				slot4 = slot3:getData()

				slot4:consume({
					gold = slot1.use_gold * slot4_1
				})
				slot3:updatePlayer(slot4)
			end

			slot2 = getProxy(BuildShipProxy)

			if slot1.exchange_count > 0 then
				slot2:changeRegularExchangeCount(slot4_1 * slot1.exchange_count)
			end

			for slot6, slot7 in ipairs(slot0.build_info) do
				slot2:addBuildShip(BuildShip.New(slot7))
			end

			slot0_1:sendNotification(GAME.BUILD_SHIP_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_buildShipMediator_startBuild"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_buildShip_error", slot0.result))
		end
	end)
end

return slot0
