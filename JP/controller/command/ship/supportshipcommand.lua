slot0 = class("ExchangeShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot8, slot11, slot4_1, slot6_1, slot7_1
	slot3 = slot1:getBody().count
	slot4_1 = getProxy(BagProxy)
	slot5 = slot4_1:getItemById(ITEM_ID_SILVER_HOOK)
	slot6_1 = getProxy(BuildShipProxy):getSupportShipCost() * slot3
	slot7_1 = getProxy(BayProxy)
	slot8 = slot7_1:getShips()

	if getProxy(PlayerProxy):getData():getMaxShipBag() < slot7_1:getShipCount() + slot3 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)

		return
	end

	if slot5 == nil or slot5.count < slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(16100, {
		cnt = slot3
	}, 16101, function (slot0)
		local slot1, slot7
		if slot0.result == 0 then
			slot4_1:removeItemById(ITEM_ID_SILVER_HOOK, slot6_1)

			slot1 = {}

			for slot5, slot6 in ipairs(slot0.ship_list) do
				slot7 = Ship.New(slot6)

				slot7_1:addShip(slot7)
				table.insert(slot1, slot7)
			end

			slot0_1:sendNotification(GAME.SUPPORT_SHIP_DONE, {
				ships = slot1
			})
		elseif slot0.result == 30 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("support_times_limited"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_exchange_erro", slot0.result))
		end
	end)
end

return slot0
