slot0 = class("IslandSetAccessAuthorityCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.openList
	slot4_1 = slot2.closeList
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21002, {
		open_flag = slot3_1,
		close_flag = slot4_1
	}, 21003, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetAccessAgency()

			for slot5, slot6 in ipairs(slot4_1) do
				slot1:RemoveOpenFlag(slot6)
			end

			for slot5, slot6 in ipairs(slot3_1) do
				slot1:AddOpenFlag(slot6)
			end

			slot0_1:sendNotification(GAME.ISLAND_SET_ACCESS_TYPE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.ret)
		end
	end)
end

return slot0
