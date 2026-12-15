local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleEvent
slot3_0 = class("BattleDuelArenaCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleDuelArenaCommand = slot3_0
slot3_0.__name = "BattleDuelArenaCommand"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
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
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._dataProxy:GetInitData()

	slot0_1._dataProxy:InitUserShipsData(slot1.RivalMainUnitList, slot1.RivalVanguardUnitList, slot0_0.Battle.BattleConfig.FOE_CODE, {})
	slot0_1._userFleet:SnapShot()
	slot0_1._rivalFleet:SnapShot()

	slot0_1._rivalWeaponBot = slot0_0.Battle.BattleManualWeaponAutoBot.New(slot0_1._rivalFleet)
	slot0_1._rivalJoyStickBot = slot0_0.Battle.BattleJoyStickAutoBot.New(slot0_1._dataProxy, slot0_1._rivalFleet)

	slot0_1._rivalJoyStickBot:SwitchStrategy(slot0_1._rivalJoyStickBot.RANDOM)

	slot2 = slot0_1._uiMediator:InitDuelRateBar()
	slot3 = getProxy(PlayerProxy):getData()

	slot2:SetFleetVO(slot0_1._userFleet, {
		name = slot3.name,
		level = slot3.level
	})

	slot4 = slot0_1._dataProxy:GetInitData().RivalVO

	slot2:SetFleetVO(slot0_1._rivalFleet, {
		name = slot4.name,
		level = slot4.level
	})
	slot0_1._dataProxy:AutoStatistics(1)
	slot0_1._uiMediator:OpeningEffect(function ()
		slot0_1._state:ChangeState(slot0_0.Battle.BattleState.BATTLE_STATE_FIGHT)
		slot0_1._weaponCommand:ActiveBot(true, false)
		slot0_1._rivalWeaponBot:SetActive(true, false)
		slot0_1._rivalJoyStickBot:SetActive(true)
		slot0_1._uiMediator:InitCameraGestureSlider()
		slot0_1._uiMediator:ShowTimer()
		slot0_1._uiMediator:ShowDuelBar()
		slot0_1._uiMediator:EnableJoystick(false)
		slot0_1._uiMediator:EnableWeaponButton(false)
	end)

	for slot9, slot10 in pairs(slot0_1._dataProxy:GetFleetList()) do
		slot10:FleetWarcry()

		for slot15, slot16 in ipairs(slot10:GetUnitList()) do
			for slot22, slot23 in ipairs(slot0_0.Battle.BattleDataFunction.GetArenaBuffByShipType(slot16:GetTemplate().type)) do
				slot16:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot23))
			end
		end
	end

	slot0_1._uiMediator:EnableWeaponButton(false)
	slot0_1._dataProxy:InitAllFleetUnitsWeaponCD()
	slot0_1._dataProxy:TirggerBattleStartBuffs()

	for slot10, slot11 in ipairs(slot0_1._userFleet:GetUnitList()) do
		slot11:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_0.Battle.BattleConfig.DULE_BALANCE_BUFF))
	end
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
	local slot2, slot3, slot6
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

	if #slot0._userFleet:GetUnitList() == 0 or #slot0._rivalFleet:GetUnitList() == 0 then
		slot0._dataProxy:CalcDuelScoreAtEnd(slot0._userFleet, slot0._rivalFleet)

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

	slot2 = #slot0._userFleet:GetScoutList()
	slot3 = #slot0._rivalFleet:GetScoutList()

	if slot2 == 0 and slot3 ~= 0 then
		slot0._dataProxy:ShiftFleetBound(slot0._rivalFleet, slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
		slot0._rivalJoyStickBot:UpdateFleetArea()
		slot0._rivalJoyStickBot:SwitchStrategy(slot0_0.Battle.BattleJoyStickAutoBot.COUNTER_MAIN)
	end

	if slot3 == 0 and slot2 ~= 0 then
		slot0._dataProxy:ShiftFleetBound(slot0._userFleet, slot0_0.Battle.BattleConfig.FOE_CODE)
		slot0._weaponCommand:GetStickBot():UpdateFleetArea()
		slot0._weaponCommand:GetStickBot():SwitchStrategy(slot0_0.Battle.BattleJoyStickAutoBot.COUNTER_MAIN)
	end

	if not slot1.Data.unit:IsMainFleetUnit() and slot2 == 0 and slot3 == 0 then
		slot6 = slot0._rivalFleet:GetMainList()

		for slot10, slot11 in ipairs(slot0._userFleet:GetMainList()) do
			slot11:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_0.Battle.BattleConfig.DUEL_MAIN_RAGE_BUFF))
		end

		for slot10, slot11 in ipairs(slot6) do
			slot11:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_0.Battle.BattleConfig.DUEL_MAIN_RAGE_BUFF))
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("battle_duel_main_rage"))
	end
end

slot3_0.onUpdateCountDown = function(slot0, slot1)
	if slot0._dataProxy:GetCountDown() <= 0 then
		slot2, slot3 = slot0._userFleet:GetDamageRatioResult()
		slot4, slot5 = slot0._rivalFleet:GetDamageRatioResult()

		slot0._dataProxy:TriggerFinishBattle()
		slot0._dataProxy:CalcDuelScoreAtTimesUp(slot2, slot4, slot3, slot5)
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
	local slot2, slot3
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetUniqueID()

	if slot2:GetUnitType() ~= slot0_0.Battle.BattleConst.UnitType.MINION_UNIT then
		slot0._dataProxy:CalcBattleScoreWhenDead(slot2)
	end

	slot0._dataProxy:KillUnit(slot3)
end

slot3_0.onShutDownPlayer = function(slot0, slot1)
	local slot3
	slot2 = slot1.Dispatcher
	slot3 = slot2:GetUniqueID()

	slot2:GetFleetVO():UpdateFleetOverDamage(slot2)
	slot0._dataProxy:ShutdownPlayerUnit(slot3)
end
