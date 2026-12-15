slot0 = class("IslandExchangeLureCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.lureId
	slot4_1 = slot2.fishPointId
	slot5_1 = slot2.callback
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21064, {
		bait_id = slot3_1
	}, 21065, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetFishingAgency()

			if slot4_1 then
				pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandFishingChangeLure(slot4_1, slot1:GetBaitId(), slot3_1))
			end

			slot1:UpdateBaitId(slot3_1)

			if slot5_1 then
				slot5_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
