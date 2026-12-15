slot0 = class("IslandGetCardDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.userId
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21326, {
		user_id = slot4_1
	}, 21327, function (slot0)
		existCall(slot3_1, IslandCard.New(slot4_1, slot0))
	end)
end

return slot0
