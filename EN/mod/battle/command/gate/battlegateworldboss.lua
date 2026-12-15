slot0 = class("BattleGateWorldBoss")
ys.Battle.BattleGateWorldBoss = slot0
slot0.__name = "BattleGateWorldBoss"

slot0.Entrance = function(slot0, slot1_1)
	local slot7, slot8, slot10, slot12, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot9_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1, slot19_1, slot20_1
	if BeginStageCommand.DockOverload() then
		return
	end

	slot2_1 = slot0.actId
	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = pg.battle_cost_template[SYSTEM_WORLD_BOSS]
	slot6_1 = true
	slot7 = {}
	slot8 = 0
	slot9_1 = 0
	slot10 = nowWorld()
	slot12 = slot10:GetBossProxy():GetFleet(slot0.bossId)

	for slot17_1, slot18_1 in ipairs(slot12.ships) do
		slot7[#slot7 + 1] = slot18_1
	end

	slot14_1 = slot4_1:getSortShipsByFleet(slot12)
	slot15_1 = slot3_1:getData()
	slot16_1 = slot0.bossId
	slot17_1 = slot0.hpRate
	slot18_1 = slot10:GetBossProxy()
	slot19_1 = slot18_1:GetBossById(slot16_1)
	slot20_1 = slot19_1:GetStageID()

	if slot18_1:IsSelfBoss(slot19_1) and slot19_1:GetSelfFightCnt() > 0 then
		slot9_1 = slot19_1:GetOilConsume()
	end

	if slot6_1 and slot15_1.oil < slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_WORLD_BOSS, slot7, {
		slot16_1
	}, function (slot0)
		local slot1
		if slot6_1 then
			slot15_1:consume({
				gold = 0,
				oil = slot9_1
			})
		end

		if slot5_1.enter_energy_cost > 0 then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot14_1) do
				slot6:cosumeEnergy(slot1)
				slot4_1:updateShip(slot6)
			end
		end

		if slot18_1:IsSelfBoss(slot19_1) then
			slot19_1:IncreaseFightCnt()
		else
			if WorldBossConst._IsCurrBoss(slot19_1) then
				slot18_1:reducePt()
			end

			slot18_1:LockCacheBoss(slot16_1)
		end

		slot1 = slot3_1

		slot1:updatePlayer(slot15_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = {},
			bossId = slot16_1,
			actId = slot2_1,
			stageId = slot20_1,
			system = SYSTEM_WORLD_BOSS,
			token = slot0.key,
			bossLevel = slot19_1:GetLevel(),
			bossConfigId = slot19_1:GetConfigID(),
			hpRate = slot17_1
		})
	end, function (slot0)
		local slot1
		slot1 = function()
			slot18_1:UnlockCacheBoss()
			slot18_1:RemoveCacheBoss(slot19_1.id)
			pg.m02:sendNotification(GAME.WORLD_BOSS_START_BATTLE_FIALED)
		end

		if slot0.result == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
			slot1()
		elseif slot0.result == 3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
			slot1()
		elseif slot0.result == 6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_max_challenge_cnt"))
			slot1()
		elseif slot0.result == 20 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
			slot1()
		elseif slot0.result == 9997 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_maintenance"))
			slot1()
		else
			slot1_1:RequestFailStandardProcess(slot0)
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot4, slot8, slot10, slot3_1, slot9_1
	if slot1_1.CheaterVertify() then
		return
	end

	slot2 = pg.battle_cost_template[SYSTEM_WORLD_BOSS]
	slot3_1 = slot0_1.statistics._battleScore
	slot4 = {}
	slot8 = slot1_1.GeneralPackage(slot0_1, getProxy(BayProxy):getSortShipsByFleet(nowWorld():GetBossProxy():GetFleet(slot0_1.bossId)))
	slot9_1 = 0
	slot10 = {}

	for slot14, slot15 in ipairs(slot0_1.statistics._enemyInfoList) do
		table.insert(slot10, {
			enemy_id = slot15.id,
			damage_taken = slot15.damage,
			total_hp = slot15.totalHp
		})

		if slot9_1 < slot15.damage then
			slot9_1 = slot15.damage
		end
	end

	slot8.enemy_info = slot10

	slot1_1:SendRequest(slot8, function (slot0)
		local slot1, slot2, slot4, slot5, slot6
		slot1, slot2 = slot1_1:GeneralLoot(slot0)

		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, accumulate)

		slot4 = nowWorld():GetBossProxy()
		slot5 = slot4:GetBossById(slot0_1.bossId)
		slot6 = slot5:GetName()

		slot4:ClearRank(slot5.id)
		slot4:UpdateHighestDamage(slot9_1)

		slot0_1.statistics.mvpShipID = slot0.mvp

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_WORLD_BOSS,
			statistics = slot0_1.statistics,
			score = slot3_1,
			drops = slot1,
			commanderExps = {},
			result = slot0.result,
			extraDrops = slot2,
			bossId = slot0_1.bossId,
			name = slot6
		})
		slot4:UnlockCacheBoss()
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot3, slot5, slot10
	slot1 = {}
	slot2 = nil
	slot3 = ys.Battle.BattleResourceManager.GetInstance()
	slot5 = nowWorld():GetBossProxy()

	for slot11, slot12 in ipairs(getProxy(BayProxy):getSortShipsByFleet(slot5:GetFleet(slot0.bossId))) do
		table.insert(slot1, slot12)
	end

	slot8, slot9 = slot3.GetPlayerShipResource(slot1, slot0.system)
	slot10 = slot5:GetBossById(slot0.bossId)

	if slot10 and slot10:IsSelf() then
		slot11, slot12, slot13 = slot5.GetSupportValue()

		if slot11 then
			for slot18, slot19 in ipairs(slot3.GetResFromBuffIDList({
				slot13
			})) do
				table.insert(slot8, slot19)
			end
		end
	end

	return slot8, slot9
end

return slot0
