local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleSimulationCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleSimulationCommand = slot3_0
slot3_0.__name = "BattleSimulationCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.ConfigBattleData = function(slot0, slot1)
	slot0._battleInitData = slot1
end

slot3_0.Initialize = function(slot0)
	slot0:Init()
	slot3_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)
	slot0._uiMediator = slot0._state:GetMediatorByName(slot0_0.Battle.BattleUIMediator.__name)

	slot0:InitProtocol()
	slot0:AddEvent()
end

slot3_0.DoPrologue = function(slot0_1)
	local slot2, slot3, slot4
	slot0_1._dataProxy:InitUserShipsData(slot0_1._battleInitData.RivalMainUnitList, slot0_1._battleInitData.RivalVanguardUnitList, slot0_0.Battle.BattleConfig.FOE_CODE, {})
	slot0_1._userFleet:SnapShot()
	slot0_1._rivalFleet:SnapShot()

	slot0_1._rivalWeaponBot = slot0_0.Battle.BattleManualWeaponAutoBot.New(slot0_1._rivalFleet)
	slot0_1._rivalJoyStickBot = slot0_0.Battle.BattleJoyStickAutoBot.New(slot0_1._dataProxy, slot0_1._rivalFleet)
	slot0_1._buffView = slot0_1._uiMediator:InitSimulationBuffCounting()

	slot0_1._uiMediator:OpeningEffect(function ()
		slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
		slot0_1._uiMediator:ShowAutoBtn()
		slot0_1._rivalWeaponBot:SetActive(true, false)
		slot0_1._rivalJoyStickBot:SetActive(true)
		slot0_1._uiMediator:ShowTimer()
		slot0_1._uiMediator:ShowSimulationView()
	end)
	slot0_1._userFleet:FleetWarcry()
	slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
	slot0_1._dataProxy:TirggerBattleStartBuffs()

	for slot5, slot6 in ipairs(slot0_1._userFleet:GetUnitList()) do
		slot6:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_0.Battle.BattleConfig.SIMULATION_BALANCE_BUFF))
	end

	slot2 = #slot0_1._rivalFleet:GetScoutList()
	slot3 = slot0_1._rivalFleet:GetMainList()
	slot4 = nil

	if slot2 == 0 then
		slot0_1:rivalMainUnitPhase()
	elseif slot2 > 0 then
		slot4 = slot0_0.Battle.BattleConfig.SIMULATION_ADVANTAGE_BUFF
		slot0_1._rivalDisadvatage = false

		for slot8, slot9 in ipairs(slot3) do
			slot9:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot4))
		end
	end

	slot0_1:startBuffCount()
	slot0_1._dataProxy:RivalInit(slot0_1._rivalFleet:GetUnitList())
end

slot3_0.Update = function(slot0)
	slot0._rivalWeaponBot:Update()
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
	slot0:Clear()
	slot0:RemoveEvent()
	slot3_0.super.Dispose(slot0)
end

slot3_0.onInitBattle = function(slot0)
	slot0._weaponCommand = slot0._state:GetCommandByName(slot0_0.Battle.BattleControllerWeaponCommand.__name)
	slot0._userFleet = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
	slot0._rivalFleet = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FOE_CODE)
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
	slot2 = slot1.Data.type
	slot3 = slot1.Data.unit

	slot0:RegisterUnitEvent(slot3)

	slot0._unitDataList[slot3:GetUniqueID()] = slot3
end

slot3_0.RegisterUnitEvent = function(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot1_0.DYING, slot0.onUnitDying)
	slot1:RegisterEventListener(slot0, slot1_0.UPDATE_HP, slot0.onUpdateUnitHP)

	if slot1:GetUnitType() == slot0_0.Battle.BattleConst.UnitType.PLAYER_UNIT then
		slot1:RegisterEventListener(slot0, slot1_0.SHUT_DOWN_PLAYER, slot0.onShutDownPlayer)
	end
end

