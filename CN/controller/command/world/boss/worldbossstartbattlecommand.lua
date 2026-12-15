slot0 = class("WorldBossStartBattleCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot11, slot12, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.bossId
	slot4_1 = slot2.isOther
	slot5_1 = slot2.hpRate
	slot6_1 = slot2.isSimulate
	slot8_1 = nowWorld():GetBossProxy()
	slot9_1 = slot8_1:GetBossById(slot3_1)
	slot10_1 = nil

	if slot6_1 then
		slot11 = nil
		slot12 = pg.world_joint_boss_template[slot3_1]
		slot10_1 = pg.world_boss_level[WorldBossConst.GetCurrBossID() == slot3_1 and slot12.boss_level_id + slot8_1.currentBossLV - 1 or slot12.boss_level_id + 14].expedition_id
	else
		if not slot9_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_not_found"))

			return
		end

		if slot4_1 and slot8_1:GetPt() <= 0 and WorldBossConst._IsCurrBoss(slot9_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_count_no_enough"))

			return
		end

		slot10_1 = slot9_1:GetStageID()
	end

	slot11 = function()
		local slot2
		slot2 = pg.m02:retrieveMediator(getProxy(ContextProxy):getCurrentContext().mediator.__cname)

		slot2:addSubLayers(Context.New({
			mediator = WorldBossFormationMediator,
			viewComponent = WorldBossFormationLayer,
			data = {
				actID = 0,
				stageId = slot10_1,
				bossId = slot3_1,
				system = SYSTEM_WORLD_BOSS,
				isOther = slot4_1,
				hpRate = slot5_1,
				isSimulate = slot6_1
			}
		}))
	end

	slot12 = function()
		slot8_1:RemoveCacheBoss(slot9_1.id)
	end

	if slot6_1 then
		slot11()
	else
		slot0:sendNotification(GAME.CHECK_WORLD_BOSS_STATE, {
			bossId = slot3_1,
			time = slot9_1.lastTime,
			callback = slot11,
			failedCallback = slot12
		})
	end
end

return slot0
