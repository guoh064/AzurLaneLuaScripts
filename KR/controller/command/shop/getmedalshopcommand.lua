slot0 = class("GetMedalShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(16106, {
		type = 0
	}, 16107, function (slot0)
		local slot1, slot2
		slot1 = nil

		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.GET_MEDALSHOP_DONE)

			slot1 = MedalShop.New(slot0)
			slot2 = getProxy(ShopsProxy)

			if slot2.medalShop then
				slot2:UpdateMedalShop(slot1)
			else
				slot2:SetMedalShop(slot1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end

		if slot3_1 then
			slot3_1(slot1)
		end
	end)
end

return slot0
