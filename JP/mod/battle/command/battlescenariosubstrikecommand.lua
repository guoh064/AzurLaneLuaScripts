local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleScenarioSubStrikeCommand", slot0_0.Battle.BattleSingleDungeonCommand)
slot0_0.Battle.BattleScenarioSubStrikeCommand = slot3_0
slot3_0.__name = "BattleScenarioSubStrikeCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.DoPrologue = function(slot0_1)
	pg.UIMgr.GetInstance():Marching()
	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()

			if slot0_1._dataProxy:GetInitData().hideAllButtons then
				slot0_1._dataProxy:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.HIDE_INTERACTABLE_BUTTONS, {
					isActive = false
				}))
			end

			slot0_1._uiMediator:InitCameraGestureSlider()
			slot0_1._uiMediator:EnableJoystick(false)
			slot0_1._uiMediator:EnableWeaponButton(false)
		end)
		slot0_1._dataProxy:SubmarineStrike(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
	end)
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
		slot0_1._state:BattleEnd()
	end, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1._dataProxy:SpawnCubeArea(slot0_0.Battle.BattleConst.AOEField.SURFACE, -1, slot0, slot1, slot2, slot3, slot4)
	end)
end

slot3_0.onAddUnit = function(slot0, slot1)
	slot3_0.super.onAddUnit(slot0, slot1)

	if slot1.Data.type == slot0_0.Battle.BattleConst.UnitType.BOSS_UNIT then
		slot0._dataProxy:AddScenarioSubStrikeBoss(slot1.Data.unit)
	end
end

slot3_0.onPlayerShutDown = function(slot0, slot1)
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	if #slot0._userFleet:GetSubList() == 0 then
		slot0._dataProxy:TriggerFinishBattle()
		slot0:CalcStatistic()
		slot0._state:BattleEnd()
	end
end

slot3_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot0._dataProxy:EnemyEscape()
		slot0:CalcStatistic()
		slot0._state:BattleTimeUp()
	end
end

slot3_0.onWillDie = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot1.Dispatcher

	if slot2:GetDeathReason() == slot0_0.Battle.BattleConst.UnitDeathReason.LEAVE then
		if slot2:GetIFF() == slot0_0.Battle.BattleConfig.FRIENDLY_CODE then
			slot0._dataProxy:CalcBPWhenPlayerLeave(slot2)
		end
	else
		slot0._dataProxy:CalcBattleScoreWhenDead(slot2)
	end

	slot5 = slot0._dataProxy:IsThereBoss()

	if slot2:IsBoss() and not slot5 then
		slot0._dataProxy:KillAllEnemy()
	end
end

slot3_0.CalcBattleEnd = function(slot0)
	slot0._dataProxy:TriggerFinishBattle()
	slot0:CalcStatistic()
	slot0._state:BattleEnd()
end

slot3_0.CalcStatistic = function(slot0)
	slot0._dataProxy:CalcScenarioSubStrikeScoreAtEnd()
end
