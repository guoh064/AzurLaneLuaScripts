slot0 = class("CheaterMarkCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().reason
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(10994, {
		type = slot3_1
	}, 10995, function (slot0)
		if slot3_1 ~= CC_TYPE_99 and slot3_1 ~= CC_TYPE_100 then
			pg.m02:sendNotification(GAME.LOGOUT, {
				code = 7
			})
		end
	end)
end

return slot0
