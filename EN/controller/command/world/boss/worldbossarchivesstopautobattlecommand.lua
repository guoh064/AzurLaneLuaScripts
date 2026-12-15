slot0 = class("WorldBossArchivesStopAutoBattleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot5_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.type
	slot5_1 = nowWorld():GetBossProxy()
	slot6 = slot5_1:GetSelfBoss()

	if not slot6 then
		return
	end

	slot7 = slot6.hp
	slot8 = slot5_1:GetHighestDamage()
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(34525, {
		boss_id = slot3
	}, 34526, function (slot0)
		if slot0.result == 0 then
			slot5_1:ClearAutoBattle()
			slot0_1:sendNotification(GAME.WORLD_ARCHIVES_BOSS_STOP_AUTO_BATTLE_DONE, {
				cnt = slot0.count or 0,
				damage = slot0.damage or 0,
				oil = slot0.oil or 0
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
