slot0 = class("ReversePacmanAddFavorabilityCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roleID
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11202, {
		cmd = 4,
		activity_id = slot2.activityID,
		arg1 = slot3_1
	}, 11203, function (slot0)
		if slot0.result == 0 then
			ReversePacmanTools.GetActivity():AddFavorability(slot3_1, 1)
			slot0_1:sendNotification(GAME.REVERSE_PACMAN_ADD_FAVORABILITY_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
