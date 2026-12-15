slot0 = class("ReversePacmanGiftRoleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.roleID
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		cmd = 2,
		activity_id = slot2.activityID,
		arg1 = slot3_1,
		arg2 = slot2.itemID
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = ReversePacmanTools.GetActivity()

			slot1:AddFavorability(slot3_1, 1)
			slot1:AddVitemNumber(ReversePacmanTools.GetGiftItemID(), -1)
			slot0_1:sendNotification(GAME.REVERSE_PACMAN_GIFT_ROLE_DONE, slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
