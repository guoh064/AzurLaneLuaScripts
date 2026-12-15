local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleSpawnWave = class("BattleSpawnWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleSpawnWave.__name = "BattleSpawnWave"
slot1_0 = slot0_0.Battle.BattleSpawnWave
slot1_0.ASYNC_TIME_GAP = 0.03

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0._spawnUnitList = {}
	slot0._monsterList = {}
	slot0._reinforceKillCount = 0
	slot0._reinforceTotalKillCount = 0
	slot0._airStrikeTimerList = {}
	slot0._spawnTimerList = {}
	slot0._reinforceSpawnTimerList = {}
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._sapwnData = slot1.spawn or {}
	slot0._airStrike = slot1.airFighter or {}
	slot0._reinforce = slot1.reinforcement or {}
	slot0._reinforceCount = #slot0._reinforce
	slot0._spawnCount = #slot0._sapwnData
	slot0._reinforceDuration = slot0._reinforce.reinforceDuration or 0
	slot0._reinforeceExpire = false
	slot0._round = slot0._param.round
end

slot1_0.IsBossWave = function(slot0)
	slot1 = false

	for slot6, slot7 in ipairs(slot0._sapwnData) do
		if slot7.bossData then
			slot1 = true
		end
	end

	return slot1
end

slot1_0.DoWave = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot10
	slot1_0.super.DoWave(slot0)

	if slot0._round then
		slot1 = false
		slot2 = slot0_0.Battle.BattleDataProxy.GetInstance()

		if slot2:GetInitData().ChallengeInfo then
			slot3 = slot2:GetInitData().ChallengeInfo:getRound()

			if slot0._round.less and slot3 < slot0._round.less then
				slot1 = true
			end

			if slot0._round.more and slot0._round.more < slot3 then
				slot1 = true
			end

			if slot0._round.equal and table.contains(slot0._round.equal, slot3) then
				slot1 = true
			end
		end

		if not slot1 then
			slot0:doPass()

			return
		end
	end

	for slot4, slot5 in ipairs(slot0._airStrike) do
		slot6 = slot5.delay + slot4 * slot1_0.ASYNC_TIME_GAP

		if slot6 <= 0 then
			slot0:doAirStrike(slot5)
		else
			slot0:airStrikeTimer(slot5, slot6)
		end
	end

	slot1 = 0

	for slot5, slot6 in ipairs(slot0._sapwnData) do
		if slot6.bossData then
			slot1 = slot1 + 1
		end
	end

	slot2 = 0
	slot3 = 0

	for slot7, slot8 in ipairs(slot0._sapwnData) do
		if math.random() <= (slot8.chance or 1) then
			if slot8.bossData and slot1 > 1 then
				slot8.bossData.bossCount = slot2 + 1
			end

			slot10 = slot8.delay + slot3

			if slot10 <= 0 then
				slot0:doSpawn(slot8)
			else
				slot0:spawnTimer(slot8, slot10, slot0._spawnTimerList)
			end
		else
			slot0._spawnCount = slot0._spawnCount - 1
		end

		slot3 = slot3 + slot1_0.ASYNC_TIME_GAP
	end

	if slot0._reinforce then
		slot0:doReinforce(slot3)
	end

	if slot0._spawnCount == 0 and slot0._reinforceDuration == 0 then
		slot0:doPass()
	end

	if slot0._reinforceDuration ~= 0 then
		slot0:reinforceDurationTimer(slot0._reinforceDuration)
	end

	slot0_0.Battle.BattleState.GenerateVertifyData(1)

	slot4, slot5 = slot0_0.Battle.BattleState.Vertify()

	if not slot4 then
		slot0_0.Battle.BattleState.GetInstance():GetCommandByName(slot0_0.Battle.BattleSingleDungeonCommand.__name):SetVertifyFail(100 + slot5)
	end
end

slot1_0.AddMonster = function(slot0, slot1)
	if slot1:GetWaveIndex() ~= slot0._index then
		return
	end

	slot0._monsterList[slot1:GetUniqueID()] = slot1
end

slot1_0.RemoveMonster = function(slot0, slot1)
	slot0:onWaveUnitDie(slot1)
end

slot1_0.doSpawn = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.Battle.BattleConst.UnitType.ENEMY_UNIT

	if slot1.bossData then
		slot2 = slot0_0.Battle.BattleConst.UnitType.BOSS_UNIT
	end

	slot0._spawnFunc(slot1, slot0._index, slot2)
end

slot1_0.spawnTimer = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4_1
	slot4_1 = nil
	slot4_1 = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot2, function ()
		slot3_1[slot4_1] = nil

		slot0_1:doSpawn(slot1_1)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot4_1)
	end, true)
	slot3_1[slot4_1] = true
end

