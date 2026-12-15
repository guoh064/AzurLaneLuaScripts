slot0 = class("MiniGameShopFlushCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(26154, {
		type = 0
	}, 26155, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(ShopsProxy):getMiniShop()

			slot1:setNextTime(slot0.next_flash_time[1])
			getProxy(ShopsProxy):setMiniShop(slot1)
		end

		if slot3_1 then
			slot3_1(slot0.result == 0)
		end
	end)
end

return slot0
