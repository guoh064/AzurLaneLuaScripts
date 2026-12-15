slot0 = class("IslandSetOrderTendencyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().value
	slot4_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	if slot4_1:GetTendency() == slot3_1 then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21410, {
		type = slot3_1
	}, 21411, function (slot0)
		if slot0.result == 0 then
			slot4_1:SetTendency(slot3_1)
			slot0_1:sendNotification(GAME.ISLAND_SET_ORDER_TENDENCY_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
