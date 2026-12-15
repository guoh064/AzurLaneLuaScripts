slot0 = class("IslandSendDressColorCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.dress_id
	slot5_1 = slot2.color_id
	slot6_1 = getProxy(IslandProxy)
	slot6_1 = slot6_1:GetIsland()
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21628, {
		id = slot3_1,
		dress_id = slot4_1,
		color_id = slot5_1
	}, 21629, function (slot0)
		if slot0.result == 0 then
			if slot3_1 == 0 then
				slot6_1:GetDressUpAgency():AddDressColor(slot4_1, slot5_1)
			end

			slot0_1:sendNotification(GAME.ISLAND_BUY_ROLE_DRESS_COLOR_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
