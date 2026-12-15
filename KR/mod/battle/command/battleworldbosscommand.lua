local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleWorldBossCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleWorldBossCommand = slot3_0
slot3_0.__name = "BattleWorldBossCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.initWaveModule = function(slot0_1)
	slot0_1._waveUpdater = slot0_0.Battle.BattleWaveUpdater.New(function (slot0, slot1, slot2)
		slot0_1._dataProxy:SpawnMonster(slot0, slot1, slot2, slot0_0.Battle.BattleConfig.FOE_CODE)
	end, function (slot0)
		slot0_1._dataProxy:SpawnAirFighter(slot0)
	end, function ()
		if slot0_1._vertifyFail then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = slot0_1._vertifyFail
			})

			return
		end

		slot0_1._dataProxy:TriggerFinishBattle()
		slot0_1:CalcStatistic()
		slot0_1:calcDamageData()
		slot0_1._state:BattleEnd()
	end, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1._dataProxy:SpawnCubeArea(slot0_0.Battle.BattleConst.AOEField.SURFACE, -1, slot0, slot1, slot2, slot3, slot4)
	end)
end

slot3_0.onInitBattle = function(slot0)
	local slot1
	slot3_0.super.onInitBattle(slot0)

	slot1 = slot0._dataProxy:GetInitData()
	slot0._specificEnemyList = slot0_0.Battle.BattleDataFunction.GetSpecificWorldJointEnemyList(slot1.ActID, slot1.bossConfigId, slot1.bossLevel)
end

slot3_0.onAddUnit = function(slot0, slot1)
	local slot2
	slot3_0.super.onAddUnit(slot0, slot1)

	slot2 = slot1.Data.unit

	if table.contains(slot0._specificEnemyList, slot2:GetTemplateID()) then
		slot0._dataProxy:InitSpecificEnemyStatistics(slot2)
	end
end

slot3_0.onPlayerShutDown = function(slot0, slot1)
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	if slot1.Data.unit == slot0._userFleet:GetFlagShip() and slot0._dataProxy:GetInitData().battleType ~= SYSTEM_PROLOGUE and slot0._dataProxy:GetInitData().battleType ~= SYSTEM_PERFORM then
		slot0._dataProxy:TriggerFinishBattle()
		slot0:CalcStatistic()
		slot0:calcDamageData()
		slot0._state:BattleEnd()

		return
	end

	if #slot0._userFleet:GetScoutList() == 0 then
		slot0._dataProxy:TriggerFinishBattle()
		slot0:CalcStatistic()
		slot0:calcDamageData()
		slot0._state:BattleEnd()
	end
end

slot3_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot0._dataProxy:EnemyEscape()
		slot0:CalcStatistic()
		slot0:calcDamageData()
		slot0._state:BattleTimeUp()
	end
end

slot3_0.calcDamageData = function(slot0)
	slot1 = slot0._dataProxy:GetInitData()

	slot0._dataProxy:CalcWorldBossDamageInfo(slot1.ActID, slot1.bossConfigId, slot1.bossLevel)
end
