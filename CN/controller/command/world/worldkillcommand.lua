slot0 = class("WorldKillCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2
	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(33112, {
		type = 0
	}, 33113, function (slot0)
		local slot1
		slot1 = nil

		if slot0.result == 0 then
			getProxy(WorldProxy):BuildWorld(World.TypeFull)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_reset_error_", slot0.result))
		end

		slot0_1:sendNotification(GAME.WORLD_KILL_DONE, {
			result = slot0.result
		})
	end)
end

return slot0
