slot0 = class("BattleGateWorld")
ys.Battle.BattleGateWorld = slot0
slot0.__name = "BattleGateWorld"

slot0.Entrance = function(slot0, slot1_1)
	local slot2, slot7, slot8, slot10, slot11, slot13, slot15, slot16, slot3_1, slot4_1, slot5_1, slot6_1, slot9_1, slot14_1, slot17_1, slot18_1, slot20_1, slot21_1
	slot2 = nowWorld()

	if BeginStageCommand.DockOverload() then
		slot2:TriggerAutoFight(false)

		return
	end

	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = getProxy(BayProxy)
	slot5_1 = pg.battle_cost_template[SYSTEM_WORLD]
	slot6_1 = slot5_1.oil_cost > 0
	slot7 = {}
	slot8 = 0
	slot9_1 = 0
	slot10 = 0
	slot11 = 0
	slot13 = slot2:GetActiveMap():GetFleet()
	slot14_1 = slot13:GetShipVOs(false)

	for slot18_1, slot19 in ipairs(slot14_1) do
		slot7[#slot7 + 1] = slot19.id
	end

	slot15, slot16 = slot13:GetCost()
	slot8 = slot15.gold
	slot9_1 = slot15.oil
	slot10 = slot15.gold + slot16.gold
	slot11 = slot15.oil + slot16.oil
	slot17_1 = slot3_1:getData()

	if slot6_1 and slot17_1.oil < slot11 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot18_1 = slot0.stageId
	slot20_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot18_1].dungeon_id).fleet_prefab
	slot21_1 = slot0.hpRate

	slot1_1.ShipVertify()
	BeginStageCommand.SendRequest(SYSTEM_WORLD, slot7, {
		slot18_1
	}, function (slot0)
		local slot1
		if slot6_1 then
			slot17_1:consume({
				gold = 0,
				oil = slot9_1
			})
		end

		if slot5_1.enter_energy_cost > 0 and not exFlag then
			slot1 = pg.gameset.battle_consume_energy.key_value

			for slot5, slot6 in ipairs(slot14_1) do
				slot6:cosumeEnergy(slot1)
				slot4_1:updateShip(slot6)
			end
		end

		slot1 = slot3_1

		slot1:updatePlayer(slot17_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = slot20_1,
			stageId = slot18_1,
			system = SYSTEM_WORLD,
			token = slot0.key,
			hpRate = slot21_1
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot5, slot9, slot10, slot11, slot13, slot14, slot3_1, slot4_1, slot7_1, slot8_1
	if slot1_1.CheaterVertify() then
		return
	end

	slot2 = pg.battle_cost_template[SYSTEM_WORLD]
	slot3_1 = slot0_1.statistics._battleScore
	slot4_1 = 0
	slot5 = {}
	slot7_1 = nowWorld():GetActiveMap()
	slot8_1 = slot7_1:GetFleet()
	slot5 = slot8_1:GetShipVOs(true)
	slot9, slot10 = slot8_1:GetCost()
	slot4_1 = slot10.oil

	if slot0_1.statistics.submarineAid then
		slot11 = slot7_1:GetSubmarineFleet()

		assert(slot11, "submarine fleet not exist.")

		for slot16, slot17 in ipairs(slot11:GetTeamShipVOs(TeamType.Submarine, true)) do
			if slot0_1.statistics[slot17.id] then
				table.insert(slot5, slot17)
			end
		end

		slot13, slot14 = slot11:GetCost()
		slot4_1 = slot4_1 + slot14.oil
	end

	slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, slot5), function (slot0)
		local slot1, slot2, slot3, slot4
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot1 = slot1_1.GenerateCommanderExp(slot0, slot8_1, slot7_1:GetSubmarineFleet())
		slot0_1.statistics.mvpShipID = slot0.mvp
		slot2, slot3 = slot1_1:GeneralLoot(slot0)
		slot4 = ys.Battle.BattleConst.BattleScore.C < slot3_1

		slot1_1.GeneralPlayerCosume(SYSTEM_WORLD, slot4, slot4_1, slot0.player_exp, exFlag)

		slot0_1.hpDropInfo = slot0.hp_drop_info

		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_WORLD,
			statistics = slot0_1.statistics,
			score = slot3_1,
			drops = slot2,
			commanderExps = slot1,
			result = slot0.result,
			extraDrops = slot3
		})
		slot7_1:WriteBack(slot4, slot0_1)
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot10, slot12
	slot1 = {}
	slot2 = nil
	slot3 = ys.Battle.BattleResourceManager.GetInstance()
	slot4 = nowWorld()
	slot5 = slot4:GetActiveMap()
	slot6 = slot5:GetFleet()
	slot10 = true

	for slot10, slot11 in ipairs(slot6:GetShipVOs(slot10)) do
		table.insert(slot1, slot11)
	end

	slot7, slot8 = slot5:getFleetBattleBuffs(slot6)

	if slot4:GetSubAidFlag() == true then
		slot10 = slot5:GetSubmarineFleet()

		for slot15, slot16 in ipairs(slot10:GetTeamShipVOs(TeamType.Submarine, false)) do
			table.insert(slot1, slot16)
		end

		slot12, slot13 = slot5:getFleetBattleBuffs(slot10)

		for slot17, slot18 in ipairs(slot12) do
			table.insert(slot7, slot18)
		end

		for slot17, slot18 in ipairs(slot13) do
			table.insert(slot8, slot18)
		end
	end

	slot10, slot11 = slot3.GetPlayerShipResource(slot1, slot0.system)
	slot12 = slot5:GetChapterAuraBuffs()

	for slot17, slot18 in pairs(slot5:GetChapterAidBuffs()) do
		for slot22, slot23 in ipairs(slot18) do
			table.insert(slot12, slot23)
		end
	end

	for slot17, slot18 in ipairs(slot3.GetResFromBuffList(slot12)) do
		table.insert(slot10, slot18)
	end

	slot15 = slot5:GetCell(slot6.row, slot6.column):GetStageEnemy()
	slot19 = slot5
	slot20 = WorldMap.FactionEnemy

	for slot19, slot20 in ipairs(table.mergeArray(slot15:GetBattleLuaBuffs(), slot5.GetBattleLuaBuffs(slot19, slot20, slot15))) do
		table.insert(slot7, slot20)
	end

	for slot19, slot20 in ipairs(slot3.GetResFromBuffIDList(slot7)) do
		table.insert(slot10, slot20)
	end

	for slot19, slot20 in ipairs(slot3.GetCommanderBuffRes(slot8)) do
		table.insert(slot10, slot20)
	end

	return slot10, slot11
end

return slot0
