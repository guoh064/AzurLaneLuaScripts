local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleDebugCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleDebugCommand = slot3_0
slot3_0.__name = "BattleDebugCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.Initialize = function(slot0)
	slot0:Init()
	slot3_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)
	slot0._uiMediator = slot0._state:GetMediatorByName(slot0_0.Battle.BattleUIMediator.__name)

	slot0:AddEvent()
end

slot3_0.DoPrologue = function(slot0_1)
	(function ()
		slot0_1._uiMediator:OpeningEffect(function ()
			slot0_1._uiMediator:ShowAutoBtn()
			slot0_1._uiMediator:ShowTimer()
			slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
		end, SYSTEM_DEBUG)
		slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
		slot0_1._dataProxy:TirggerBattleStartBuffs()
	end)()
end

slot3_0.Init = function(slot0)
	slot0._unitDataList = {}
end

slot3_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._unitDataList) do
		slot0:UnregisterUnitEvent(slot5)

		slot0._unitDataList[slot4] = nil
	end
end

slot3_0.Reinitialize = function(slot0)
	slot0._state:Deactive()
	slot0:Clear()
	slot0:Init()
end

slot3_0.Dispose = function(slot0)
	slot0_0.Battle.BattleDataProxy.Update = slot0_0.Battle.BattleDebugConsole.ProxyUpdateNormal
	slot0_0.Battle.BattleDataProxy.UpdateAutoComponent = slot0_0.Battle.BattleDebugConsole.ProxyUpdateAutoComponentNormal

	slot0:Clear()
	slot0:RemoveEvent()
	slot3_0.super.Dispose(slot0)
end

slot3_0.AddEvent = function(slot0)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.STAGE_DATA_INIT_FINISH, slot0.onInitBattle)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.ADD_UNIT, slot0.onAddUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.REMOVE_UNIT, slot0.onRemoveUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot2_0.SHUT_DOWN_PLAYER, slot0.onPlayerShutDown)
end

slot3_0.RemoveEvent = function(slot0)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.STAGE_DATA_INIT_FINISH)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.ADD_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.REMOVE_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot2_0.SHUT_DOWN_PLAYER)
end

slot3_0.onInitBattle = function(slot0)
	slot0._userFleet = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
end

slot3_0.onAddUnit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.type
	slot3 = slot1.Data.unit

	slot0:RegisterUnitEvent(slot3)

	slot0._unitDataList[slot3:GetUniqueID()] = slot3

	if slot2 ~= slot0_0.Battle.BattleConst.UnitType.ENEMY_UNIT and slot2 ~= slot0_0.Battle.BattleConst.UnitType.BOSS_UNIT and slot2 ~= slot0_0.Battle.BattleConst.UnitType.MINION_UNIT and slot2 ~= slot0_0.Battle.BattleConst.UnitType.NPC_UNIT and slot2 == slot0_0.Battle.BattleConst.UnitType.BOSS_UNIT then
		-- Nothing
	end
end

slot3_0.RegisterUnitEvent = function(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot1_0.WILL_DIE, slot0.onWillDie)
	slot1:RegisterEventListener(slot0, slot1_0.DYING, slot0.onUnitDying)

	if slot1:GetUnitType() == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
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
	slot3 = slot0._unitDataList[slot2]

	if slot3 == nil then
		return
	end

	slot0:UnregisterUnitEvent(slot3)

	slot0._unitDataList[slot2] = nil
end

slot3_0.onPlayerShutDown = function(slot0, slot1)
	if slot1.Data.unit == slot0._userFleet:GetMainList() == 0 then
		slot0._dataProxy:KillAllAirStrike()
		slot0._dataProxy:KillAllEnemy()
		slot0._dataProxy:CLSBullet(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
		slot0._dataProxy:CLSBullet(slot0_0.Battle.BattleConfig.FOE_CODE)

		for slot7, slot8 in ipairs(slot0._dataProxy:GetInitData().MainUnitList) do
			slot0._dataProxy:SpawnMain(slot8, slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
		end
	end

	if #slot0._userFleet:GetScoutList() == 0 then
		slot0._dataProxy:KillAllAirStrike()
		slot0._dataProxy:KillAllEnemy()
		slot0._dataProxy:CLSBullet(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
		slot0._dataProxy:CLSBullet(slot0_0.Battle.BattleConfig.FOE_CODE)

		for slot7, slot8 in ipairs(slot0._dataProxy:GetInitData().VanguardUnitList) do
			slot0._dataProxy:SpawnVanguard(slot8, slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
		end
	end
end

slot3_0.onUnitDying = function(slot0, slot1)
	slot0._dataProxy:KillUnit(slot1.Dispatcher:GetUniqueID())
end

slot3_0.onWillDie = function(slot0, slot1)
	slot2 = slot1.Dispatcher

	slot0._dataProxy:CalcBattleScoreWhenDead(slot2)

	slot3 = slot0._dataProxy:IsThereBoss()

	if slot2:IsBoss() and not slot3 then
		slot0._dataProxy:KillAllEnemy()
	end
end

slot3_0.onShutDownPlayer = function(slot0, slot1)
	slot0._dataProxy:ShutdownPlayerUnit(slot1.Dispatcher:GetUniqueID())
end
