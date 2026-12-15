slot0 = class("BuildShipImmediatelyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot4, slot7, slot8, slot2_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.type or 1
	slot5_1 = getProxy(BuildShipProxy)
	slot4 = underscore.filter(slot2_1.pos_list, function (slot0)
		return slot5_1:getBuildShip(slot0).state ~= BuildShip.FINISH
	end)

	if #slot4 == 0 then
		existCall(slot2_1.callback)

		return
	end

	slot6_1 = getProxy(BagProxy)
	slot7 = slot6_1:getItemCountById(ITEM_ID_EQUIP_QUICK_FINISH)

	if slot7 == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	else
		slot4 = underscore.slice(slot4, 1, slot7)
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(12008, {
		type = slot3,
		pos_list = slot4
	}, 12009, function (slot0)
		local slot1
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.pos_list) do
			slot6_1:removeItemById(ITEM_ID_EQUIP_QUICK_FINISH, 1)
			slot5_1:getBuildShip(slot6):finish()
			slot5_1:finishBuildShip(slot6)
		end

		if slot0.result == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_speedUp") .. i18n("word_succeed"))
			slot0_1:sendNotification(GAME.BUILD_SHIP_IMMEDIATELY_DONE)
			existCall(slot2_1.callback)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_buildShipImmediately", slot0.result))
		end
	end)
end

return slot0
