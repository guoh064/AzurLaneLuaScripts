slot0 = class("WorldStaminaExchangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot9, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = nowWorld().staminaMgr
	slot5_1, slot6_1, slot7, slot8 = slot4_1:GetExchangeData()
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(33108, {
		type = 1
	}, 33109, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot3_1:getData()

			slot1:consume({
				oil = slot6_1
			})
			slot3_1:updatePlayer(slot1)
			slot4_1:ExchangeStamina(slot5_1, true)
			slot0_1:sendNotification(GAME.WORLD_STAMINA_EXCHANGE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_stamina_exchange_err_", slot0.result))
		end
	end)
end

return slot0
