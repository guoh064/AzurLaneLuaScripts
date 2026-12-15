local slot1, slot2, slot3, slot0_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3 = slot0_0.Battle.BattleConst
slot4_0 = class("BattleSubRoutineCommand", slot0_0.Battle.BattleSubmarineRunCommand)
slot0_0.Battle.BattleSubRoutineCommand = slot4_0
slot4_0.__name = "BattleSubRoutineCommand"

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
		end, SYSTEM_SUB_ROUTINE)

		slot0 = slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)

		slot0:FleetWarcry()
		slot0:ChangeSubmarineState(slot0_0.Battle.OxyState.STATE_FREE_DIVE)
		slot0:GetSubBoostVO():ResetCurrent()
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()
	end

	slot0_1._dataProxy:AutoStatistics(0)

	for slot6, slot7 in ipairs(slot0_1._userFleet:GetUnitList()) do
		slot7:AddBuff(slot0_0.Battle.BattleBuffUnit.New(9040))
		slot7:RemoveBuff(8520)
	end

	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, slot1)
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
		slot0_1._dataProxy:CalcSubRoutineScore()
		slot0_1._state:BattleEnd()
	end, nil)
end

slot4_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot0._dataProxy:EnemyEscape()
		slot0._dataProxy:CalcSubRountineTimeUp()
		slot0._state:BattleTimeUp()
	end
end

slot4_0.onShutDownPlayer = function(slot0, slot1)
	slot0._dataProxy:ShutdownPlayerUnit(slot1.Dispatcher:GetUniqueID())
end

slot4_0.onPlayerShutDown = function(slot0, slot1)
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	slot2 = slot1.Data.unit

	if #slot0._userFleet:GetSubBench() > 0 then
		slot0._userFleet:ShiftManualSub()
	else
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcSubRountineElimate()
		slot0._state:BattleEnd()
	end
end
