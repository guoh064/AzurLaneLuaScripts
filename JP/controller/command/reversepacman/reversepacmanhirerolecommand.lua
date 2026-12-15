slot0 = class("ReversePacmanHireRoleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roleID
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(11202, {
		cmd = 1,
		activity_id = slot2.activityID,
		arg1 = slot3_1
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = ReversePacmanTools.GetActivity()
			slot2 = pg.activity_chasing_character[slot3_1]

			slot1:AddFavorability(slot3_1, slot2.love_point)
			slot1:AddVitemNumber(slot2.need[1], slot2.need[2] * -1)
			getProxy(ReversePacmanDormProxy):AddShip(slot3_1)
			slot0_1:sendNotification(GAME.REVERSE_PACMAN_HIRE_ROLE_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