slot1_0.doAirStrike = function(slot0, slot1)
	slot0._airFunc(slot1)
end

slot1_0.airStrikeTimer = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = nil
	slot3_1 = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot2, function ()
		slot0_1._airStrikeTimerList[slot3_1] = nil

		slot0_1:doAirStrike(slot1_1)
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot3_1)
	end, true)
	slot0_1._airStrikeTimerList[slot3_1] = true
end

slot1_0.doReinforce = function(slot0, slot1)
	local slot7
	slot0._reinforceKillCount = 0

	if slot0._reinforeceExpire then
		return
	end

	slot1 = slot1 or 0

	for slot5, slot6 in ipairs(slot0._reinforce) do
		slot6.reinforce = true
		slot7 = slot6.delay + slot1

		if slot7 <= 0 then
			slot0:doSpawn(slot6)
		else
			slot0:spawnTimer(slot6, slot7, slot0._reinforceSpawnTimerList)
		end

		slot1 = slot1 + slot1_0.ASYNC_TIME_GAP
	end
end

slot1_0.reinforceTimer = function(slot0_1, slot1)
	slot0_1:clearReinforceTimer()

	slot0_1._reinforceTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot1, function ()
		slot0_1:doReinforce()
		slot0_1:clearReinforceTimer()
	end, true)
end

slot1_0.clearReinforceTimer = function(slot0)
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._reinforceTimer)

	slot0._reinforceTimer = nil
end

slot1_0.reinforceDurationTimer = function(slot0_1, slot1)
	slot0_1._reinforceDurationTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 1, slot1, function ()
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._reinforceDurationTimer)

		slot0_1._reinforeceExpire = true
		slot0_1._reinforceDuration = nil

		slot0_1:clearReinforceTimer()
		slot0_1.clearTimerList(slot0_1._reinforceSpawnTimerList)

		if slot0_1._spawnCount == 0 then
			slot0_1:doPass()
		end
	end, true)
end

slot1_0.clearReinforceDurationTimer = function(slot0)
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._reinforceDurationTimer)

	slot0._reinforceDurationTimer = nil
end

slot1_0.onWaveUnitDie = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot0_1._monsterList[slot1]

	if slot2 == nil then
		return
	end

	slot3_1 = nil

	if slot2:IsReinforcement() then
		slot0_1._reinforceKillCount = slot0_1._reinforceKillCount + 1
		slot0_1._reinforceTotalKillCount = slot0_1._reinforceTotalKillCount + 1

		if slot0_1._reinforceCount ~= 0 and slot0_1._reinforceCount == slot0_1._reinforceKillCount then
			slot3_1 = true
		end
	end

	slot4 = function(slot0)
		if slot3_1 and slot0 then
			if slot0 == 0 then
				slot0_1:doReinforce()
			else
				slot0_1:reinforceTimer(slot0)
			end

			slot3_1 = false
		end
	end

	slot5 = 0
	slot6 = 0

	for slot10, slot11 in pairs(slot0_1._monsterList) do
		if slot11:IsAlive() == false then
			if not slot11:IsReinforcement() then
				slot5 = slot5 + 1
			end
		else
			slot6 = slot6 + 1

			slot4(slot11:GetReinforceCastTime())
		end
	end

	if slot0_1._reinforceDuration ~= 0 and not slot0_1._reinforeceExpire then
		slot4(0)
	end

	if slot6 == 0 and slot0_1._spawnCount <= slot5 and slot0_1._reinforceCount <= slot0_1._reinforceTotalKillCount and (slot0_1._reinforceDuration == 0 or slot0_1._reinforeceExpire) then
		slot0_1:doPass()
	end
end

slot1_0.doPass = function(slot0)
	slot0.clearTimerList(slot0._spawnTimerList)
	slot0.clearTimerList(slot0._reinforceSpawnTimerList)
	slot0:clearReinforceTimer()
	slot0:clearReinforceDurationTimer()
	slot0_0.Battle.BattleDataProxy.GetInstance():KillWaveSummonMonster(slot0._index)
	slot1_0.super.doPass(slot0)
end

slot1_0.clearTimerList = function(slot0)
	for slot4, slot5 in pairs(slot0) do
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot4)
	end
end

slot1_0.Dispose = function(slot0)
	slot0.clearTimerList(slot0._airStrikeTimerList)

	slot0._airStrikeTimerList = nil

	slot0.clearTimerList(slot0._spawnTimerList)

	slot0._spawnTimerList = nil

	slot0.clearTimerList(slot0._reinforceSpawnTimerList)

	slot0._reinforceSpawnTimerList = nil

	slot0:clearReinforceTimer()
	slot0:clearReinforceDurationTimer()
	slot1_0.super.Dispose(slot0)
end