slot3_0.UnregisterUnitEvent = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot1_0.DYING)
	slot1:UnregisterEventListener(slot0, slot1_0.UPDATE_HP)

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
	local slot2, slot3
	if slot0._state:GetState() ~= slot0._state.BATTLE_STATE_FIGHT then
		return
	end

	if slot0._failReason == nil then
		slot0_0.Battle.BattleState.GenerateVertifyData(1)

		slot2, slot3 = slot0_0.Battle.BattleState.Vertify()

		if not slot2 then
			slot0._failReason = 900 + slot3
		end
	end

	if #slot0._rivalFleet:GetUnitList() == 0 then
		slot0._dataProxy:CalcSimulationScoreAtEnd(slot0._userFleet, slot0._rivalFleet)

		if slot0._failReason then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = slot0._failReason
			})

			return
		end

		slot0._failReason = nil

		slot0._dataProxy:TriggerFinishBattle()
		slot0._state:BattleEnd()
	end

	if slot1.Data.unit == slot0._userFleet:GetFlagShip() then
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcSimulationScoreAtEnd(slot0._userFleet, slot0._rivalFleet)
		slot0._state:BattleEnd()

		return
	end

	if #slot0._userFleet:GetScoutList() == 0 then
		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcSimulationScoreAtEnd(slot0._userFleet, slot0._rivalFleet)
		slot0._state:BattleEnd()
	end

	if #slot0._rivalFleet:GetScoutList() == 0 and not slot0._rivalDisadvatage then
		slot0:rivalMainUnitPhase()
	end
end

slot3_0.rivalMainUnitPhase = function(slot0)
	slot0:startBuffCount()

	slot0._rivalDisadvatage = true

	slot0._rivalJoyStickBot:SetActive(false)
	slot0._rivalFleet:FreeMainUnit(slot0_0.Battle.BattleConfig.SIMULATION_FREE_BUFF)

	for slot5, slot6 in ipairs(slot0._rivalFleet:GetMainList()) do
		for slot10, slot11 in ipairs(slot0_0.Battle.BattleConfig.SIMULATION_ADVANTAGE_CANCEL_LIST) do
			slot6:RemoveBuff(slot11)
		end

		slot6:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_0.Battle.BattleConfig.SIMULATION_DISADVANTAGE_BUFF))
	end
end

slot3_0.onUpdateCountDown = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0._dataProxy:GetCountDown()

	if slot0._buffStartTime then
		slot3 = slot0_0.Battle.BattleConfig.SIMULATION_RIVAL_RAGE_TOTAL_COUNT - (slot0._buffStartTime - slot2)

		if slot3 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("simulation_enhancing"))

			slot0._buffStartTime = nil

			slot0._buffView:SetEnhancedText()
		else
			slot0._buffView:SetCountDownText(slot3)
		end
	end

	if slot2 <= 0 then
		slot3, slot4 = slot0._userFleet:GetDamageRatioResult()
		slot5, slot6 = slot0._rivalFleet:GetDamageRatioResult()

		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcSimulationScoreAtTimesUp(slot3, slot5, slot4, slot6, slot0._rivalFleet)
		slot0._state:BattleEnd()
	end
end

slot3_0.onUpdateUnitHP = function(slot0, slot1)
	local slot3
	slot3 = slot1.Dispatcher:GetFleetVO()

	if slot3 then
		slot3:UpdateFleetDamage(slot1.Data.validDHP)
	end
end

slot3_0.onUnitDying = function(slot0, slot1)
	local slot3
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetUniqueID()

	slot0._dataProxy:CalcBattleScoreWhenDead(slot2)
	slot0._dataProxy:KillUnit(slot3)
end

slot3_0.onShutDownPlayer = function(slot0, slot1)
	local slot3
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetUniqueID()

	slot2:GetFleetVO():UpdateFleetOverDamage(slot2)
	slot0._dataProxy:ShutdownPlayerUnit(slot3)
end

slot3_0.startBuffCount = function(slot0)
	slot0._buffStartTime = slot0._dataProxy:GetCountDown()
end
