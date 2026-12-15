slot0 = class("ReversePacmanPassLevelCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = slot2.actId
	slot4_1 = slot2.levelId
	slot5_1 = slot2.time
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11202, {
		cmd = 3,
		activity_id = slot2.actId,
		arg1 = slot4_1,
		arg2 = slot5_1
	}, 11203, function (slot0)
		local slot2
		if slot0.result == 0 then
			ReversePacmanTools.GetActivity():UpdatePassStage(slot4_1, slot5_1)

			slot2 = {}

			slot0_1:sendNotification(GAME.REVERSE_PACMAN_PASS_LEVEL_DONE, {
				awards = PlayerConst.addTranDrop(slot0.award_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
