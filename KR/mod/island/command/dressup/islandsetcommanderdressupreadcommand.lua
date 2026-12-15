slot0 = class("IslandSetCommanderDressupReadCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().dress_List
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21621, {
		dress_id = slot3_1
	}, 21622, function (slot0)
		local slot2
		if slot0.result == 0 then
			slot2 = getProxy(IslandProxy):GetIsland():GetDressUpAgency()

			for slot6, slot7 in ipairs(slot3_1) do
				slot2:SetDressHasRead(slot7)
			end

			slot0_1:sendNotification(GAME.ISLAND_SEND_COMMANDER_DRESS_READ_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
