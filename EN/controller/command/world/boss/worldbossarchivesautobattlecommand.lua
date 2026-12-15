slot0 = class("WorldBossArchivesAutoBattleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot8, slot4_1, slot6_1
	slot3 = slot1:getBody().id
	slot4_1 = nowWorld():GetBossProxy()
	slot5 = slot4_1:GetSelfBoss()

	if not slot5 or slot5:isDeath() then
		return
	end

	slot6_1 = WorldBossConst.GetAutoBattleOilConsume()

	if getProxy(PlayerProxy):getRawData():getResource(PlayerConst.ResOil) < slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_auto_battle_no_oil"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(34523, {
		boss_id = slot3
	}, 34524, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(PlayerProxy):getData()

			slot1:consume({
				oil = slot6_1
			})
			getProxy(PlayerProxy):updatePlayer(slot1)
			slot4_1:UpdateAutoBattleFinishTime(slot0.auto_fight_finish_time)
			slot0_1:sendNotification(GAME.WORLD_ARCHIVES_BOSS_AUTO_BATTLE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
