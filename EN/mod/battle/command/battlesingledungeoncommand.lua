local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleSingleDungeonCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleSingleDungeonCommand = slot3_0
slot3_0.__name = "BattleSingleDungeonCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.Initialize = function(slot0)
	slot3_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)
	slot0._uiMediator = slot0._state:GetUIMediator()

	slot0:Init()
	slot0:InitProtocol()
	slot0:AddEvent()

	slot0._count = 0
end

slot3_0.DoPrologue = function(slot0_1)
	pg.UIMgr.GetInstance():Marching()
	slot0_1._uiMediator:SeaSurfaceShift(45, 0, nil, function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._uiMediator:ShowAutoBtn()
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:GetCommandByName(slot0_0.Battle.BattleControllerWeaponCommand.__name):TryAutoSub()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
			slot0_1._waveUpdater:Start()

			if slot0_1._dataProxy:GetInitData().hideAllButtons then
				slot0_1._dataProxy:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.HIDE_INTERACTABLE_BUTTONS, {
					isActive = false
				}))
			end
		end)
		slot0_1._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE):FleetWarcry()
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()
		slot0_1._dataProxy:ChapterSupportBarrage(slot0_0.Battle.BattleConfig.FRIENDLY_CODE, slot0_0.Battle.BattleConfig.SubSupportDelay)
	end)
end

slot3_0.Init = function(slot0)
	slot0._unitDataList = {}

	slot0:initWaveModule()
end

slot3_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._unitDataList) do
		slot0:UnregisterUnitEvent(slot5)

		slot0._unitDataList[slot4] = nil
	end

	slot0._waveUpdater:Clear()
end

slot3_0.Reinitialize = function(slot0)
	slot0._state:Deactive()
	slot0:Clear()
	slot0:Init()
end

slot3_0.Dispose = function(slot0)
	slot0:Clear()
	slot0:RemoveEvent()
	slot3_0.super.Dispose(slot0)
end

slot3_0.SetVertifyFail = function(slot0, slot1)
	if not slot0._vertifyFail then
		slot0._vertifyFail = slot1
	end
end

slot3_0.onInitBattle = function(slot0)
	slot0._userFleet = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)

	slot0._waveUpdater:SetWavesData(slot0._dataProxy:GetStageInfo())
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

slot3_0.InitProtocol = function(slot0)
end

slot3_0.AddEvent = function(slot0)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.ADD_UNIT, slot0.onAddUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.REMOVE_UNIT, slot0.onRemoveUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.STAGE_DATA_INIT_FINISH, slot0.onInitBattle)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.SHUT_DOWN_PLAYER, slot0.onPlayerShutDown)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.UPDATE_COUNT_DOWN, slot0.onUpdateCountDown)
end

slot3_0.RemoveEvent = function(slot0)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.ADD_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.REMOVE_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.STAGE_DATA_INIT_FINISH)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.SHUT_DOWN_PLAYER)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.UPDATE_COUNT_DOWN)
end

slot3_0.onAddUnit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.type
	slot3 = slot1.Data.unit

	slot0:RegisterUnitEvent(slot3)

	slot0._unitDataList[slot3:GetUniqueID()] = slot3

	if slot2 == slot0_0.Battle.BattleConst.UnitType.ENEMY_UNIT or slot2 == slot0_0.Battle.BattleConst.UnitType.BOSS_UNIT then
		slot0._waveUpdater:AddMonster(slot3)
	end
end

slot3_0.RegisterUnitEvent = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetUnitType()

	if slot2 ~= slot0_0.Battle.BattleConst.UnitType.MINION_UNIT then
		slot1:RegisterEventListener(slot0, slot1_0.WILL_DIE, slot0.onWillDie)
	end

	slot1:RegisterEventListener(slot0, slot1_0.DYING, slot0.onUnitDying)

	if slot2 == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot1:RegisterEventListener(slot0, slot1_0.SHUT_DOWN_PLAYER, slot0.onShutDownPlayer)
	end
end

slot3_0.UnregisterUnitEvent = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot1_0.WILL_DIE)
	slot1:UnregisterEventListener(slot0, slot1_0.DYING)

	if slot1:GetUnitType() == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot1:UnregisterEventListener(slot0, slot1_0.SHUT_DOWN_PLAYER)
	end
end

slot3_0.onRemoveUnit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.UID

	slot0._waveUpdater:RemoveMonster(slot2)

	slot3 = slot0._unitDataList[slot2]

	if slot3 == nil then
		return
	end

	slot0:UnregisterUnitEvent(slot3)

	slot0._unitDataList[slot2] = nil
end

slot3_0.onPlayerShutDown = function(slot0, slot1)
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	if slot1.Data.unit == slot0._userFleet:GetFlagShip() and slot0._dataProxy:GetInitData().battleType ~= SYSTEM_PROLOGUE and slot0._dataProxy:GetInitData().battleType ~= SYSTEM_PERFORM then
		slot0._dataProxy:TriggerFinishBattle()
		slot0:CalcStatistic()
		slot0._state:BattleEnd()

		return
	end

	if #slot0._userFleet:GetScoutList() == 0 then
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

slot3_0.onUnitDying = function(slot0, slot1)
	slot0._dataProxy:KillUnit(slot1.Dispatcher:GetUniqueID())
end

slot3_0.onWillDie = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1.Dispatcher
	slot3 = slot0_0.Battle.BattleConst.UnitDeathReason
	slot4 = slot2:GetDeathReason()

	if slot4 == slot3.LEAVE then
		if slot2:GetIFF() == slot0_0.Battle.BattleConfig.FRIENDLY_CODE then
			slot0._dataProxy:CalcBPWhenPlayerLeave(slot2)
		end
	elseif slot4 == slot3.DESTRUCT then
		slot0._dataProxy:CalcBattleScoreWhenDead(slot2)

		if slot2:IsBoss() then
			slot0._dataProxy:AddScoreWhenBossDestruct()
		end
	else
		slot0._dataProxy:CalcBattleScoreWhenDead(slot2)
	end

	slot5 = slot0._dataProxy:IsThereBoss()

	if slot2:IsBoss() and not slot5 then
		slot0._dataProxy:KillAllEnemy()
	end
end

slot3_0.onShutDownPlayer = function(slot0, slot1)
	slot0._dataProxy:ShutdownPlayerUnit(slot1.Dispatcher:GetUniqueID())
end

slot3_0.GetMaxRestHPRateBossRate = function(slot0)
	local slot2
	for slot5, slot6 in ipairs(slot0._waveUpdater:GetAllBossWave()) do
		if slot6:GetState() == slot6.STATE_DEACTIVE then
			return 10000
		end
	end

	slot2 = 0

	for slot6, slot7 in pairs(slot0._dataProxy:GetUnitList()) do
		if slot7:IsBoss() and slot7:IsAlive() then
			slot2 = math.max(slot2, slot7:GetHPRate())
		end
	end

	return slot2 * 10000
end

slot3_0.CalcStatistic = function(slot0)
	slot0._dataProxy:CalcSingleDungeonScoreAtEnd(slot0._userFleet)
	slot0._dataProxy:CalcMaxRestHPRateBossRate(slot0:GetMaxRestHPRateBossRate())
end
