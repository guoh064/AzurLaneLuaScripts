local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleConst
slot4_0 = class("BattleSubmarineRunCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleSubmarineRunCommand = slot4_0
slot4_0.__name = "BattleSubmarineRunCommand"

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)
end

slot4_0.Initialize = function(slot0)
	slot4_0.super.Initialize(slot0)
	slot0._dataProxy:SubmarineRunInit()
end

slot4_0.DoPrologue = function(slot0_1)
	local slot1
	pg.UIMgr.GetInstance():Marching()

	slot1 = function()
		local slot0
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()
		end, SYSTEM_SUBMARINE_RUN)

		slot0 = slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)

		slot0:FleetWarcry()
		slot0:ChangeSubmarineState(slot0_0.Battle.OxyState.STATE_FREE_DIVE)
		slot0:GetSubBoostVO():ResetCurrent()
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()
	end

	slot0_1._dataProxy:AutoStatistics(0)

	for slot6, slot7 in ipairs(slot0_1._userFleet:GetUnitList()) do
		slot7:RemoveBuff(8520)
	end

	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, slot1)
end

slot4_0.onInitBattle = function(slot0)
	slot4_0.super.onInitBattle(slot0)
	slot0._userFleet:RegisterEventListener(slot0, slot2_0.MANUAL_SUBMARINE_SHIFT, slot0.onSubmarineShift)
end

slot4_0.initWaveModule = function(slot0_1)
	slot0_1._waveUpdater = slot0_0.Battle.BattleWaveUpdater.New(function (slot0, slot1, slot2)
		slot0_1._dataProxy:SpawnMonster(slot0, slot1, slot2, slot0_0.Battle.BattleConfig.FOE_CODE)
	end, nil, function ()
		if slot0_1._vertifyFail then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = slot0_1._vertifyFail
			})

			return
		end

		slot0_1._dataProxy:TriggerFinishBattle()
		slot0_1._dataProxy:CalcSubRunScore()
		slot0_1._state:BattleEnd()
	end, nil)
end

slot4_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot0._dataProxy:EnemyEscape()
		slot0._dataProxy:CalcSubRunTimeUp()
		slot0._state:BattleTimeUp()
	end
end

slot4_0.RemoveEvent = function(slot0)
	slot0._userFleet:UnregisterEventListener(slot0, slot2_0.MANUAL_SUBMARINE_SHIFT)
	slot4_0.super.RemoveEvent(slot0)
end

slot4_0.UnregisterUnitEvent = function(slot0, slot1)
	slot4_0.super.UnregisterUnitEvent(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot1_0.ANTI_SUB_VIGILANCE_HATE_CHAIN)
end

slot4_0.onAddUnit = function(slot0, slot1)
	local slot3
	slot4_0.super.onAddUnit(slot0, slot1)

	slot3 = slot1.Data.unit

	if slot1.Data.type ~= slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot3:RegisterEventListener(slot0, slot1_0.ANTI_SUB_VIGILANCE_HATE_CHAIN, slot0.onHateChain)
	end
end

slot4_0.onHateChain = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0._unitDataList) do
		slot6:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_ANTI_SUB_HATE_CHAIN)
	end
end

slot4_0.onWillDie = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetDeathReason()

	if slot2:GetIFF() == slot0_0.Battle.BattleConfig.FRIENDLY_CODE then
		slot0._dataProxy:DelScoreWhenPlayerDead(slot2)
	end

	if slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.KILLED or slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.DESTRUCT then
		for slot8, slot9 in pairs(slot0._unitDataList) do
			slot9:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_TEAMMATE_SHIP_DYING, {
				unit = slot9
			})
		end
	end

	if slot2:GetTemplate().type == ShipType.JinBi and slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.KILLED then
		slot0._dataProxy:CalcKillingSupplyShip()
	end

	slot5 = slot0._dataProxy:IsThereBoss()

	if slot2:IsBoss() and not slot5 then
		if slot3 == slot0_0.Battle.BattleConst.UnitDeathReason.DESTRUCT then
			slot0._dataProxy:AddScoreWhenBossDestruct()
		end

		slot0._dataProxy:KillAllEnemy()
	end
end

slot4_0.onSubmarineShift = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.state
	slot3 = nil

	if slot2 == slot0_0.Battle.OxyState.STATE_FREE_DIVE then
		slot3 = slot0_0.Battle.BattleConst.BuffEffectType.ON_SUBMARINE_FREE_DIVE
	elseif slot2 == slot0_0.Battle.OxyState.STATE_FREE_FLOAT then
		slot3 = slot0_0.Battle.BattleConst.BuffEffectType.ON_SUBMARINE_FREE_FLOAT
	end

	for slot7, slot8 in pairs(slot0._unitDataList) do
		slot8:TriggerBuff(slot3)
	end
end

slot4_0.onShutDownPlayer = function(slot0)
	slot0._dataProxy:TriggerFinishBattle()
	slot0._dataProxy:CalcSubRunDead()
	slot0._state:BattleEnd()
end
