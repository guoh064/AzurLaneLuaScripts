slot0 = class("NewEducateRefreshCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot5_1 = slot2.callback
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29092, {
		id = slot3_1,
		difficulty = slot2.difficulty
	}, 29093, function (slot0)
		if slot0.result == 0 then
			getProxy(NewEducateProxy):RefreshChar(slot3_1, slot0.tb)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_DONE, {
				id = slot3_1
			})
			existCall(slot5_1)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_Refresh: " .. slot0.result)
		end
	end)
end

return slot0
