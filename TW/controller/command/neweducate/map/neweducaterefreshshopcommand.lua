slot0 = class("NewEducateRefreshShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot8, slot4_1, slot5_1, slot7_1
	slot3 = slot1:getBody().id

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot4_1 = getProxy(NewEducateProxy):GetCurChar()
	slot5_1 = slot4_1:GetResByType(NewEducateChar.RES_TYPE.REFRESH_SHOP)
	slot6 = slot4_1:GetResByType(NewEducateChar.RES_TYPE.MONEY)
	slot7_1 = pg.gameset.child2_shop_refresh_price.key_value

	if slot5_1 <= 0 and slot6 < slot7_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(29072, {
		id = slot3
	}, 29073, function (slot0)
		local slot3
		if slot0.result == 0 then
			slot3 = getProxy(NewEducateProxy)

			slot3:Cost({
				type = NewEducateConst.DROP_TYPE.RES,
				id = slot5_1 > 0 and slot4_1:GetResIdByType(NewEducateChar.RES_TYPE.REFRESH_SHOP) or slot4_1:GetResIdByType(NewEducateChar.RES_TYPE.MONEY),
				number = slot5_1 > 0 and 1 or slot7_1
			})
			getProxy(NewEducateProxy):GetCurChar():GetFSM():GetState(NewEducateFSM.SYSTEM.MAP):OnRefreshShopDone(slot0.shops, slot5_1 <= 0)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_SHOP_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_RefreshShop_Error: " .. slot0.result)
		end
	end)
end

return slot0
