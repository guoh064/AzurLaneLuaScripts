slot0 = class("RefreshCommanderBoxesCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(CommanderProxy)
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(25034, {
		type = 0
	}, 25035, function (slot0)
		for slot4, slot5 in ipairs(slot0.box_list) do
			slot3_1:updateBox(CommanderBox.New(slot5, slot4))
		end

		slot0_1:sendNotification(GAME.REFRESH_COMMANDER_BOXES_DONE)
	end)
end

return slot0
