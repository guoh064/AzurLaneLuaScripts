slot0 = class("SwitchWorldBossArchivesCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(34527, {
		boss_id = slot3_1
	}, 34528, function (slot0)
		if slot0.result == 0 then
			nowWorld():GetBossProxy():SetArchivesId(slot3_1)
			slot0_1:sendNotification(GAME.SWITCH_WORLD_BOSS_ARCHIVES_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
