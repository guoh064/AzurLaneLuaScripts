slot0 = class("AuctionGameInitCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()

	if getProxy(AuctionGameBaseProxy):GetNeedInitFlag() == false then
		existCall(slot2_1.callback)

		return
	end

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23430, {
		arg = 1
	}, 23431, function (slot0)
		local slot1
		slot1 = getProxy(AuctionGameBaseProxy)

		slot1:UpdateData(slot0)
		slot1:SetNeedInitFlag(false)
		existCall(slot2_1.callback)
		slot0_1:sendNotification(ActivityProxy.UPDATED_TIP)
	end)
end

return slot0
